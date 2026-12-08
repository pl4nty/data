#!/usr/bin/env python3
# Copyright (C) Microsoft Corporation. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.
"""Test the coverage wrapper with native Siso without running a compiler."""

import importlib.util
import json
import ntpath
import os
from pathlib import Path
import posixpath
import subprocess
import sys
import tempfile
import unittest
from unittest import mock


_EDGE_ROOT = Path(__file__).resolve().parents[3]
_EDGE_STAR = Path(__file__).with_name("clang_code_coverage_wrapper.star")
_EDGE_HOST = {"win32": "windows", "linux": "linux", "darwin": "darwin"}[
    sys.platform
]
_EDGE_FLAGS = [
    "-fprofile-instr-generate",
    "-fcoverage-mapping",
    "-mllvm",
    "-limited-coverage-experimental=true",
    "-mllvm",
    "-enable-global-merge=false",
]
_EDGE_MAIN = """\
load("@builtin//encoding.star", "json")
load("@builtin//struct.star", "module")
load("./clang_code_coverage_wrapper.star", "clang_code_coverage_wrapper")

def edge_check(ctx, cmd):
    cases = json.decode(str(ctx.fs.read(ctx.fs.canonpath("cases.json"))))
    results = [clang_code_coverage_wrapper.run(ctx, args) for args in cases]
    ctx.actions.write(cmd.outputs[0], bytes(json.encode(results)))
    ctx.actions.exit(exit_status = 0)

def init(ctx):
    return module(
        "config",
        step_config = json.encode({"rules": [{
            "name": "edge_coverage",
            "action": "edge_coverage",
            "handler": "edge_check",
        }]}),
        filegroups = {},
        handlers = {"edge_check": edge_check},
    )
"""


