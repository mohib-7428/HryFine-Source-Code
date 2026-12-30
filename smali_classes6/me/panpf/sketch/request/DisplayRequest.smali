.class public Lme/panpf/sketch/request/DisplayRequest;
.super Lme/panpf/sketch/request/LoadRequest;
.source "DisplayRequest.java"


# instance fields
.field private displayListener:Lme/panpf/sketch/request/DisplayListener;

.field private displayOptions:Lme/panpf/sketch/request/DisplayOptions;

.field protected displayResult:Lme/panpf/sketch/request/DisplayResult;

.field private requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

.field private viewInfo:Lme/panpf/sketch/request/ViewInfo;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)V
    .locals 10

    move-object v8, p0

    move-object/from16 v9, p7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v7, p9

    .line 51
    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/request/LoadRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/LoadOptions;Lme/panpf/sketch/request/LoadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    move-object/from16 v0, p6

    .line 53
    iput-object v0, v8, Lme/panpf/sketch/request/DisplayRequest;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    move-object v0, p5

    .line 54
    iput-object v0, v8, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 55
    iput-object v9, v8, Lme/panpf/sketch/request/DisplayRequest;->requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

    move-object/from16 v0, p8

    .line 56
    iput-object v0, v8, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    .line 58
    invoke-virtual {v9, p0}, Lme/panpf/sketch/request/RequestAndViewBinder;->setDisplayRequest(Lme/panpf/sketch/request/DisplayRequest;)V

    .line 59
    const-string v0, "DisplayRequest"

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->setLogName(Ljava/lang/String;)V

    return-void
.end method

