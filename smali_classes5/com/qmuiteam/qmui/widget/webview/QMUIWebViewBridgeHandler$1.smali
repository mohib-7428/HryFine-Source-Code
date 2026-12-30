.class Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;
.super Ljava/lang/Object;
.source "QMUIWebViewBridgeHandler.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->fetchAndMessageFromJs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 52
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 6

    .line 55
    invoke-static {p1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 58
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 59
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 60
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 61
    const-string v2, "callbackId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 62
    const-string v3, "data"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 63
    new-instance v3, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;

    invoke-direct {v3, p0, v2}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1$1;-><init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 79
    const-string v4, "__cmd__"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 80
    iget-object v5, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-static {v5, v4, v2, v3}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->access$100(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;Ljava/lang/String;Lorg/json/JSONObject;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 82
    :catchall_0
    :try_start_2
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;->this$0:Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;

    invoke-virtual {v2, v1, v3}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->handleMessage(Ljava/lang/String;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 86
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    return-void
.end method
