/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 */

/* WebDownload's private side, for WebView. */
#import "WebDownload.h"

@interface WebDownload (GSInternal)
- (id)_initWithDownload:(void *)download webView:(WebView *)webView;
- (void)_setDestinationPath:(NSString *)path;
- (void)_setSuggestedFilename:(NSString *)name;
- (void)_updateLengths;
- (void)_setFinished;
- (void)_setFailed;
- (void)_forgetWebView;
@end
