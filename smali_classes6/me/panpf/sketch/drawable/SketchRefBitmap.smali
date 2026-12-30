.class public Lme/panpf/sketch/drawable/SketchRefBitmap;
.super Lme/panpf/sketch/drawable/SketchBitmap;
.source "SketchRefBitmap.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "SketchRefBitmap"


# instance fields
.field private bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

.field private displayRefCount:I

.field private memoryCacheRefCount:I

.field private waitingUseRefCount:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;Lme/panpf/sketch/cache/BitmapPool;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lme/panpf/sketch/drawable/SketchBitmap;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Lme/panpf/sketch/decode/ImageAttrs;)V

    .line 41
    iput-object p5, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    return-void
.end method

.method private referenceChanged(Ljava/lang/String;)V
    .locals 5

    .line 116
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v0

    const-string v1, "SketchRefBitmap"

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getKey()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Recycled. %s. %s"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 121
    :cond_0
    iget v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    const v2, 0x20002

    if-nez v0, :cond_2

    iget v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    if-nez v0, :cond_2

    iget v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    if-nez v0, :cond_2

    .line 122
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 123
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Free. %s. %s"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 126
    :cond_1
    iget-object p1, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmapPool:Lme/panpf/sketch/cache/BitmapPool;

    invoke-static {p1, v0}, Lme/panpf/sketch/cache/BitmapPoolUtils;->freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z

    const/4 p1, 0x0

    .line 127
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 129
    :cond_2
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 130
    iget v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    .line 131
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getInfo()Ljava/lang/String;

    move-result-object v4

    filled-new-array {p1, v0, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object p1

    .line 130
    const-string v0, "Can\'t free. %s. references(%d,%d,%d). %s"

    invoke-static {v1, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public getInfo()Ljava/lang/String;
    .locals 10

    .line 46
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    const-string v0, "SketchRefBitmap"

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getKey()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(Recycled,%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 49
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getAttrs()Lme/panpf/sketch/decode/ImageAttrs;

    move-result-object v0

    .line 50
    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getHeight()I

    move-result v3

    .line 51
    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getMimeType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lme/panpf/sketch/decode/ImageAttrs;->getExifOrientation()I

    move-result v5

    iget-object v6, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getByteCount()I

    move-result v0

    int-to-long v7, v0

    invoke-virtual {p0}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getKey()Ljava/lang/String;

    move-result-object v9

    .line 50
    const-string v1, "SketchRefBitmap"

    invoke-static/range {v1 .. v9}, Lme/panpf/sketch/util/SketchUtils;->makeImageInfo(Ljava/lang/String;IILjava/lang/String;ILandroid/graphics/Bitmap;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized isRecycled()Z
    .locals 1

    monitor-enter p0

    .line 59
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized setIsCached(Ljava/lang/String;Z)V
    .locals 0

    monitor-enter p0

    if-eqz p2, :cond_0

    .line 86
    :try_start_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    .line 87
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V

    goto :goto_0

    .line 88
    :cond_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 89
    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->memoryCacheRefCount:I

    .line 90
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setIsDisplayed(Ljava/lang/String;Z)V
    .locals 0

    monitor-enter p0

    if-eqz p2, :cond_0

    .line 70
    :try_start_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    .line 71
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V

    goto :goto_0

    .line 72
    :cond_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 73
    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->displayRefCount:I

    .line 74
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setIsWaitingUse(Ljava/lang/String;Z)V
    .locals 0

    monitor-enter p0

    if-eqz p2, :cond_0

    .line 102
    :try_start_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    .line 103
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V

    goto :goto_0

    .line 104
    :cond_0
    iget p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 105
    iput p2, p0, Lme/panpf/sketch/drawable/SketchRefBitmap;->waitingUseRefCount:I

    .line 106
    invoke-direct {p0, p1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->referenceChanged(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
