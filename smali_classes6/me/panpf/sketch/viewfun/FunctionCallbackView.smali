.class public abstract Lme/panpf/sketch/viewfun/FunctionCallbackView;
.super Landroid/widget/ImageView;
.source "FunctionCallbackView.java"

# interfaces
.implements Lme/panpf/sketch/SketchView;


# instance fields
.field private clickListenerProxy:Lme/panpf/sketch/viewfun/OnClickListenerProxy;

.field private displayListenerProxy:Lme/panpf/sketch/viewfun/DisplayListenerProxy;

.field private functions:Lme/panpf/sketch/viewfun/ViewFunctions;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field private progressListenerProxy:Lme/panpf/sketch/viewfun/ProgressListenerProxy;

.field wrappedClickListener:Landroid/view/View$OnClickListener;

.field wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

.field wrappedProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 59
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 64
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 68
    new-instance v0, Lme/panpf/sketch/viewfun/DisplayListenerProxy;

    invoke-direct {v0, p0}, Lme/panpf/sketch/viewfun/DisplayListenerProxy;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->displayListenerProxy:Lme/panpf/sketch/viewfun/DisplayListenerProxy;

    .line 69
    new-instance v0, Lme/panpf/sketch/viewfun/ProgressListenerProxy;

    invoke-direct {v0, p0}, Lme/panpf/sketch/viewfun/ProgressListenerProxy;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->progressListenerProxy:Lme/panpf/sketch/viewfun/ProgressListenerProxy;

    .line 70
    new-instance v0, Lme/panpf/sketch/viewfun/OnClickListenerProxy;

    invoke-direct {v0, p0}, Lme/panpf/sketch/viewfun/OnClickListenerProxy;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->clickListenerProxy:Lme/panpf/sketch/viewfun/OnClickListenerProxy;

    .line 72
    invoke-super {p0, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->updateClickable()V

    return-void
.end method

.method private setDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eq p2, p3, :cond_0

    .line 191
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDrawableChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 192
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDisplayCache()Lme/panpf/sketch/request/DisplayCache;
    .locals 1

    .line 248
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RequestFunction;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayListener()Lme/panpf/sketch/request/DisplayListener;
    .locals 1

    .line 222
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->displayListenerProxy:Lme/panpf/sketch/viewfun/DisplayListenerProxy;

    return-object v0
.end method

.method public getDownloadProgressListener()Lme/panpf/sketch/request/DownloadProgressListener;
    .locals 1

    .line 233
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->showDownloadProgressFunction:Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 234
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->progressListenerProxy:Lme/panpf/sketch/viewfun/ProgressListenerProxy;

    return-object v0
.end method

.method getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;
    .locals 1

    .line 79
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->functions:Lme/panpf/sketch/viewfun/ViewFunctions;

    if-nez v0, :cond_1

    .line 80
    monitor-enter p0

    .line 81
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->functions:Lme/panpf/sketch/viewfun/ViewFunctions;

    if-nez v0, :cond_0

    .line 82
    new-instance v0, Lme/panpf/sketch/viewfun/ViewFunctions;

    invoke-direct {v0, p0}, Lme/panpf/sketch/viewfun/ViewFunctions;-><init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->functions:Lme/panpf/sketch/viewfun/ViewFunctions;

    .line 84
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 86
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->functions:Lme/panpf/sketch/viewfun/ViewFunctions;

    return-object v0
.end method

.method public getOnClickListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 139
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->clickListenerProxy:Lme/panpf/sketch/viewfun/OnClickListenerProxy;

    return-object v0
.end method

.method public getOnLongClickListener()Landroid/view/View$OnLongClickListener;
    .locals 1

    .line 149
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->longClickListener:Landroid/view/View$OnLongClickListener;

    return-object v0
.end method

.method public getOptions()Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 207
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RequestFunction;->getDisplayOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    return-object v0
.end method

.method public isUseSmallerThumbnails()Z
    .locals 1

    .line 258
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->isZoomEnabled()Z

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 116
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ViewFunctions;->onAttachedToWindow()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 122
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 123
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDetachedFromWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 124
    invoke-super {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 105
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 106
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 6

    .line 91
    invoke-super/range {p0 .. p5}, Landroid/widget/ImageView;->onLayout(ZIIII)V

    .line 93
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lme/panpf/sketch/viewfun/ViewFunctions;->onLayout(ZIIII)V

    return-void
.end method

.method public onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)V
    .locals 1

    .line 199
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 200
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->onSizeChanged(IIII)V

    .line 100
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/viewfun/ViewFunctions;->onSizeChanged(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 111
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ViewFunctions;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public setDisplayCache(Lme/panpf/sketch/request/DisplayCache;)V
    .locals 1

    .line 253
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/RequestFunction;->setDisplayCache(Lme/panpf/sketch/request/DisplayCache;)V

    return-void
.end method

.method public setDisplayListener(Lme/panpf/sketch/request/DisplayListener;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedDisplayListener:Lme/panpf/sketch/request/DisplayListener;

    return-void
.end method

.method public setDownloadProgressListener(Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 182
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 183
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 184
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 186
    const-string v1, "setImageDrawable"

    invoke-direct {p0, v1, v0, p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->setDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 2

    .line 173
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 174
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 175
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 177
    const-string v1, "setImageResource"

    invoke-direct {p0, v1, v0, p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->setDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .locals 2

    .line 164
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 165
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 166
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 168
    const-string v1, "setImageURI"

    invoke-direct {p0, v1, v0, p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->setDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->wrappedClickListener:Landroid/view/View$OnClickListener;

    .line 145
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->updateClickable()V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 154
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 155
    iput-object p1, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->longClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOptions(Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 1

    if-nez p1, :cond_0

    .line 213
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object p1

    iget-object p1, p1, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/RequestFunction;->getDisplayOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayOptions;->reset()V

    goto :goto_0

    .line 215
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->requestFunction:Lme/panpf/sketch/viewfun/RequestFunction;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/RequestFunction;->getDisplayOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->copy(Lme/panpf/sketch/request/DisplayOptions;)V

    :goto_0
    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 2

    .line 130
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->getFunctions()Lme/panpf/sketch/viewfun/ViewFunctions;

    move-result-object v0

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ViewFunctions;->zoomFunction:Lme/panpf/sketch/viewfun/ImageZoomFunction;

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->getZoomer()Lme/panpf/sketch/zoom/ImageZoomer;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    if-eq p1, v1, :cond_0

    .line 132
    invoke-virtual {v0, p1}, Lme/panpf/sketch/viewfun/ImageZoomFunction;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    .line 134
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :goto_0
    return-void
.end method

.method updateClickable()V
    .locals 1

    .line 159
    iget-object v0, p0, Lme/panpf/sketch/viewfun/FunctionCallbackView;->clickListenerProxy:Lme/panpf/sketch/viewfun/OnClickListenerProxy;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/OnClickListenerProxy;->isClickable()Z

    move-result v0

    invoke-virtual {p0, v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->setClickable(Z)V

    return-void
.end method
