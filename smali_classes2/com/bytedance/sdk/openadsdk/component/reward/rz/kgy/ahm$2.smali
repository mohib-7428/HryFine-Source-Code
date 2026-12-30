.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;
.super Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ra()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V
    .locals 7

    .line 203
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    move v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 207
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 209
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->fi(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 214
    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 216
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 217
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_1

    .line 218
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->gf(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 219
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object p1

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const-string p3, ""

    :goto_0
    const/4 v0, 0x0

    invoke-interface {p1, p3, p2, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    .line 224
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;J)J

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 11

    .line 229
    invoke-super {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    .line 230
    const-string v0, "onReceivedError errorCode:%d, description:%s, failingUrl:%s"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1, p3, p4}, [Ljava/lang/Object;

    .line 231
    invoke-static {p4}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->ahm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 232
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->noq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    if-eqz p4, :cond_0

    .line 233
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v10, v3

    goto :goto_0

    :cond_0
    move v10, v2

    .line 234
    :goto_0
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->noq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-static {p4}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->ahm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-virtual/range {v4 .. v10}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_1
    if-eqz v0, :cond_2

    .line 236
    const-string p1, "image"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v3

    goto :goto_1

    :cond_2
    move p1, v2

    :goto_1
    if-eqz v0, :cond_3

    .line 237
    const-string p3, "mp4"

    invoke-virtual {v0, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    move v2, v3

    :cond_3
    if-nez p1, :cond_5

    if-nez v2, :cond_5

    .line 238
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_5

    .line 239
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 240
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_5

    .line 241
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 242
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object p1

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object p3

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_4
    const-string p3, ""

    :goto_2
    const/4 p4, 0x3

    invoke-interface {p1, p3, p4, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    :cond_5
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 4

    .line 250
    const-string v0, "onReceivedSslError error:%s"

    filled-new-array {v0, p3}, [Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 252
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 253
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 254
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 255
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/net/http/SslError;->getPrimaryError()I

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x3

    invoke-interface {v0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    .line 259
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 5

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ra(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->nu(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I

    .line 270
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->at(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ra(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy(Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;Ljava/lang/String;)Lcom/bykv/vk/openvk/preload/geckox/model/WebResourceResponseModel;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 271
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/preload/geckox/model/WebResourceResponseModel;->getWebResourceResponse()Landroid/webkit/WebResourceResponse;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 272
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->twf(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I

    .line 274
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/preload/geckox/model/WebResourceResponseModel;->getWebResourceResponse()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_1
    if-eqz v0, :cond_2

    .line 276
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/preload/geckox/model/WebResourceResponseModel;->getMsg()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 277
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kus(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)I

    .line 279
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    .line 281
    const-string v1, "SOYigA+4QMmUT8VeiQG0Gl7/OJAQqA=="

    const/16 v2, 0x119

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCBK4hXfdjmQKybdeBTdI="

    const-string v4, "buAkkxqQaMmEQ9lavBCnLR+8"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 282
    const-string v1, "LandingPageModel"

    const-string v2, "shouldInterceptRequest url error"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 283
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method
