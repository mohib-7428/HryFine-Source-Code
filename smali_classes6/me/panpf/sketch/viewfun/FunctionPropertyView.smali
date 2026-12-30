.class public abstract Lme/panpf/sketch/viewfun/FunctionPropertyView;
.super Lme/panpf/sketch/viewfun/FunctionCallbackView;
.source "FunctionPropertyView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lme/panpf/sketch/viewfun/FunctionCallbackView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lme/panpf/sketch/viewfun/FunctionCallbackView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public getImageFrom()Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 305
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getZoomer()Lme/panpf/sketch/zoom/ImageZoomer;
    .locals 1

    .line 391
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->getZoomer()Lme/panpf/sketch/zoom/ImageZoomer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public isClickPlayGifEnabled()Z
    .locals 1

    .line 101
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isClickRetryOnDisplayErrorEnabled()Z
    .locals 1

    .line 77
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->isClickRetryOnDisplayErrorEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isClickRetryOnPauseDownloadEnabled()Z
    .locals 1

    .line 53
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->isClickRetryOnPauseDownloadEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShowDownloadProgressEnabled()Z
    .locals 1

    .line 147
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShowGifFlagEnabled()Z
    .locals 1

    .line 314
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShowImageFromEnabled()Z
    .locals 1

    .line 277
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isShowPressedStatusEnabled()Z
    .locals 1

    .line 212
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isZoomEnabled()Z
    .locals 1

    .line 361
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setClickPlayGifEnabled(I)V
    .locals 1

    if-lez p1, :cond_0

    .line 111
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setClickPlayGifEnabled(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setClickPlayGifEnabled(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 123
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-nez v2, :cond_0

    .line 124
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    new-instance v2, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    invoke-direct {v2, p0}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v2, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    goto :goto_0

    :cond_0
    move v0, v1

    .line 128
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ClickPlayGifFunction;->setPlayIconDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    or-int/2addr v0, p1

    goto :goto_1

    .line 130
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    if-eqz p1, :cond_2

    .line 131
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    const/4 v1, 0x0

    iput-object v1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->clickPlayGifFunction:Lme/panpf/sketch/viewfun/ClickPlayGifFunction;

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    .line 137
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->updateClickable()V

    .line 138
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setClickRetryOnDisplayErrorEnabled(Z)V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->isClickRetryOnDisplayErrorEnabled()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-nez v0, :cond_1

    .line 89
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    new-instance v1, Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-direct {v1, p0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v1, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    .line 91
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->setClickRetryOnDisplayErrorEnabled(Z)V

    .line 92
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->updateClickable()V

    return-void
.end method

.method public setClickRetryOnPauseDownloadEnabled(Z)V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->isClickRetryOnPauseDownloadEnabled()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    if-nez v0, :cond_1

    .line 65
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    new-instance v1, Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-direct {v1, p0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v1, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    .line 67
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->clickRetryFunction:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->setClickRetryOnPauseDownloadEnabled(Z)V

    .line 68
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->updateClickable()V

    return-void
.end method

.method public setShowDownloadProgressEnabled(Z)V
    .locals 2

    const/high16 v0, 0x22000000

    const/4 v1, 0x0

    .line 154
    invoke-virtual {p0, p1, v0, v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowDownloadProgressEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setShowDownloadProgressEnabled(ZI)V
    .locals 1

    const/4 v0, 0x0

    .line 174
    invoke-virtual {p0, p1, p2, v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowDownloadProgressEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setShowDownloadProgressEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 188
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-nez p1, :cond_0

    .line 189
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    new-instance v1, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    invoke-direct {v1, p0}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V

    iput-object v1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    goto :goto_0

    :cond_0
    move v0, v1

    .line 192
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    invoke-virtual {p1, p2}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->setMaskColor(I)Z

    move-result p1

    or-int/2addr p1, v0

    .line 193
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p2

    iget-object p2, p2, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    invoke-virtual {p2, p3}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->setMaskShaper(Lme/panpf/sketch/shaper/ImageShaper;)Z

    move-result p2

    or-int v0, p1, p2

    goto :goto_1

    .line 195
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-eqz p1, :cond_2

    .line 196
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    const/4 p2, 0x0

    iput-object p2, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setShowDownloadProgressEnabled(ZLme/panpf/sketch/shaper/ImageShaper;)V
    .locals 1

    const/high16 v0, 0x22000000

    .line 164
    invoke-virtual {p0, p1, v0, p2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowDownloadProgressEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setShowGifFlagEnabled(I)V
    .locals 1

    if-lez p1, :cond_0

    .line 353
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowGifFlagEnabled(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setShowGifFlagEnabled(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 327
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v2

    iget-object v2, v2, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-nez v2, :cond_0

    .line 328
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    new-instance v2, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    invoke-direct {v2, p0}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v2, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    goto :goto_0

    :cond_0
    move v0, v1

    .line 332
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v1

    iget-object v1, v1, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    invoke-virtual {v1, p1}, Lme/panpf/sketch/viewfun/ShowGifFlagFunction;->setGifFlagDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    or-int/2addr v0, p1

    goto :goto_1

    .line 334
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    if-eqz p1, :cond_2

    .line 335
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    const/4 v1, 0x0

    iput-object v1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showGifFlagFunction:Lme/panpf/sketch/viewfun/ShowGifFlagFunction;

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    .line 341
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setShowImageFromEnabled(Z)V
    .locals 3

    .line 285
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->isShowImageFromEnabled()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 290
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    new-instance v1, Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    invoke-direct {v1, p0}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;-><init>(Landroid/view/View;)V

    iput-object v1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    .line 291
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    const-string v1, "setShowImageFromEnabled"

    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v1, v0, v2}, Lme/panpf/sketch/viewfun/ShowImageFromFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    goto :goto_0

    .line 293
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iput-object v0, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showImageFromFunction:Lme/panpf/sketch/viewfun/ShowImageFromFunction;

    .line 296
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    return-void
.end method

.method public setShowPressedStatusEnabled(Z)V
    .locals 2

    const/high16 v0, 0x33000000

    const/4 v1, 0x0

    .line 219
    invoke-virtual {p0, p1, v0, v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowPressedStatusEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setShowPressedStatusEnabled(ZI)V
    .locals 1

    const/4 v0, 0x0

    .line 239
    invoke-virtual {p0, p1, p2, v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowPressedStatusEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setShowPressedStatusEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 253
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-nez p1, :cond_0

    .line 254
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    new-instance v1, Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-direct {v1, p0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V

    iput-object v1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    goto :goto_0

    :cond_0
    move v0, v1

    .line 257
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-virtual {p1, p2}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->setMaskColor(I)Z

    move-result p1

    or-int/2addr p1, v0

    .line 258
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p2

    iget-object p2, p2, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-virtual {p2, p3}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->setMaskShaper(Lme/panpf/sketch/shaper/ImageShaper;)Z

    move-result p2

    or-int v0, p1, p2

    goto :goto_1

    .line 260
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    if-eqz p1, :cond_2

    .line 261
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    const/4 p2, 0x0

    iput-object p2, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->showPressedFunction:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    .line 267
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    :cond_3
    return-void
.end method

.method public setShowPressedStatusEnabled(ZLme/panpf/sketch/shaper/ImageShaper;)V
    .locals 1

    const/high16 v0, 0x33000000

    .line 229
    invoke-virtual {p0, p1, v0, p2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setShowPressedStatusEnabled(ZILme/panpf/sketch/shaper/ImageShaper;)V

    return-void
.end method

.method public setZoomEnabled(Z)V
    .locals 3

    .line 368
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->isZoomEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 372
    const-string v1, "setZoomEnabled"

    if-eqz p1, :cond_1

    .line 373
    new-instance p1, Lme/panpf/sketch/viewfun/ImageZoomFunction;

    invoke-direct {p1, p0}, Lme/panpf/sketch/viewfun/ImageZoomFunction;-><init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V

    .line 374
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v1, v0, v2}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    .line 376
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iput-object p1, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    goto :goto_0

    .line 378
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    invoke-virtual {p1, v1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->recycle(Ljava/lang/String;)V

    .line 380
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iput-object v0, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    :goto_0
    return-void
.end method
