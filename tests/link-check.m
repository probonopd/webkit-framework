/*
 * Copyright (C) 2026 Joseph Maloney
 * SPDX-License-Identifier: BSD-2-Clause
 *
 * link-check: an application's view of the installed framework. Imports
 * <WebKit/WebKit.h>, links -lWebKit, and names each public class, so the
 * headers, the library and its engine all resolve. Doesn't open a window.
 * Then, for each domain's Library/WebKit/GStreamer that exists, checks
 * WebView put it on GST_PLUGIN_PATH_1_0 for the engine's GStreamer.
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

	{
		NSAutoreleasePool *pool = [NSAutoreleasePool new];
		NSArray *libraries = NSSearchPathForDirectoriesInDomains(NSLibraryDirectory,
		    NSAllDomainsMask, YES);
		const char *env = getenv("GST_PLUGIN_PATH_1_0");
		NSArray *path = env ? [[NSString stringWithUTF8String:env]
		    componentsSeparatedByString:@":"] : [NSArray array];
		NSEnumerator *e = [libraries objectEnumerator];
		NSString *library;
		BOOL isDir;

		while ((library = [e nextObject]) != nil) {
			NSString *folder = [library stringByAppendingPathComponent:@"WebKit/GStreamer"];
			if (![[NSFileManager defaultManager] fileExistsAtPath:folder isDirectory:&isDir] || !isDir)
				continue;
			if (![path containsObject:folder]) {
				printf("link-check: %s isn't on GST_PLUGIN_PATH_1_0\n", [folder UTF8String]);
				return 1;
			}
			printf("link-check: plugins from %s\n", [folder UTF8String]);
		}
		[pool release];
	}
	printf("link-check: ok\n");
	return 0;
}
