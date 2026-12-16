/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 */

/* Internal to the framework: not installed. */
#import "WebBackForwardList.h"
#import "WebView.h"

@interface WebBackForwardList (Internal)
- (id)_initWithWebView:(WebView *)webView;
@end

@interface WebView (GSBackForwardInternal)
- (int)_backListCount;
- (int)_forwardListCount;
@end
