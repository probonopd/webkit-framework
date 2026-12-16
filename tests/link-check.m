/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 *
 * link-check: an application's view of the installed framework. Imports
 * <WebKit/WebKit.h>, links -lWebKit, and names each public class, so the
 * headers, the library and its engine all resolve. Doesn't open a window.
 */

#import <WebKit/WebKit.h>

int
main(void)
{
	Class classes[] = {
		[WebView class], [WebFrame class], [WebPreferences class],
		[WebBackForwardList class], [WebDataSource class], [WebDownload class],
	};
	unsigned i;

	for (i = 0; i < sizeof(classes) / sizeof(classes[0]); i++) {
		if (classes[i] == Nil)
			return 1;
		printf("link-check: %s\n", class_getName(classes[i]));
	}
	printf("link-check: ok\n");
	return 0;
}