class EdgeClangCodeCoverageWrapperTest(unittest.TestCase):
    def setUp(self):
        self.siso = (
            _EDGE_ROOT
            / "third_party/siso/cipd"
            / ("siso.exe" if sys.platform == "win32" else "siso")
        )
        self.assertTrue(
            self.siso.is_file(), f"Missing native Siso: {self.siso}"
        )
        (_EDGE_ROOT / "out").mkdir(exist_ok=True)
        temporary = tempfile.TemporaryDirectory(
            prefix="edge_coverage_", dir=_EDGE_ROOT / "out"
        )
        self.addCleanup(temporary.cleanup)
        self.workspace = Path(temporary.name)
        spec = importlib.util.spec_from_file_location(
            "edge_python_coverage",
            _EDGE_ROOT / "build/toolchain/clang_code_coverage_wrapper.py",
        )
        self.python_wrapper = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(self.python_wrapper)

    def _case(
        self,
        source,
        keep,
        *,
        host,
        target=None,
        default=False,
        manifest=None,
        flags=None,
        expected_flags=None,
        compare_python=True,
    ):
        target = (
            target
            or {
                "windows": "win",
                "linux": "linux",
                "darwin": "mac",
            }[host]
        )
        compiler = "clang-cl.exe" if target == "win" else "clang++"
        tail = ["/c" if target == "win" else "-c", source, "-o", "unused.o"]
        command = [compiler] + (_EDGE_FLAGS if flags is None else flags) + tail
        options = [f"--target-os={target}"]
        if default:
            options.append("--default-coverage")
        # Each manifest gets a distinct input in _run_siso.
        if manifest is not None:
            options.append("--files-to-instrument=MANIFEST")
        if expected_flags is None:
            expected_flags = _EDGE_FLAGS if keep else []
        return {
            "args": [
                "python3",
                "../../build/toolchain/clang_code_coverage_wrapper.py",
            ]
            + options
            + command,
            "expected": [compiler] + expected_flags + tail,
            "manifest": manifest,
            "compare_python": compare_python,
        }

    def _run_siso(self, cases, host, build_dir="out/test"):
        workspace = self.workspace / host
        config = workspace / "config"
        config.mkdir(parents=True)
        build = workspace / build_dir
        build.mkdir(parents=True)
        wrapper = _EDGE_STAR.read_text(encoding="utf-8")
        if host != _EDGE_HOST:
            # Only replace runtime.os. Path canonicalization, filesystem reads,
            # command parsing and policy execution still use native Starlark.
            wrapper = wrapper.replace(
                '"@builtin//runtime.star"', '"./edge_runtime.star"'
            )
            (config / "edge_runtime.star").write_text(
                'load("@builtin//struct.star", "module")\n'
                f'runtime = module("runtime", os = "{host}")\n',
                encoding="utf-8",
                newline="\n",
            )
        (config / "clang_code_coverage_wrapper.star").write_text(
            wrapper, encoding="utf-8", newline="\n"
        )
        (config / "main.star").write_text(
            _EDGE_MAIN, encoding="utf-8", newline="\n"
        )
        inputs = ["cases.json"]
        for index, case in enumerate(cases):
            if case.get("manifest") is not None:
                name = f"manifest_{index}.txt"
                (build / name).write_text(
                    case["manifest"], encoding="utf-8", newline="\n"
                )
                case["args"] = [
                    arg.replace("=MANIFEST", f"={name}") for arg in case["args"]
                ]
                inputs.append(name)
        (build / "cases.json").write_text(
            json.dumps([case["args"] for case in cases]),
            encoding="utf-8",
            newline="\n",
        )
        (build / "build.ninja").write_text(
            "rule edge_coverage\n"
            "  command = compiler_must_not_run\n"
            f"build results.json: edge_coverage {' '.join(inputs)}\n",
            encoding="utf-8",
            newline="\n",
        )
        env = os.environ.copy()
        # Keep Siso's cache and temporary files inside this disposable fixture.
        for name in ("TMP", "TEMP", "TMPDIR"):
            env[name] = str(workspace)
        result = subprocess.run(
            [
                str(self.siso),
                "ninja",
                "-C",
                build_dir,
                "-offline",
                "-config_repo_dir",
                "config",
                "-load",
                "@config//main.star",
                "-cache_dir",
                str(workspace / "cache"),
                "-local_jobs",
                "1",
                "results.json",
            ],
            cwd=workspace,
            env=env,
            capture_output=True,
            text=True,
            timeout=60,
            check=False,
        )
        self.assertEqual(0, result.returncode, result.stdout + result.stderr)
        return json.loads((build / "results.json").read_text(encoding="utf-8"))

    def _python_command(self, case, host):
        path = ntpath if host == "windows" else posixpath
        with (
            mock.patch.object(self.python_wrapper, "os") as wrapper_os,
            mock.patch.object(
                self.python_wrapper.sys, "argv", case["args"][1:]
            ),
            mock.patch(
                "builtins.open",
                mock.mock_open(read_data=case.get("manifest") or ""),
            ),
            mock.patch.object(
                self.python_wrapper.subprocess, "call", return_value=0
            ) as call,
        ):
            wrapper_os.path.normpath = path.normpath
            wrapper_os.path.splitext = path.splitext
            wrapper_os.path.isfile.return_value = True
            self.assertEqual(0, self.python_wrapper.main())
        call.assert_called_once()
        return call.call_args.args[0]

    def _check(self, cases, host, build_dir="out/test"):
        actual = self._run_siso(cases, host, build_dir)
        self.assertEqual(len(cases), len(actual))
        for case, command in zip(cases, actual):
            with self.subTest(host=host, args=case["args"]):
                self.assertEqual(case["expected"], command)
                if case.get("compare_python", True):
                    self.assertEqual(
                        case["expected"], self._python_command(case, host)
                    )

    def test_edge_policy_and_host_separators(self):
        for host in ("windows", "linux", "darwin"):
            windows = host == "windows"
            sources = [
                ("chrome/browser/ui/tabs/tab_strip_model_unittest.cc", False),
                ("chrome/browser/contextual_tasks/task_browsertest.cc", False),
                ("chrome/browser/ui/tabs/tab_strip_model.cc", True),
                (
                    "third_party/blink/renderer/core/dom/document.cc",
                    not windows,
                ),
                ("v8/src/maglev/maglev-graph-builder.cc", not windows),
                ("native_client/src/untrusted/irt/irt.cc", not windows),
                (
                    "net/third_party/quiche/src/quiche/common/platform.cc",
                    not windows,
                ),
                ("media/cdm/api/content_decryption_module.cc", not windows),
                ("third_party/skia/src/core/SkCanvas.cpp", True),
                ("third_party/skia_extra/product.cc", True),
                ("third_party/microsoft_pdf/product.cc", True),
                ("third_party/boringssl/product.cc", True),
                ("third_party2/product.cc", True),
                ("v8_extra/product.cc", True),
                ("base/test/helper.cc", windows),
                ("base/tests/helper.cc", windows),
                ("base/testing/helper.cc", windows),
                ("base/testing_extra/helper.cc", True),
                ("base/exampleTest.mm", False),
                ("base/exampleTests.cpp", False),
                ("base/exampletests.cxx", False),
                ("base/exampleTEST.cc", True),
                ("base/exampletest.data/product.cc", False),
                ("base/test/../product.cc", True),
            ]
            cases = [
                self._case("../../" + source, keep, host=host)
                for source, keep in sources
            ]
            # Host, not --target-os, determines the policy's separator behavior.
            cases.append(
                self._case(
                    "../../v8/src/product.cc",
                    not windows,
                    host=host,
                    target="linux" if windows else "win",
                )
            )
            if windows:
                cases.extend(
                    [
                        self._case(
                            r"..\..\third_party\blink\document.cc",
                            False,
                            host=host,
                        ),
                        self._case(
                            r"..\..\base\testing\helper.cc", True, host=host
                        ),
                    ]
                )
            self._check(cases, host)

    def test_build_relative_prefix(self):
        # canonpath yields the same workspace path, but the Python regex only
        # excludes third-party/V8 paths starting with exactly two parent dirs.
        self._check(
            [
                self._case("../../../v8/src/product.cc", True, host="windows"),
                self._case(
                    "../../../third_party/blink/document.cc",
                    True,
                    host="windows",
                ),
            ],
            "windows",
            build_dir="out/nested/test",
        )

    def test_precedence_and_default_coverage(self):
        for host in ("windows", "linux", "darwin"):
            path = ntpath if host == "windows" else posixpath
            excluded = "../../base/example_unittest.cc"
            product = "../../base/product.cc"
            hardcoded = "../../device/gamepad/dualshock4_controller.cc"
            cases = [
                self._case(
                    excluded, False, host=host, manifest=path.normpath(excluded)
                ),
                self._case(excluded, True, host=host, default=True),
                self._case(
                    "../../v8/src/product.cc", True, host=host, default=True
                ),
                self._case(
                    product,
                    True,
                    host=host,
                    manifest=path.normpath(product) + "\r\n",
                ),
                self._case(product, False, host=host, manifest=""),
                self._case(
                    excluded, False, host=host, default=True, manifest=""
                ),
                self._case(
                    excluded,
                    True,
                    host=host,
                    default=True,
                    manifest=path.normpath(excluded),
                ),
                # Siso already canonicalizes hard-coded list entries. The
                # Python wrapper does not, so compare this case only on POSIX.
                self._case(
                    hardcoded,
                    False,
                    host=host,
                    target="android",
                    default=True,
                    manifest=path.normpath(hardcoded),
                    compare_python=host != "windows",
                ),
            ]
            if host != "linux":
                cases.append(
                    self._case(
                        "../../base/test/clang_profiling.cc",
                        True,
                        host=host,
                        manifest="",
                    )
                )
            # Preserve Siso's exact manifest membership, rather than Python's
            # preexisting substring membership.
            cases.append(
                self._case(
                    product,
                    False,
                    host=host,
                    manifest=path.normpath(product + ".not_this_file"),
                    compare_python=False,
                )
            )
            self._check(cases, host)

    def test_flag_removal_and_passthrough(self):
        source = "../../base/example_unittest.cc"
        partial = ["-fprofile-instr-generate", "-DKEEP", "-fcoverage-mapping"]
        cases = [
            self._case(
                source,
                False,
                host=_EDGE_HOST,
                flags=partial + _EDGE_FLAGS + _EDGE_FLAGS,
                expected_flags=partial,
            ),
            self._case(
                source,
                True,
                host=_EDGE_HOST,
                flags=partial,
                expected_flags=partial,
            ),
            self._case(
                source, True, host=_EDGE_HOST, flags=[], expected_flags=[]
            ),
        ]
        for args in (
            [],
            ["clang++"] + _EDGE_FLAGS + ["-c", source],
            ["python3", "../../other_wrapper.py", "clang++", "-c", source],
            [
                "python3",
                "../../build/toolchain/clang_code_coverage_wrapper.py",
                "not_a_compiler",
                "input",
            ],
        ):
            cases.append(
                {
                    "args": args,
                    "expected": args,
                    "compare_python": False,
                }
            )
        self._check(cases, _EDGE_HOST)


if __name__ == "__main__":
    unittest.main()
