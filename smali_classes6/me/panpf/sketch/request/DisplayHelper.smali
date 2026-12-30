.class public Lme/panpf/sketch/request/DisplayHelper;
.super Ljava/lang/Object;
.source "DisplayHelper.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "DisplayHelper"


# instance fields
.field private displayListener:Lme/panpf/sketch/request/DisplayListener;

.field private displayOptions:Lme/panpf/sketch/request/DisplayOptions;

.field private downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

.field private key:Ljava/lang/String;

.field private sketch:Lme/panpf/sketch/Sketch;

.field private sketchView:Lme/panpf/sketch/SketchView;

.field private uri:Ljava/lang/String;

.field private uriModel:Lme/panpf/sketch/uri/UriModel;

.field private viewInfo:Lme/panpf/sketch/request/ViewInfo;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Lme/panpf/sketch/request/DisplayOptions;

    invoke-direct {v0}, Lme/panpf/sketch/request/DisplayOptions;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 67
    new-instance v0, Lme/panpf/sketch/request/ViewInfo;

    invoke-direct {v0}, Lme/panpf/sketch/request/ViewInfo;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    return-void
.end method

.method private checkMemoryCache()Z
    .locals 7

    .line 728
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->isCacheInMemoryDisabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 732
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    .line 733
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v2}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v2

    invoke-interface {v2, v0}, Lme/panpf/sketch/cache/MemoryCache;->get(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 738
    :cond_1
    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v3

    const-string v4, "DisplayHelper"

    if-eqz v3, :cond_2

    .line 739
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v3}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/Configuration;->getMemoryCache()Lme/panpf/sketch/cache/MemoryCache;

    move-result-object v3

    invoke-interface {v3, v0}, Lme/panpf/sketch/cache/MemoryCache;->remove(Ljava/lang/String;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    .line 740
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 741
    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Memory cache drawable recycled. %s. view(%s)"

    invoke-static {v4, v2, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return v1

    .line 746
    :cond_2
    const-string v0, "%s:waitingUse:fromMemory"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsWaitingUse(Ljava/lang/String;Z)V

    const v0, 0x10002

    .line 748
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 749
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 750
    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Display image completed. %s. %s. view(%s)"

    invoke-static {v4, v1, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 753
    :cond_3
    new-instance v0, Lme/panpf/sketch/drawable/SketchBitmapDrawable;

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-direct {v0, v2, v1}, Lme/panpf/sketch/drawable/SketchBitmapDrawable;-><init>(Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/request/ImageFrom;)V

    .line 756
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 757
    :cond_4
    new-instance v1, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v3}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 758
    invoke-virtual {v5}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v5

    iget-object v6, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v6}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v6

    invoke-direct {v1, v3, v0, v5, v6}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    move-object v0, v1

    .line 763
    :cond_5
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 764
    invoke-interface {v1}, Lme/panpf/sketch/display/ImageDisplayer;->isAlwaysUse()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 765
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v1, v3, v0}, Lme/panpf/sketch/display/ImageDisplayer;->display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 767
    :cond_6
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v1, v0}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 769
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    if-eqz v1, :cond_7

    .line 770
    sget-object v3, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v2

    invoke-interface {v1, v0, v3, v2}, Lme/panpf/sketch/request/DisplayListener;->onCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)V

    .line 773
    :cond_7
    check-cast v0, Lme/panpf/sketch/drawable/SketchRefDrawable;

    const-string v1, "%s:waitingUse:finish"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lme/panpf/sketch/drawable/SketchRefDrawable;->setIsWaitingUse(Ljava/lang/String;Z)V

    return v2
.end method

.method private checkParam()Z
    .locals 5

    .line 573
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "DisplayHelper"

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 574
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "Uri is empty. view(%s)"

    invoke-static {v2, v4, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 577
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 578
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 579
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v4}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_0

    .line 580
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 581
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 582
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v4}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 584
    :cond_1
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0, v1}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 586
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

    invoke-static {v0, v1, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v3

    .line 590
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    if-nez v0, :cond_5

    .line 591
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "Not support uri. %s. view(%s)"

    invoke-static {v2, v4, v0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 594
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 595
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 596
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getErrorImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v4}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_1

    .line 597
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 598
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 599
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v4}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 601
    :cond_4
    :goto_1
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0, v1}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 603
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    sget-object v1, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    invoke-static {v0, v1, v3}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V

    return v3

    :cond_5
    const/4 v0, 0x1

    return v0