.method private displayImage(Landroid/graphics/drawable/Drawable;)V
    .locals 7

    .line 228
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    if-eqz v0, :cond_1

    .line 229
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 230
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Request end before call completed. %s. %s"

    invoke-static {p1, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 236
    :cond_1
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_3

    .line 237
    move-object v2, p1

    check-cast v2, Landroid/graphics/drawable/BitmapDrawable;

    .line 238
    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 240
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getErrorTracker()Lme/panpf/sketch/ErrorTracker;

    move-result-object v0

    .line 241
    check-cast p1, Lme/panpf/sketch/drawable/SketchDrawable;

    invoke-virtual {v0, p0, p1}, Lme/panpf/sketch/ErrorTracker;->onBitmapRecycledOnDisplay(Lme/panpf/sketch/request/DisplayRequest;Lme/panpf/sketch/drawable/SketchDrawable;)V

    .line 244
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 245
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    .line 246
    invoke-interface {p1}, Lme/panpf/sketch/drawable/SketchDrawable;->getInfo()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {p1, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 245
    const-string v1, "Display image exception. bitmap recycled. %s. %s. %s. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 249
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->runErrorInMainThread()V

    return-void

    .line 255
    :cond_3
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v2

    if-eqz v2, :cond_5

    :cond_4
    if-eqz v0, :cond_5

    .line 256
    new-instance v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 257
    invoke-virtual {v3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v3

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v4}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v4

    invoke-direct {v0, v2, p1, v3, v4}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    move-object p1, v0

    .line 260
    :cond_5
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestAndViewBinder;->getView()Lme/panpf/sketch/SketchView;

    move-result-object v0

    .line 261
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 263
    instance-of v1, p1, Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v1, :cond_6

    .line 264
    move-object v1, p1

    check-cast v1, Lme/panpf/sketch/drawable/SketchRefDrawable;

    invoke-interface {v1}, Lme/panpf/sketch/drawable/SketchRefDrawable;->getInfo()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 263
    :cond_6
    const-string v1, "unknown"

    .line 266
    :goto_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    .line 267
    invoke-virtual {v3}, Lme/panpf/sketch/request/DisplayResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/request/ImageFrom;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v3, v1, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v1

    .line 266
    const-string v3, "Display image completed. %s. %s. view(%s). %s. %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 271
    :cond_7
    sget-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v1}, Lme/panpf/sketch/request/DisplayRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 273
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Lme/panpf/sketch/display/ImageDisplayer;->display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V

    .line 275
    iget-object p1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz p1, :cond_8

    .line 276
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v2

    invoke-interface {p1, v0, v1, v2}, Lme/panpf/sketch/request/DisplayListener;->onCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    :cond_8
    return-void
.end method


# virtual methods
.method protected displayCompleted()V
    .locals 0

    .line 206
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->postRunCompleted()V

    return-void
.end method

.method protected doCancel(Lme/panpf/sketch/request/CancelCause;)V
    .locals 0

    .line 114
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    .line 116
    iget-object p1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz p1, :cond_0

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->postRunCanceled()V

    :cond_0
    return-void
.end method

.method protected doError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 1

    .line 104
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    invoke-super {p0, p1}, Lme/panpf/sketch/request/LoadRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    goto :goto_1

    .line 105
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DisplayRequest;->setErrorCause(Lme/panpf/sketch/request/ErrorCause;)V

    .line 106
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->postRunError()V

    :goto_1
    return-void
.end method

.method public getMemoryCacheKey()Ljava/lang/String;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOptions()Lme/panpf/sketch/request/DisplayOptions;
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    return-object v0
.end method

.method public bridge synthetic getOptions()Lme/panpf/sketch/request/DownloadOptions;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOptions()Lme/panpf/sketch/request/LoadOptions;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    return-object v0
.end method

.method public getViewInfo()Lme/panpf/sketch/request/ViewInfo;
    .locals 1

    .line 73
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    return-object v0
.end method

.method public isCanceled()Z
    .locals 4

    .line 86
    invoke-super {p0}, Lme/panpf/sketch/request/LoadRequest;->isCanceled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 91
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

    invoke-virtual {v0}, Lme/panpf/sketch/request/RequestAndViewBinder;->isBroken()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    .line 92
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 93
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "The request and the connection to the view are interrupted. %s. %s"

    invoke-static {v0, v3, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 95
    :cond_1
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->BIND_DISCONNECT:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method protected loadCompleted()V
    .locals 8

    .line 173
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLoadResult()Lme/panpf/sketch/request/LoadResult;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 174
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 175
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    .line 177
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v7

    .line 178
    new-instance v1, Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v6

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lme/panpf/sketch/drawable/SketchRefBitmap;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)V

    .line 181
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%s:waitingUse:new"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsWaitingUse(Ljava/lang/String;Z)V

    .line 184
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayOptions;->isCacheInMemoryDisabled()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 185
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Lme/panpf/sketch/cache/MemoryCache;->put(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)V

    .line 188
    :cond_0
    new-instance v2, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    .line 189
    new-instance v1, Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lme/panpf/sketch/request/DisplayResult;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    iput-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    .line 190
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->displayCompleted()V

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 191
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 192
    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getGifDrawable()Lme/panpf/sketch/drawable/SketchGifDrawable;

    move-result-object v1

    .line 197
    new-instance v2, Lme/panpf/sketch/request/DisplayResult;

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageFrom()Lme/panpf/sketch/request/ImageFrom;

    move-result-object v3

    invoke-virtual {v0}, Lme/panpf/sketch/request/LoadResult;->getImageAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    invoke-direct {v2, v1, v3, v0}, Lme/panpf/sketch/request/DisplayResult;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    iput-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    .line 198
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->displayCompleted()V

    goto :goto_0

    .line 200
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Not found data after load completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 201
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->DATA_LOST_AFTER_LOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->doError(Lme/panpf/sketch/request/ErrorCause;)V

    :goto_0
    return-void
.end method

.method protected postRunCompleted()V
    .locals 1

    .line 129
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DISPLAY:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 130
    invoke-super {p0}, Lme/panpf/sketch/request/LoadRequest;->postRunCompleted()V

    return-void
.end method

.method protected postRunError()V
    .locals 1

    .line 123
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DISPLAY:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 124
    invoke-super {p0}, Lme/panpf/sketch/request/LoadRequest;->postRunError()V

    return-void
.end method

.method protected runCanceledInMainThread()V
    .locals 2

    .line 303
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getCancelCause()Lme/panpf/sketch/request/CancelCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DisplayListener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    :cond_0
    return-void
.end method

.method protected runCompletedInMainThread()V
    .locals 3

    .line 211
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    const v0, 0x10002

    .line 213
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Drawable is null before call completed. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 219
    :cond_1
    invoke-direct {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->displayImage(Landroid/graphics/drawable/Drawable;)V

    .line 222
    instance-of v1, v0, Lme/panpf/sketch/drawable/SketchRefDrawable;

    if-eqz v1, :cond_2

    .line 223
    check-cast v0, Lme/panpf/sketch/drawable/SketchRefDrawable;

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s:waitingUse:finish"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsWaitingUse(Ljava/lang/String;Z)V

    :cond_2
    return-void
.end method

.method protected runErrorInMainThread()V
    .locals 4

    .line 282
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10002

    .line 283
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before call error. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 289
    :cond_1
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->FAILED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 291
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 292
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

    invoke-virtual {v2}, Lme/panpf/sketch/request/RequestAndViewBinder;->getView()Lme/panpf/sketch/SketchView;

    move-result-object v2

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v0, v1, v2, v3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 293
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayRequest;->requestAndViewBinder:Lme/panpf/sketch/request/RequestAndViewBinder;

    invoke-virtual {v2}, Lme/panpf/sketch/request/RequestAndViewBinder;->getView()Lme/panpf/sketch/SketchView;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lme/panpf/sketch/display/ImageDisplayer;->display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V

    .line 296
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v0, :cond_3

    .line 297
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getErrorCause()Lme/panpf/sketch/request/ErrorCause;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/request/DisplayListener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    :cond_3
    return-void
.end method

.method protected runLoad()V
    .locals 5

    .line 135
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->isCanceled()Z

    move-result v0

    const v1, 0x10002

    if-eqz v0, :cond_1

    .line 136
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Request end before decode. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 143
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayRequest;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->isCacheInDiskDisabled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 144
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->CHECK_MEMORY_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/DisplayRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 145
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v0

    .line 146
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lme/panpf/sketch/cache/MemoryCache;->get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 148
    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_3

    .line 149
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 150
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 150
    const-string v3, "From memory get drawable. bitmap=%s. %s. %s"

    invoke-static {v0, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 155
    :cond_2
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s:waitingUse:fromMemory"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v2, v0, v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsWaitingUse(Ljava/lang/String;Z)V

    .line 157
    new-instance v0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v0, v2, v1}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    .line 158
    new-instance v1, Lme/panpf/sketch/request/DisplayResult;

    sget-object v3, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v2

    invoke-direct {v1, v0, v3, v2}, Lme/panpf/sketch/request/DisplayResult;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    iput-object v1, p0, Lme/panpf/sketch/request/DisplayRequest;->displayResult:Lme/panpf/sketch/request/DisplayResult;

    .line 159
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->displayCompleted()V

    return-void

    .line 162
    :cond_3
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getMemoryCacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/MemoryCache;->remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 163
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getThreadName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Memory cache drawable recycled. bitmap=%s. %s. %s"

    invoke-static {v0, v2, v1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 168
    :cond_4
    invoke-super {p0}, Lme/panpf/sketch/request/LoadRequest;->runLoad()V

    return-void
.end method
