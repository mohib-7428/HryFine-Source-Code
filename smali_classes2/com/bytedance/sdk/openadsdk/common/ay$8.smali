.class Lcom/bytedance/sdk/openadsdk/common/ay$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/ay;->at()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/ay;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$8;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 210
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$8;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->uq(Lcom/bytedance/sdk/openadsdk/common/ay;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 211
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$8;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm()V

    .line 212
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$8;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z

    :cond_0
    return-void
.end method
