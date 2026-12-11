// Copyright (C) Microsoft Corporation. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

#ifndef UI_GFX_EDGE_VIDEO_PROCESSING_TYPES_H_
#define UI_GFX_EDGE_VIDEO_PROCESSING_TYPES_H_

namespace gfx {

// These values are persisted to logs. Entries should not be renumbered or
// removed and numeric values should never be reused.
// LINT.IfChange(VideoProcessingType)
enum class VideoProcessingType {
  kDefault = 0,
  kBicubic = 1,
  kLanczos = 2,
  kCAS = 3,
  // kFSR = 4,  // Deprecated (2023-07)
  // kmsSuperResolution = 5,  // Deprecated (2026-11-30)
  // Legacy selector; requires the video-processor overlay on Windows.
  kmsGraphicsDriverEnhancement = 6,
  kMaxValue = kmsGraphicsDriverEnhancement,
};
// LINT.ThenChange(//tools/metrics/histograms/edge_enums.xml:Microsoft.Media.MsVideoProcessingType)

enum class VideoProcessingSupportResult {
  kNone,
  kAll,
  kMaxValue = kAll,
};

}  // namespace gfx

#endif  // UI_GFX_EDGE_VIDEO_PROCESSING_TYPES_H_
