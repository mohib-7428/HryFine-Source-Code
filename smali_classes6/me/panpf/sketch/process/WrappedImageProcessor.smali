.class public abstract Lme/panpf/sketch/process/WrappedImageProcessor;
.super Lme/panpf/sketch/process/ResizeImageProcessor;
.source "WrappedImageProcessor.java"


# instance fields
.field private wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;


# direct methods
.method protected constructor <init>(Lme/panpf/sketch/process/WrappedImageProcessor;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lme/panpf/sketch/process/ResizeImageProcessor;-><init>()V

    .line 36
    iput-object p1, p0, Lme/panpf/sketch/process/WrappedImageProcessor;->wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 4

    .line 78
    invoke-virtual {p0}, Lme/panpf/sketch/process/WrappedImageProcessor;->onGetKey()Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lme/panpf/sketch/process/WrappedImageProcessor;->wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lme/panpf/sketch/process/WrappedImageProcessor;->getKey()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 81
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 82
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 83
    const-string v2, "%s->%s"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0

    .line 87
    :cond_2
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    return-object v1

    :cond_3
    return-object v2
.end method

.method public getWrappedProcessor()Lme/panpf/sketch/process/WrappedImageProcessor;
    .locals 1

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/process/WrappedImageProcessor;->wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;

    return-object v0
.end method

.method protected isInterceptResize()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract onGetKey()Ljava/lang/String;
.end method

.method public abstract onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
.end method

.method public abstract onToString()Ljava/lang/String;
.end method

.method public final process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;
    .locals 2

    if-eqz p2, :cond_4

    .line 43
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 49
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/process/WrappedImageProcessor;->isInterceptResize()Z

    move-result v0

    if-nez v0, :cond_1

    .line 50
    invoke-super {p0, p1, p2, p3, p4}, Lme/panpf/sketch/process/ResizeImageProcessor;->process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p2

    .line 54
    :goto_0
    iget-object v1, p0, Lme/panpf/sketch/process/WrappedImageProcessor;->wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;

    if-eqz v1, :cond_3

    .line 55
    invoke-virtual {v1, p1, v0, p3, p4}, Lme/panpf/sketch/process/WrappedImageProcessor;->process(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eq v1, v0, :cond_3

    if-eq v0, p2, :cond_2

    .line 58
    invoke-virtual {p1}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p2

    invoke-virtual {p2}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object p2

    .line 59
    invoke-static {v0, p2}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    :cond_2
    move-object v0, v1

    .line 64
    :cond_3
    invoke-virtual {p0, p1, v0, p3, p4}, Lme/panpf/sketch/process/WrappedImageProcessor;->onProcess(Lme/panpf/sketch/Sketch;Landroid/graphics/Bitmap;Lme/panpf/sketch/request/Resize;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    return-object p2
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 99
    invoke-virtual {p0}, Lme/panpf/sketch/process/WrappedImageProcessor;->onToString()Ljava/lang/String;

    move-result-object v0

    .line 100
    iget-object v1, p0, Lme/panpf/sketch/process/WrappedImageProcessor;->wrappedProcessor:Lme/panpf/sketch/process/WrappedImageProcessor;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lme/panpf/sketch/process/WrappedImageProcessor;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 102
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    .line 105
    :cond_1
    const-string v2, "%s->%s"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
