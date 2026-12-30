.class Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->uq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 175
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 176
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/view/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)Z

    :cond_0
    return-void
.end method
