# Copyright (C) Microsoft Corporation. All rights reserved.

from __future__ import annotations

import argparse
import os
import shutil
import stat
import struct
import subprocess
import sys

_FAT_MAGIC = 0xCAFEBABE
_FAT_CIGAM = 0xBEBAFECA
_FAT_MAGIC_64 = 0xCAFEBABF
_FAT_CIGAM_64 = 0xBFBAFECA
_MH_MAGIC = 0xFEEDFACE
_MH_MAGIC_64 = 0xFEEDFACF
_LC_ATOM_INFO = 0x36

_CPU_TYPE_X86 = 7
_CPU_TYPE_X86_64 = 0x01000007
_CPU_TYPE_ARM = 12
_CPU_TYPE_ARM64 = 0x0100000C
_CPU_SUBTYPE_MASK = 0x00FFFFFF
_CPU_SUBTYPE_ARM64E = 2
_CPU_SUBTYPE_ARM_V7 = 9
_CPU_SUBTYPE_ARM_V7S = 11

_SRC_ROOT = os.path.abspath(
    os.path.join(os.path.dirname(__file__), '..', '..', '..')
)
_DEFAULT_LLVM_STRIP = os.path.join(
    _SRC_ROOT,
    'third_party',
    'llvm-build',
    'Release+Asserts',
    'bin',
    'llvm-strip.exe' if sys.platform == 'win32' else 'llvm-strip',
)


def _cpu_to_arch(cputype: int, cpusubtype: int) -> str:
    subtype = cpusubtype & _CPU_SUBTYPE_MASK
    if cputype == _CPU_TYPE_ARM64:
        return 'arm64e' if subtype == _CPU_SUBTYPE_ARM64E else 'arm64'
    if cputype == _CPU_TYPE_X86_64:
        return 'x86_64'
    if cputype == _CPU_TYPE_ARM:
        if subtype == _CPU_SUBTYPE_ARM_V7S:
            return 'armv7s'
        if subtype == _CPU_SUBTYPE_ARM_V7:
            return 'armv7'
        return 'arm'
    if cputype == _CPU_TYPE_X86:
        return 'i386'
    return f'unknown_{cputype:#x}_{subtype:#x}'


def _parse_thin_or_archive_arch(data: bytes) -> str:
    if len(data) >= 12:
        be_magic = struct.unpack('>I', data[:4])[0]
        le_magic = struct.unpack('<I', data[:4])[0]
        if le_magic in (_MH_MAGIC, _MH_MAGIC_64):
            _, cputype, cpusubtype = struct.unpack('<III', data[:12])
            return _cpu_to_arch(cputype, cpusubtype)
        if be_magic in (_MH_MAGIC, _MH_MAGIC_64):
            _, cputype, cpusubtype = struct.unpack('>III', data[:12])
            return _cpu_to_arch(cputype, cpusubtype)
    if data.startswith(b'!<arch>\n'):
        pos = 8
        while pos + 60 <= len(data):
            hdr = data[pos : pos + 60]
            name_field = hdr[:16].decode('latin1', errors='ignore').strip()
            try:
                size = int(hdr[48:58].decode('ascii').strip())
            except ValueError:
                break
            member_start = pos + 60
            member_end = member_start + size
            if name_field.startswith('#1/'):
                try:
                    ext_len = int(name_field[3:])
                except ValueError:
                    break
                if ext_len < 0 or member_start + ext_len > member_end:
                    break
                real_name = (
                    data[member_start : member_start + ext_len]
                    .rstrip(b'\x00')
                    .decode('latin1', errors='ignore')
                )
                payload = data[member_start + ext_len : member_end]
            else:
                real_name = name_field.rstrip('/')
                payload = data[member_start:member_end]
            if not real_name.startswith('__.SYMDEF') and len(payload) >= 12:
                le_magic = struct.unpack('<I', payload[:4])[0]
                if le_magic in (_MH_MAGIC, _MH_MAGIC_64):
                    _, cputype, cpusubtype = struct.unpack('<III', payload[:12])
                    return _cpu_to_arch(cputype, cpusubtype)
            pos = member_end + (member_end % 2)
    raise RuntimeError('Unrecognized Mach-O or archive header')


