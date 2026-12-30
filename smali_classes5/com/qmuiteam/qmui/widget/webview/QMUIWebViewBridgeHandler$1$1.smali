.class Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;
.super Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;
.source "QMUIWebViewBridgeHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->onReceiveValue(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;->this$1:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;

    iget-object p1, p1, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;-><init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public finish(Ljava/lang/Object;)V
    .locals 3

    .line 67
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 68
    const-string v1, "callbackId"

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;->getCallbackId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    const-string p1, "QMUIBridge._handleResponseFromNative($data$)"

    const-string v1, "$data$"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 71
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;->this$1:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;

    iget-object v0, v0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->access$000(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;)Landroid/webkit/WebView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
