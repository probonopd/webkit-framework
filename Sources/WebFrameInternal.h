/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 */

/* Internal to the framework: not installed. */
#import "WebFrame.h"

@interface WebFrame (Internal)
- (id)_initWithWebView:(WebView *)webView name:(NSString *)name;
@end