def _parse_slices(path: str):
    with open(path, 'rb') as f:
        data = f.read()
    if len(data) >= 8:
        be_magic = struct.unpack('>I', data[:4])[0]
        if be_magic in (_FAT_MAGIC, _FAT_CIGAM, _FAT_MAGIC_64, _FAT_CIGAM_64):
            endian = '>' if be_magic in (_FAT_MAGIC, _FAT_MAGIC_64) else '<'
            is_64 = be_magic in (_FAT_MAGIC_64, _FAT_CIGAM_64)
            _, nfat = struct.unpack(f'{endian}II', data[:8])
            if 0 < nfat <= 32:
                fmt = f'{endian}IIQQII' if is_64 else f'{endian}IIIII'
                esize = struct.calcsize(fmt)
                entries = []
                for i in range(nfat):
                    fields = struct.unpack(
                        fmt, data[8 + i * esize : 8 + (i + 1) * esize]
                    )
                    arch = _cpu_to_arch(fields[0], fields[1])
                    if is_64:
                        entries.append((arch, *fields))
                    else:
                        entries.append((arch, *fields, 0))
                return entries, data
    arch = _parse_thin_or_archive_arch(data)
    return [(arch, 0, 0, 0, len(data), 14, 0)], data


def _write_slices(
    output_path: str, kept: list, data: bytes, mode_src: str
) -> None:
    os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
    if os.path.exists(output_path):
        os.unlink(output_path)
    if len(kept) == 1:
        _, _, _, offset, size, _, _ = kept[0]
        with open(output_path, 'wb') as out:
            out.write(data[offset : offset + size])
    else:
        entry_fmt = '>IIIII'
        esize = struct.calcsize(entry_fmt)
        cur_offset = 8 + len(kept) * esize
        headers = [struct.pack('>II', _FAT_MAGIC, len(kept))]
        payloads = []
        for _, cputype, cpusubtype, offset, size, align, _ in kept:
            align = align or 14
            align_bytes = 1 << min(align, 20)
            new_offset = (cur_offset + align_bytes - 1) & ~(align_bytes - 1)
            pad = new_offset - cur_offset
            headers.append(
                struct.pack(
                    entry_fmt, cputype, cpusubtype, new_offset, size, align
                )
            )
            payloads.append((pad, data[offset : offset + size]))
            cur_offset = new_offset + size
        with open(output_path, 'wb') as out:
            for hdr in headers:
                out.write(hdr)
            for pad, chunk in payloads:
                if pad:
                    out.write(b'\x00' * pad)
                out.write(chunk)
    shutil.copymode(mode_src, output_path)


def _ensure_user_writable(path: str) -> None:
    mode = os.stat(path).st_mode
    os.chmod(path, mode | stat.S_IWUSR)