.end method

.method private checkRepeatRequest()Lme/panpf/sketch/request/DisplayRequest;
    .locals 5

    .line 829
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->findDisplayRequest(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 830
    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayRequest;->isFinished()Z

    move-result v1

    if-nez v1, :cond_3

    .line 831
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "DisplayHelper"

    const v3, 0x10002

    if-eqz v1, :cond_1

    .line 832
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 833
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "Repeat request. key=%s. view(%s)"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-object v0

    .line 837
    :cond_1
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 838
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    .line 839
    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayRequest;->getKey()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 838
    const-string v3, "Cancel old request. newKey=%s. oldKey=%s. view(%s)"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 841
    :cond_2
    sget-object v1, Lme/panpf/sketch/request/CancelCause;->BE_REPLACED_ON_HELPER:Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayRequest;->cancel(Lme/panpf/sketch/request/CancelCause;)Z

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private checkRequestLevel()Z
    .locals 8

    .line 779
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getRequestLevel()Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    sget-object v1, Lme/panpf/sketch/request/RequestLevel;->MEMORY:Lme/panpf/sketch/request/RequestLevel;

    const-string v2, "Request cancel. %s. view(%s). %s"

    const-string v3, "DisplayHelper"

    const/4 v4, 0x0

    const v5, 0x10002

    const/4 v6, 0x0

    if-ne v0, v1, :cond_2

    .line 780
    invoke-static {v5}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 781
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->PAUSE_LOAD:Lme/panpf/sketch/request/CancelCause;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    filled-new-array {v0, v1, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 785
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 786
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 787
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 789
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 790
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0, v4}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 792
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    sget-object v1, Lme/panpf/sketch/request/CancelCause;->PAUSE_LOAD:Lme/panpf/sketch/request/CancelCause;

    invoke-static {v0, v1, v6}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackCanceled(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/CancelCause;Z)V

    return v6

    .line 797
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getRequestLevel()Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    sget-object v1, Lme/panpf/sketch/request/RequestLevel;->LOCAL:Lme/panpf/sketch/request/RequestLevel;

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    invoke-virtual {v0}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 798
    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDiskCache()Lme/panpf/sketch/cache/DiskCache;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v7, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    invoke-virtual {v1, v7}, Lme/panpf/sketch/uri/UriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lme/panpf/sketch/cache/DiskCache;->exist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 800
    invoke-static {v5}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 801
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    filled-new-array {v0, v1, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 806
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getPauseDownloadImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 807
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 808
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getPauseDownloadImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 809
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    goto :goto_0

    .line 810
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 811
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 812
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v1, v0, v2, v3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 814
    :cond_5
    :goto_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0, v4}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 816
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    sget-object v1, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    invoke-static {v0, v1, v6}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackCanceled(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/CancelCause;Z)V

    return v6

    :cond_6
    const/4 v0, 0x1

    return v0
.end method

.method private saveParams()V
    .locals 2

    .line 717
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0}, Lme/panpf/sketch/SketchView;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    if-nez v0, :cond_0

    .line 719
    new-instance v0, Lme/panpf/sketch/request/DisplayCache;

    invoke-direct {v0}, Lme/panpf/sketch/request/DisplayCache;-><init>()V

    .line 720
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v1, v0}, Lme/panpf/sketch/SketchView;->setDisplayCache(Lme/panpf/sketch/request/DisplayCache;)V

    .line 723
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    iput-object v1, v0, Lme/panpf/sketch/request/DisplayCache;->uri:Ljava/lang/String;

    .line 724
    iget-object v0, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->copy(Lme/panpf/sketch/request/DisplayOptions;)V

    return-void
.end method

