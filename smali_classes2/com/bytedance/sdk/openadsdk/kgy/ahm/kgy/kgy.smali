.class public Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;
.super Lcom/bytedance/sdk/openadsdk/core/gf/kgy;
.source "SourceFile"


# instance fields
.field private at:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

.field private kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected kgy(Landroid/view/View;ILcom/bytedance/sdk/openadsdk/core/model/dg;)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V
    .locals 2

    .line 46
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 47
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setExtraFuncationHelper(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;->at:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    return-void
.end method
