.class public abstract Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;
.super Ljava/lang/Object;
.source "QMUIWebViewBridgeHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;
    }
.end annotation


# static fields
.field private static final MESSAGE_CALLBACK_ID:Ljava/lang/String; = "callbackId"

.field private static final MESSAGE_CMD_GET_SUPPORTED_CMD_LIST:Ljava/lang/String; = "getSupportedCmdList"

.field private static final MESSAGE_DATA:Ljava/lang/String; = "data"

.field private static final MESSAGE_INNER_CMD_NAME:Ljava/lang/String; = "__cmd__"

.field private static final MESSAGE_JS_FETCH_SCRIPT:Ljava/lang/String; = "QMUIBridge._fetchQueueFromNative()"

.field private static final MESSAGE_JS_RESPONSE_SCRIPT:Ljava/lang/String; = "QMUIBridge._handleResponseFromNative($data$)"

.field private static final MESSAGE_PARAM_HOLDER:Ljava/lang/String; = "$data$"


# instance fields
.field private mStartupMessageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mStartupMessageList:Ljava/util/List;

    .line 30
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mWebView:Landroid/webkit/WebView;

    return-void
.end method

.method static synthetic access$000(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;)Landroid/webkit/WebView;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;Ljava/lang/String;Lorg/json/JSONObject;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->handleInnerMessage(Ljava/lang/String;Lorg/json/JSONObject;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V

    return-void
.end method

.method public static escape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 122
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    const-string v0, "\\"

    const-string v1, "\\\\"

    .line 126
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\""

    .line 127
    const-string v1, "\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_1
    :goto_0
    const-string p0, "\"null\""

    return-object p0
.end method

.method private handleInnerMessage(Ljava/lang/String;Lorg/json/JSONObject;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V
    .locals 0

    .line 95
    const-string p2, "getSupportedCmdList"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 96
    new-instance p1, Lorg/json/JSONArray;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->getSupportedCmdList()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;->finish(Ljava/lang/Object;)V

    return-void

    .line 98
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "not a inner api message. fallback to custom message"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 108
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\\\"

    const-string v2, "\\"

    .line 112
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\\""

    const-string v2, "\""

    .line 113
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 114
    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method


# virtual methods
.method public final evaluateBridgeScript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mStartupMessageList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 35
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :goto_0
    return-void
.end method

.method fetchAndMessageFromJs()V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;

    invoke-direct {v1, p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$1;-><init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;)V

    const-string v2, "QMUIBridge._fetchQueueFromNative()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method protected abstract getSupportedCmdList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method protected abstract handleMessage(Ljava/lang/String;Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler$MessageFinishCallback;)V
.end method

.method onBridgeLoaded()V
    .locals 4

    .line 42
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mStartupMessageList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 43
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 44
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mWebView:Landroid/webkit/WebView;

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/webkit/ValueCallback;

    invoke-virtual {v2, v3, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewBridgeHandler;->mStartupMessageList:Ljava/util/List;

    :cond_1
    return-void
.end method
