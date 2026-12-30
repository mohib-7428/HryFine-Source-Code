.class public abstract Lcom/bytedance/sdk/openadsdk/component/gf/rz;
.super Lcom/bytedance/sdk/openadsdk/core/ct/yo;
.source "SourceFile"


# instance fields
.field ahm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

.field at:Lcom/bytedance/sdk/openadsdk/core/widget/rz;

.field ct:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field final fi:Lcom/bytedance/sdk/openadsdk/component/gf/noq;

.field gf:Lcom/bytedance/sdk/openadsdk/core/widget/um;

.field kgy:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field noq:Lcom/bytedance/sdk/openadsdk/core/widget/um;

.field nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field ra:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field uq:Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

.field yo:Lcom/bytedance/sdk/openadsdk/core/ct/fi;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/yo;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/gf/noq;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/gf/noq;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->fi:Lcom/bytedance/sdk/openadsdk/component/gf/noq;

    return-void
.end method


# virtual methods
.method public abstract getAdIconView()Lcom/bytedance/sdk/openadsdk/core/ct/uq;
.end method

.method public getAdLogo()Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->uq:Lcom/bytedance/sdk/openadsdk/core/widget/PAGLogoView;

    return-object v0
.end method

.method public abstract getAdTitleTextView()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
.end method

.method public getBackImage()Lcom/bytedance/sdk/openadsdk/core/ct/uq;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    return-object v0
.end method

.method public getClickButton()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->ct:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    return-object v0
.end method

.method public getContent()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    return-object v0
.end method

.method public getDspAdChoice()Lcom/bytedance/sdk/openadsdk/core/widget/rz;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->at:Lcom/bytedance/sdk/openadsdk/core/widget/rz;

    return-object v0
.end method

.method public getHostAppIcon()Lcom/bytedance/sdk/openadsdk/core/widget/um;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    return-object v0
.end method

.method public getHostAppName()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    return-object v0
.end method

.method public getIconOnlyView()Lcom/bytedance/sdk/openadsdk/core/widget/um;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->gf:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    return-object v0
.end method

.method public getImageView()Lcom/bytedance/sdk/openadsdk/core/ct/uq;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    return-object v0
.end method

.method public getOverlayLayout()Lcom/bytedance/sdk/openadsdk/core/ct/ct;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getScoreBar()Lcom/bytedance/sdk/openadsdk/core/widget/xh;
.end method

.method public getTitle()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    return-object v0
.end method

.method public getTopCountDown()Lcom/bytedance/sdk/openadsdk/core/ct/fi;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->fi:Lcom/bytedance/sdk/openadsdk/component/gf/noq;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/noq;->getTopCountDown()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTopDisLike()Landroid/view/View;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->fi:Lcom/bytedance/sdk/openadsdk/component/gf/noq;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/noq;->getTopDislike()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTopSkip()Lcom/bytedance/sdk/openadsdk/core/ct/uq;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->fi:Lcom/bytedance/sdk/openadsdk/component/gf/noq;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/noq;->getTopSkip()Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getUserInfo()Landroid/view/View;
.end method

.method public getVideoContainer()Lcom/bytedance/sdk/openadsdk/core/ct/rz;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/gf/rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    return-object v0
.end method
