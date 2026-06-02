#import <Cocoa/Cocoa.h>
#import <WebKit/WebKit.h>

@interface AppDelegate : NSObject <NSApplicationDelegate, WKNavigationDelegate>
@property(nonatomic, strong) NSWindow *window;
@property(nonatomic, strong) WKWebView *webView;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    NSRect frame = NSMakeRect(0, 0, 1120, 760);
    WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
    self.webView = [[WKWebView alloc] initWithFrame:frame configuration:configuration];
    self.webView.navigationDelegate = self;

    self.window = [[NSWindow alloc]
        initWithContentRect:frame
        styleMask:(NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskMiniaturizable | NSWindowStyleMaskResizable)
        backing:NSBackingStoreBuffered
        defer:NO];
    self.window.title = @"大管家 AI 群助手";
    self.window.contentView = self.webView;
    [self.window center];
    [self.window makeKeyAndOrderFront:nil];

    [self loadClient];
}

- (BOOL)applicationShouldTerminateAfterLastWindowClosed:(NSApplication *)sender {
    return YES;
}

- (void)loadClient {
    NSString *envUrl = [[[NSProcessInfo processInfo] environment] objectForKey:@"DAGUANJIA_CLIENT_URL"];
    if (envUrl.length > 0) {
        NSURL *url = [NSURL URLWithString:envUrl];
        if (url) {
            [self.webView loadRequest:[NSURLRequest requestWithURL:url]];
            return;
        }
    }

    NSURL *htmlUrl = [[NSBundle mainBundle] URLForResource:@"index" withExtension:@"html" subdirectory:@"web"];
    if (htmlUrl) {
        [self.webView loadFileURL:htmlUrl allowingReadAccessToURL:[htmlUrl URLByDeletingLastPathComponent]];
        return;
    }

    NSString *html = @"<!doctype html><html lang=\"zh-CN\"><meta charset=\"utf-8\"><title>大管家 AI 群助手</title><body style=\"font:16px -apple-system;padding:32px\"><h1>大管家 AI 群助手</h1><p>客户端资源缺失，请重新安装。</p></body></html>";
    [self.webView loadHTMLString:html baseURL:nil];
}

@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSApplication *app = [NSApplication sharedApplication];
        AppDelegate *delegate = [[AppDelegate alloc] init];
        app.delegate = delegate;
        [app setActivationPolicy:NSApplicationActivationPolicyRegular];
        [app activateIgnoringOtherApps:YES];
        [app run];
    }
    return 0;
}
