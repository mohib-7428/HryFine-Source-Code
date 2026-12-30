.class Lcom/bytedance/sdk/openadsdk/common/gm$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/gm;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/gm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm$4;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 137
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm$4;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm(Lcom/bytedance/sdk/openadsdk/common/gm;)Lcom/bytedance/sdk/openadsdk/common/gm$kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm$4;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm(Lcom/bytedance/sdk/openadsdk/common/gm;)Lcom/bytedance/sdk/openadsdk/common/gm$kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/common/gm$kgy;->ahm()V

    :cond_0
    return-void
.end method