.method private submitRequest()Lme/panpf/sketch/request/DisplayRequest;
    .locals 12

    .line 849
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lme/panpf/sketch/request/CallbackHandler;->postCallbackStarted(Lme/panpf/sketch/request/Listener;Z)V

    const v0, 0x40002

    .line 850
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 851
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v1

    const-string v2, "callbackStarted"

    invoke-virtual {v1, v2}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 854
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getRequestFactory()Lme/panpf/sketch/request/RequestFactory;

    move-result-object v2

    .line 855
    new-instance v9, Lme/panpf/sketch/request/RequestAndViewBinder;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-direct {v9, v1}, Lme/panpf/sketch/request/RequestAndViewBinder;-><init>(Lme/panpf/sketch/SketchView;)V

    .line 856
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    iget-object v5, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v6, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    iget-object v7, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    iget-object v8, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    iget-object v10, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    iget-object v11, p0, Lme/panpf/sketch/request/DisplayHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    invoke-virtual/range {v2 .. v11}, Lme/panpf/sketch/request/RequestFactory;->newDisplayRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v1

    .line 858
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 859
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v2

    const-string v3, "createRequest"

    invoke-virtual {v2, v3}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 863
    :cond_1
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 865
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v3}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 866
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v5, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {v2, v3, v4, v5}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 867
    new-instance v3, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    invoke-direct {v3, v2, v1}, Lme/panpf/sketch/drawable/SketchLoadingDrawable;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/DisplayRequest;)V

    goto :goto_0

    .line 869
    :cond_2
    new-instance v3, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    const/4 v2, 0x0

    invoke-direct {v3, v2, v1}, Lme/panpf/sketch/drawable/SketchLoadingDrawable;-><init>(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/DisplayRequest;)V

    .line 871
    :goto_0
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 872
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v2

    const-string v4, "createLoadingImage"

    invoke-virtual {v2, v4}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 875
    :cond_3
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v2, v3}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 876
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 877
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v2

    const-string v3, "setLoadingImage"

    invoke-virtual {v2, v3}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_4
    const v2, 0x10002

    .line 880
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 881
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "DisplayHelper"

    const-string v4, "Run dispatch submitted. view(%s). %s"

    invoke-static {v3, v4, v2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 884
    :cond_5
    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayRequest;->submit()V

    .line 885
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 886
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    const-string v2, "submitRequest"

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_6
    return-object v1
.end method


# virtual methods
.method public bitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 264
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setBitmapConfig(Landroid/graphics/Bitmap$Config;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public cacheProcessedImageInDisk()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 301
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheProcessedImageInDisk(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public commit()Lme/panpf/sketch/request/DisplayRequest;
    .locals 5

    .line 495
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result v0

    const/4 v1, 0x0

    const v2, 0x40002

    if-nez v0, :cond_1

    .line 496
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    .line 497
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 496
    const-string v3, "DisplayHelper"

    const-string v4, "Please perform a commit in the UI thread. view(%s). %s"

    invoke-static {v3, v4, v0}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 498
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 499
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 501
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v1

    .line 505
    :cond_1
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->checkParam()Z

    move-result v0

    .line 506
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 507
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v3

    const-string v4, "checkParam"

    invoke-virtual {v3, v4}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_2
    if-nez v0, :cond_4

    .line 510
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 511
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 513
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v1

    .line 517
    :cond_4
    invoke-virtual {p0}, Lme/panpf/sketch/request/DisplayHelper;->preProcessOptions()V

    .line 518
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 519
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    const-string v3, "preProcess"

    invoke-virtual {v0, v3}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 522
    :cond_5
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->saveParams()V

    .line 523
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 524
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    const-string v3, "saveParams"

    invoke-virtual {v0, v3}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 527
    :cond_6
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->checkMemoryCache()Z

    move-result v0

    .line 528
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 529
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v3

    const-string v4, "checkMemoryCache"

    invoke-virtual {v3, v4}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_7
    if-nez v0, :cond_9

    .line 532
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 533
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 535
    :cond_8
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v1

    .line 539
    :cond_9
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->checkRequestLevel()Z

    move-result v0

    .line 540
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 541
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v3

    const-string v4, "checkRequestLevel"

    invoke-virtual {v3, v4}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_a
    if-nez v0, :cond_c

    .line 544
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 545
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 547
    :cond_b
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v1

    .line 551
    :cond_c
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->checkRepeatRequest()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v0

    .line 552
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 553
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v1

    const-string v3, "checkRepeatRequest"

    invoke-virtual {v1, v3}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    :cond_d
    if-eqz v0, :cond_f

    .line 556
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 557
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 559
    :cond_e
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v1

    invoke-virtual {v1, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v0

    .line 563
    :cond_f
    invoke-direct {p0}, Lme/panpf/sketch/request/DisplayHelper;->submitRequest()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v0

    .line 565
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 566
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lme/panpf/sketch/util/Stopwatch;->print(Ljava/lang/String;)V

    .line 568
    :cond_10
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getHelperFactory()Lme/panpf/sketch/request/HelperFactory;

    move-result-object v1

    invoke-virtual {v1, p0}, Lme/panpf/sketch/request/HelperFactory;->recycleDisplayHelper(Lme/panpf/sketch/request/DisplayHelper;)V

    return-object v0
.end method

.method public decodeGifImage()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 161
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setDecodeGifImage(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public disableBitmapPool()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 149
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setBitmapPoolDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public disableCacheInDisk()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 137
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public disableCacheInMemory()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 325
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setCacheInMemoryDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public disableCorrectImageOrientation()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 313
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setCorrectImageOrientationDisabled(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public displayer(Lme/panpf/sketch/display/ImageDisplayer;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 338
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setDisplayer(Lme/panpf/sketch/display/ImageDisplayer;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public errorImage(I)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 390
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setErrorImage(I)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public errorImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 377
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setErrorImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public inPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 277
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public init(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 71
    iput-object p1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 72
    iput-object p2, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    .line 73
    invoke-static {p1, p2}, Lme/panpf/sketch/uri/UriModel;->match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object p2

    iput-object p2, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    .line 74
    iput-object p3, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    const p2, 0x40002

    .line 76
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    const-string v1, "DisplayHelper. display use time"

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/Stopwatch;->start(Ljava/lang/String;)V

    .line 81
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    invoke-interface {v0, v1}, Lme/panpf/sketch/SketchView;->onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)V

    .line 82
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 83
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object v0

    const-string v1, "onReadyDisplay"

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 86
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v0, p3, p1}, Lme/panpf/sketch/request/ViewInfo;->reset(Lme/panpf/sketch/SketchView;Lme/panpf/sketch/Sketch;)V

    .line 87
    iget-object p1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {p3}, Lme/panpf/sketch/SketchView;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lme/panpf/sketch/request/DisplayOptions;->copy(Lme/panpf/sketch/request/DisplayOptions;)V

    .line 88
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 89
    invoke-static {}, Lme/panpf/sketch/util/Stopwatch;->with()Lme/panpf/sketch/util/Stopwatch;

    move-result-object p1

    const-string p2, "init"

    invoke-virtual {p1, p2}, Lme/panpf/sketch/util/Stopwatch;->record(Ljava/lang/String;)V

    .line 92
    :cond_2
    invoke-interface {p3}, Lme/panpf/sketch/SketchView;->getDisplayListener()Lme/panpf/sketch/request/DisplayListener;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    .line 93
    invoke-interface {p3}, Lme/panpf/sketch/SketchView;->getDownloadProgressListener()Lme/panpf/sketch/request/DownloadProgressListener;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/request/DisplayHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    return-object p0
.end method

.method public loadingImage(I)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 364
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setLoadingImage(I)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public loadingImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 351
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setLoadingImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public lowQualityImage()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 238
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setLowQualityImage(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public maxSize(II)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 188
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/request/DisplayOptions;->setMaxSize(II)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public maxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 174
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public options(Lme/panpf/sketch/request/DisplayOptions;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 484
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->copy(Lme/panpf/sketch/request/DisplayOptions;)V

    return-object p0
.end method

.method public pauseDownloadImage(I)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 416
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setPauseDownloadImage(I)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public pauseDownloadImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 403
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setPauseDownloadImage(Lme/panpf/sketch/state/StateImage;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method protected preProcessOptions()V
    .locals 8

    .line 611
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    .line 612
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object v1

    .line 613
    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v2}, Lme/panpf/sketch/request/ViewInfo;->getFixedSize()Lme/panpf/sketch/request/FixedSize;

    move-result-object v2

    .line 617
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 618
    instance-of v4, v3, Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;

    if-eqz v4, :cond_1

    if-eqz v2, :cond_0

    .line 620
    new-instance v3, Lme/panpf/sketch/request/ShapeSize;

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getWidth()I

    move-result v4

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getHeight()I

    move-result v5

    iget-object v6, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v6}, Lme/panpf/sketch/request/ViewInfo;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lme/panpf/sketch/request/ShapeSize;-><init>(IILandroid/widget/ImageView$ScaleType;)V

    .line 621
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v4, v3}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayOptions;

    goto :goto_0

    .line 623
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ImageView\'s width and height are not fixed, can not be applied with the ShapeSize.byViewFixedSize() function"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    .line 629
    invoke-virtual {v3}, Lme/panpf/sketch/request/ShapeSize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    if-eqz v4, :cond_2

    .line 630
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v4}, Lme/panpf/sketch/request/ViewInfo;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v4

    invoke-virtual {v3, v4}, Lme/panpf/sketch/request/ShapeSize;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_2
    if-eqz v3, :cond_4

    .line 634
    invoke-virtual {v3}, Lme/panpf/sketch/request/ShapeSize;->getWidth()I

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Lme/panpf/sketch/request/ShapeSize;->getHeight()I

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 635
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ShapeSize width and height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 640
    :cond_4
    :goto_1
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v3}, Lme/panpf/sketch/request/DisplayOptions;->getResize()Lme/panpf/sketch/request/Resize;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 641
    instance-of v4, v3, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    if-eqz v4, :cond_6

    if-eqz v2, :cond_5

    .line 643
    new-instance v4, Lme/panpf/sketch/request/Resize;

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getHeight()I

    move-result v6

    iget-object v7, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v7}, Lme/panpf/sketch/request/ViewInfo;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v7

    invoke-virtual {v3}, Lme/panpf/sketch/request/Resize;->getMode()Lme/panpf/sketch/request/Resize$Mode;

    move-result-object v3

    invoke-direct {v4, v5, v6, v7, v3}, Lme/panpf/sketch/request/Resize;-><init>(IILandroid/widget/ImageView$ScaleType;Lme/panpf/sketch/request/Resize$Mode;)V

    .line 644
    iget-object v3, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v3, v4}, Lme/panpf/sketch/request/DisplayOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/DisplayOptions;

    move-object v3, v4

    goto :goto_2

    .line 646
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ImageView\'s width and height are not fixed, can not be applied with the Resize.byViewFixedSize() function"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_2
    if-eqz v3, :cond_7

    .line 652
    invoke-virtual {v3}, Lme/panpf/sketch/request/Resize;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v4

    if-nez v4, :cond_7

    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    if-eqz v4, :cond_7

    .line 653
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v4}, Lme/panpf/sketch/request/ViewInfo;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v4

    invoke-virtual {v3, v4}, Lme/panpf/sketch/request/Resize;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_7
    if-eqz v3, :cond_9

    .line 657
    invoke-virtual {v3}, Lme/panpf/sketch/request/Resize;->getWidth()I

    move-result v4

    if-lez v4, :cond_8

    invoke-virtual {v3}, Lme/panpf/sketch/request/Resize;->getHeight()I

    move-result v4

    if-lez v4, :cond_8

    goto :goto_3

    .line 658
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Resize width and height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 663
    :cond_9
    :goto_3
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v4}, Lme/panpf/sketch/request/DisplayOptions;->getMaxSize()Lme/panpf/sketch/request/MaxSize;

    move-result-object v4

    if-nez v4, :cond_b

    .line 665
    iget-object v4, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v1, v4}, Lme/panpf/sketch/decode/ImageSizeCalculator;->calculateImageMaxSize(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/MaxSize;

    move-result-object v4

    if-nez v4, :cond_a

    .line 667
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v4}, Lme/panpf/sketch/decode/ImageSizeCalculator;->getDefaultImageMaxSize(Landroid/content/Context;)Lme/panpf/sketch/request/MaxSize;

    move-result-object v1

    move-object v4, v1

    .line 669
    :cond_a
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1, v4}, Lme/panpf/sketch/request/DisplayOptions;->setMaxSize(Lme/panpf/sketch/request/MaxSize;)Lme/panpf/sketch/request/DisplayOptions;

    :cond_b
    if-eqz v4, :cond_d

    .line 673
    invoke-virtual {v4}, Lme/panpf/sketch/request/MaxSize;->getWidth()I

    move-result v1

    if-gtz v1, :cond_d

    invoke-virtual {v4}, Lme/panpf/sketch/request/MaxSize;->getHeight()I

    move-result v1

    if-lez v1, :cond_c

    goto :goto_4

    .line 674
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "MaxSize width or height must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 679
    :cond_d
    :goto_4
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v1

    if-nez v1, :cond_e

    if-eqz v3, :cond_e

    .line 680
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getResizeProcessor()Lme/panpf/sketch/process/ImageProcessor;

    move-result-object v3

    invoke-virtual {v1, v3}, Lme/panpf/sketch/request/DisplayOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayOptions;

    .line 685
    :cond_e
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v1

    if-nez v1, :cond_f

    .line 686
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getDefaultDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lme/panpf/sketch/request/DisplayOptions;->setDisplayer(Lme/panpf/sketch/display/ImageDisplayer;)Lme/panpf/sketch/request/DisplayOptions;

    .line 690
    :cond_f
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getDisplayer()Lme/panpf/sketch/display/ImageDisplayer;

    move-result-object v1

    instance-of v1, v1, Lme/panpf/sketch/display/TransitionImageDisplayer;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    .line 691
    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getLoadingImage()Lme/panpf/sketch/state/StateImage;

    move-result-object v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v1

    if-nez v1, :cond_14

    if-eqz v2, :cond_10

    .line 693
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lme/panpf/sketch/request/FixedSize;->getHeight()I

    move-result v2

    invoke-virtual {v1, v3, v2}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(II)Lme/panpf/sketch/request/DisplayOptions;

    goto :goto_6

    .line 695
    :cond_10
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-interface {v0}, Lme/panpf/sketch/SketchView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_11

    .line 696
    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_5

    :cond_11
    move v2, v1

    :goto_5
    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->viewLayoutFormatted(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_12

    .line 697
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_12
    invoke-static {v1}, Lme/panpf/sketch/util/SketchUtils;->viewLayoutFormatted(I)Ljava/lang/String;

    move-result-object v0

    .line 698
    const-string v1, "If you use TransitionImageDisplayer and loadingImage, You must be setup ShapeSize or imageView width and height must be fixed. width=%s, height=%s"

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x10002

    .line 700
    invoke-static {v1}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 701
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "DisplayHelper"

    const-string v3, "%s. view(%s). %s"

    invoke-static {v2, v3, v1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 703
    :cond_13
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 707
    :cond_14
    :goto_6
    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getOptionsFilterManager()Lme/panpf/sketch/optionsfilter/OptionsFilterManager;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 710
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v2, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v2}, Lme/panpf/sketch/request/DisplayOptions;->makeKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lme/panpf/sketch/util/SketchUtils;->makeRequestKey(Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    return-void
.end method

.method public processor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 251
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setProcessor(Lme/panpf/sketch/process/ImageProcessor;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public requestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    if-eqz p1, :cond_0

    .line 124
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayOptions;

    :cond_0
    return-object p0
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketch:Lme/panpf/sketch/Sketch;

    .line 104
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uri:Ljava/lang/String;

    .line 105
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->uriModel:Lme/panpf/sketch/uri/UriModel;

    .line 106
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->key:Ljava/lang/String;

    .line 107
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v1}, Lme/panpf/sketch/request/DisplayOptions;->reset()V

    .line 108
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayListener:Lme/panpf/sketch/request/DisplayListener;

    .line 109
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->downloadProgressListener:Lme/panpf/sketch/request/DownloadProgressListener;

    .line 110
    iget-object v1, p0, Lme/panpf/sketch/request/DisplayHelper;->viewInfo:Lme/panpf/sketch/request/ViewInfo;

    invoke-virtual {v1, v0, v0}, Lme/panpf/sketch/request/ViewInfo;->reset(Lme/panpf/sketch/SketchView;Lme/panpf/sketch/Sketch;)V

    .line 111
    iput-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->sketchView:Lme/panpf/sketch/SketchView;

    return-void
.end method

.method public resize(II)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 213
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/request/DisplayOptions;->setResize(II)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public resize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 227
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/request/DisplayOptions;->setResize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public resize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 200
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setResize(Lme/panpf/sketch/request/Resize;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public shapeSize(II)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 456
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(II)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public shapeSize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 471
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(IILandroid/widget/ImageView$ScaleType;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public shapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 442
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setShapeSize(Lme/panpf/sketch/request/ShapeSize;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public shaper(Lme/panpf/sketch/shaper/ImageShaper;)Lme/panpf/sketch/request/DisplayHelper;
    .locals 1

    .line 429
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/request/DisplayOptions;->setShaper(Lme/panpf/sketch/shaper/ImageShaper;)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method

.method public thumbnailMode()Lme/panpf/sketch/request/DisplayHelper;
    .locals 2

    .line 289
    iget-object v0, p0, Lme/panpf/sketch/request/DisplayHelper;->displayOptions:Lme/panpf/sketch/request/DisplayOptions;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/request/DisplayOptions;->setThumbnailMode(Z)Lme/panpf/sketch/request/DisplayOptions;

    return-object p0
.end method
