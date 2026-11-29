#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
@interface ArtistController : UIViewController <WKUIDelegate>
@end
@implementation ArtistController
- (void)viewDidLoad {
 [super viewDidLoad]; self.view.backgroundColor=UIColor.whiteColor;
 WKWebViewConfiguration *config=[WKWebViewConfiguration new]; config.allowsInlineMediaPlayback=YES; config.websiteDataStore=WKWebsiteDataStore.defaultDataStore;
 WKWebView *web=[[WKWebView alloc] initWithFrame:CGRectZero configuration:config]; web.UIDelegate=self; web.translatesAutoresizingMaskIntoConstraints=NO; [self.view addSubview:web]; UILayoutGuide *g=self.view.safeAreaLayoutGuide;
 [NSLayoutConstraint activateConstraints:@[[web.topAnchor constraintEqualToAnchor:g.topAnchor],[web.bottomAnchor constraintEqualToAnchor:g.bottomAnchor],[web.leadingAnchor constraintEqualToAnchor:g.leadingAnchor],[web.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
 [web loadFileURL:[NSBundle.mainBundle URLForResource:@"index" withExtension:@"html"] allowingReadAccessToURL:NSBundle.mainBundle.bundleURL];
}
- (WKWebView *)webView:(WKWebView *)web createWebViewWithConfiguration:(WKWebViewConfiguration *)config forNavigationAction:(WKNavigationAction *)action windowFeatures:(WKWindowFeatures *)features { NSURL *url=action.request.URL; if ([url.scheme isEqualToString:@"https"]) [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil]; return nil; }
- (void)webView:(WKWebView *)web runJavaScriptAlertPanelWithMessage:(NSString *)message initiatedByFrame:(WKFrameInfo *)frame completionHandler:(void (^)(void))done { UIAlertController *a=[UIAlertController alertControllerWithTitle:@"Little Artist" message:message preferredStyle:UIAlertControllerStyleAlert]; [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction *x){done();}]]; [self presentViewController:a animated:YES completion:nil]; }
- (void)webView:(WKWebView *)web runJavaScriptConfirmPanelWithMessage:(NSString *)message initiatedByFrame:(WKFrameInfo *)frame completionHandler:(void (^)(BOOL))done { UIAlertController *a=[UIAlertController alertControllerWithTitle:@"Little Artist" message:message preferredStyle:UIAlertControllerStyleAlert]; [a addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *x){done(NO);}]]; [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction *x){done(YES);}]]; [self presentViewController:a animated:YES completion:nil]; }
@end
@interface ArtistDelegate : UIResponder <UIApplicationDelegate>
@property(strong,nonatomic) UIWindow *window;
@end
@implementation ArtistDelegate
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)options { self.window=[[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds]; self.window.rootViewController=[ArtistController new]; [self.window makeKeyAndVisible]; return YES; }
@end
int main(int argc,char **argv){ @autoreleasepool { return UIApplicationMain(argc,argv,nil,NSStringFromClass(ArtistDelegate.class)); } }
