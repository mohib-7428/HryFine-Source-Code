.class public Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;
.super Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
.source "SourceFile"


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

.field private final kgy:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 21
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    invoke-direct {v0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->kgy:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    .line 23
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    invoke-direct {v0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    const/4 p1, 0x0

    .line 25
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;->setBackgroundColor(I)V

    .line 26
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public getMarkView()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    return-object v0
.end method

.method public getVideoView()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->kgy:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    return-object v0
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
