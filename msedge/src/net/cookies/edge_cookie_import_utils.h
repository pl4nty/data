// Copyright (C) Microsoft Corporation. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

#ifndef NET_COOKIES_EDGE_COOKIE_IMPORT_UTILS_H_
#define NET_COOKIES_EDGE_COOKIE_IMPORT_UTILS_H_

namespace net {

class CanonicalCookie;

namespace edge {

// Returns true when `incoming_cookie` is an older (or equal-age) continuous
// import cookie that must not overwrite `existing_cookie`. Specifically,
// returns true iff:
//   - `is_cookie_merge_logic_v3_enabled` is false (merge logic V3 uses its own
//     domain-level merge path, so this helper always returns false when true),
//   - `incoming_cookie.BrowserProvenance()` is a continuous import provenance
//     (`kChromeContinuousImport` or `kAnaheimImport`),
//   - `incoming_cookie.IsEquivalent(existing_cookie)` holds, and
//   - `existing_cookie.CreationDate() >= incoming_cookie.CreationDate()`.
bool ShouldExcludeOlderImportedCookie(const CanonicalCookie& existing_cookie,
                                      const CanonicalCookie& incoming_cookie,
                                      bool is_cookie_merge_logic_v3_enabled);

}  // namespace edge
}  // namespace net

#endif  // NET_COOKIES_EDGE_COOKIE_IMPORT_UTILS_H_
