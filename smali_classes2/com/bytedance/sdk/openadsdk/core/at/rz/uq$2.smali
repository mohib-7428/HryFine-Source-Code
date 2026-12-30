.class Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;
.super Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V
    .locals 6

    .line 116
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 119
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 120
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;)Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 121
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;)Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;->yo()V

    :cond_0
    return-void
.end method
