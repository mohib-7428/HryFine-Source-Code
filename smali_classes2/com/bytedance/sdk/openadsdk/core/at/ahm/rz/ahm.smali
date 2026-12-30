.class public Lcom/bytedance/sdk/openadsdk/core/at/ahm/rz/ahm;
.super Lcom/bytedance/adsdk/ahm/noq;
.source "SourceFile"


# instance fields
.field private kgy:Lcom/bytedance/adsdk/ugeno/ct;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/noq;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/adsdk/ugeno/ct;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/rz/ahm;->kgy:Lcom/bytedance/adsdk/ugeno/ct;

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 22
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/noq;->onAttachedToWindow()V

    .line 23
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/rz/ahm;->kgy:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 24
    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/ct;->yo()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 30
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/noq;->onDetachedFromWindow()V

    .line 31
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/rz/ahm;->kgy:Lcom/bytedance/adsdk/ugeno/ct;

    if-eqz v0, :cond_0

    .line 32
    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/ct;->fi()V

    :cond_0
    return-void
.end method
