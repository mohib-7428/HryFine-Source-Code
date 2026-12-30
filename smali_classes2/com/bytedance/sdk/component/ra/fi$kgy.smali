.class public Lcom/bytedance/sdk/component/ra/fi$kgy;
.super Landroid/webkit/WebViewClient;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/ra/fi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1258
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 7

    .line 1266
    instance-of v0, p1, Lcom/bytedance/sdk/component/ra/noq;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->kgy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1267
    invoke-virtual {p1}, Landroid/webkit/WebView;->getOriginalUrl()Ljava/lang/String;

    move-result-object v5

    .line 1268
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 1269
    new-instance v0, Lcom/bytedance/sdk/component/ra/fi$kgy$1;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/component/ra/fi$kgy$1;-><init>(Lcom/bytedance/sdk/component/ra/fi$kgy;Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "webview_render_exception"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/ioy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/utils/ioy$kgy;)V

    .line 1297
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_1

    .line 1298
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z

    move-result p1

    return p1

    :cond_1
    if-eqz p1, :cond_2

    .line 1330
    new-instance p2, Lcom/bytedance/sdk/component/ra/fi$kgy$2;

    invoke-direct {p2, p0, p1}, Lcom/bytedance/sdk/component/ra/fi$kgy$2;-><init>(Lcom/bytedance/sdk/component/ra/fi$kgy;Landroid/webkit/WebView;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    const/4 p1, 0x1

    return p1
.end method
