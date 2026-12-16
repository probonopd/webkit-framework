/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 */

/* Internal to the framework: not installed. */
#import "WebDataSource.h"

@interface WebDataSource (Internal)
- (id)_initWithWebFrame:(WebFrame *)frame request:(NSURLRequest *)request;
@end