# TODO(task.ms/65982129): Remove _strip_lc_atom_info_thin and
# _strip_lc_atom_info_bytes once Chromium's hermetic llvm-strip natively
# supports LC_ATOM_INFO (cmd=0x36) / -no_atom_info.
def _strip_lc_atom_info_thin(blob: bytes) -> tuple[bytes, bool]:
    """Remove LC_ATOM_INFO (0x36) load commands from a single Mach-O slice.

    Apple's ld_prime emits LC_ATOM_INFO for mergeable-library link-time
    metadata, which is unused in embedded dynamic frameworks at runtime and is
    not yet recognized by llvm-strip's MachOReader. Zero-padding the freed
    header bytes preserves all existing section and __LINKEDIT file offsets, and
    llvm-strip subsequently rebuilds __LINKEDIT without the orphaned atom-info
    payload (matching `xcrun strip -no_atom_info` on macOS).
    """
    if len(blob) < 28:
        return blob, False
    le_magic = struct.unpack('<I', blob[:4])[0]
    be_magic = struct.unpack('>I', blob[:4])[0]
    if le_magic in (_MH_MAGIC, _MH_MAGIC_64):
        endian = '<'
        is_64 = le_magic == _MH_MAGIC_64
    elif be_magic in (_MH_MAGIC, _MH_MAGIC_64):
        endian = '>'
        is_64 = be_magic == _MH_MAGIC_64
    else:
        return blob, False

    hdr_fmt = f'{endian}IIIIIIII' if is_64 else f'{endian}IIIIIII'
    hdr_size = struct.calcsize(hdr_fmt)
    if len(blob) < hdr_size:
        return blob, False
    hdr = list(struct.unpack(hdr_fmt, blob[:hdr_size]))
    ncmds, sizeofcmds = hdr[4], hdr[5]
    cmds_end = hdr_size + sizeofcmds
    if ncmds == 0 or cmds_end > len(blob):
        return blob, False

    pos = hdr_size
    kept_cmds = []
    removed = 0
    for _ in range(ncmds):
        if pos + 8 > cmds_end:
            return blob, False
        cmd, cmdsize = struct.unpack(f'{endian}II', blob[pos : pos + 8])
        if cmdsize < 8 or pos + cmdsize > cmds_end:
            return blob, False
        if cmd == _LC_ATOM_INFO:
            removed += 1
        else:
            kept_cmds.append(blob[pos : pos + cmdsize])
        pos += cmdsize

    if pos != cmds_end or removed == 0:
        return blob, False

    new_cmds = b''.join(kept_cmds)
    pad_len = sizeofcmds - len(new_cmds)
    hdr[4] = len(kept_cmds)
    hdr[5] = len(new_cmds)
    patched = (
        struct.pack(hdr_fmt, *hdr)
        + new_cmds
        + (b'\x00' * pad_len)
        + blob[cmds_end:]
    )
    return patched, True


# TODO(task.ms/65982129): Remove once llvm-strip supports LC_ATOM_INFO.
def _strip_lc_atom_info_bytes(data: bytes) -> tuple[bytes, bool]:
    """Remove LC_ATOM_INFO (0x36) from a thin or universal fat Mach-O buffer."""
    if len(data) >= 8:
        be_magic = struct.unpack('>I', data[:4])[0]
        if be_magic in (_FAT_MAGIC, _FAT_CIGAM, _FAT_MAGIC_64, _FAT_CIGAM_64):
            endian = '>' if be_magic in (_FAT_MAGIC, _FAT_MAGIC_64) else '<'
            is_64 = be_magic in (_FAT_MAGIC_64, _FAT_CIGAM_64)
            _, nfat = struct.unpack(f'{endian}II', data[:8])
            if not (0 < nfat <= 32):
                return data, False
            fmt = f'{endian}IIQQII' if is_64 else f'{endian}IIIII'
            esize = struct.calcsize(fmt)
            if 8 + nfat * esize > len(data):
                return data, False
            buf = bytearray(data)
            any_changed = False
            for i in range(nfat):
                fields = struct.unpack(
                    fmt, data[8 + i * esize : 8 + (i + 1) * esize]
                )
                offset, size = fields[2], fields[3]
                if offset < 0 or size < 0 or offset + size > len(data):
                    return data, False
                patched_slice, changed = _strip_lc_atom_info_thin(
                    data[offset : offset + size]
                )
                if changed:
                    buf[offset : offset + size] = patched_slice
                    any_changed = True
            return (bytes(buf), True) if any_changed else (data, False)
    return _strip_lc_atom_info_thin(data)


def _is_bsd_archive_only(data: bytes) -> bool:
    """Return True if data is a thin or fat BSD static archive (`!<arch>\\n`).

    Static-library `.framework` binaries (e.g. Debug IntuneMAMStatic) have no
    Mach-O dynamic symbol table and cannot be passed to `strip -S -x`.
    """
    if data.startswith(b'!<arch>\n'):
        return True
    if len(data) >= 8:
        be_magic = struct.unpack('>I', data[:4])[0]
        if be_magic in (_FAT_MAGIC, _FAT_CIGAM, _FAT_MAGIC_64, _FAT_CIGAM_64):
            endian = '>' if be_magic in (_FAT_MAGIC, _FAT_MAGIC_64) else '<'
            is_64 = be_magic in (_FAT_MAGIC_64, _FAT_CIGAM_64)
            _, nfat = struct.unpack(f'{endian}II', data[:8])
            fmt = f'{endian}IIQQII' if is_64 else f'{endian}IIIII'
            esize = struct.calcsize(fmt)
            if 0 < nfat <= 32 and 8 + nfat * esize <= len(data):
                slices = []
                for i in range(nfat):
                    fields = struct.unpack(
                        fmt, data[8 + i * esize : 8 + (i + 1) * esize]
                    )
                    offset, size = fields[2], fields[3]
                    if offset < 0 or size < 8 or offset + size > len(data):
                        return False
                    slices.append(data[offset : offset + 8])
                return bool(slices) and all(s == b'!<arch>\n' for s in slices)
    return False


def _run_non_darwin(args) -> None:
    entries, data = _parse_slices(args.input)
    input_archs = [e[0] for e in entries]
    wanted = set(args.archs)
    if set(input_archs) == wanted:
        os.makedirs(
            os.path.dirname(os.path.abspath(args.output)), exist_ok=True
        )
        shutil.copy(args.input, args.output)
    else:
        kept = [e for e in entries if e[0] in wanted]
        if not kept:
            raise RuntimeError(
                f'No matching slices for {args.archs} in {args.input} '
                f'(available: {input_archs})'
            )
        _write_slices(args.output, kept, data, args.input)

    _ensure_user_writable(args.output)
    if args.strip_symbols:
        with open(args.output, 'rb') as f:
            raw = f.read()
        # BSD static archives (`!<arch>\n`) in prebuilt frameworks do not carry
        # dynamic symbol tables to strip with `-x`.
        if not _is_bsd_archive_only(raw):
            patched, changed = _strip_lc_atom_info_bytes(raw)
            if changed:
                tmp_out = f'{args.output}.tmp.{os.getpid()}'
                try:
                    with open(tmp_out, 'wb') as out_f:
                        out_f.write(patched)
                    shutil.copymode(args.output, tmp_out)
                    os.replace(tmp_out, args.output)
                finally:
                    if os.path.exists(tmp_out):
                        os.unlink(tmp_out)
            llvm_strip = os.environ.get('EDGE_LLVM_STRIP', _DEFAULT_LLVM_STRIP)
            subprocess.check_call([llvm_strip, '-S', '-x', args.output])
            _ensure_user_writable(args.output)


def main(args):
    if sys.platform != 'darwin':
        _run_non_darwin(args)
        return

    input_archs = subprocess.check_output(
        ['xcrun', 'lipo', '-archs', args.input], text=True
    ).split()
    if set(input_archs) == set(args.archs):
        shutil.copy(args.input, args.output)
    else:
        subprocess.check_call(
            ['xcrun', 'lipo', args.input, '-output', args.output]
            + [arg for arch in args.archs for arg in ['-extract', arch]]
        )
    # Grant the write permission to output binary to avoid the permission denied
    # error during codesign.
    _ensure_user_writable(args.output)
    if args.strip_symbols:
        strip_cmd = ['xcrun', 'strip', '-S', '-x']
        if args.no_atom_info:
            strip_cmd.append('-no_atom_info')
        strip_cmd.append(args.output)
        subprocess.check_call(strip_cmd)


def _parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument('--input', required=True, help='Path to input binary')
    parser.add_argument('--output', required=True, help='Path to output binary')
    parser.add_argument(
        '--archs', required=True, nargs='+', help='Archs to keep'
    )
    parser.add_argument(
        '--strip-symbols',
        action='store_true',
        help='Remove debug and local symbols from the output binary',
    )
    parser.add_argument(
        '--no-atom-info',
        action='store_true',
        help='Remove LC_ATOM_INFO mergeable-library link metadata on strip',
    )
    return parser.parse_args(argv)


if __name__ == '__main__':
    main(_parse_args(sys.argv[1:]))
