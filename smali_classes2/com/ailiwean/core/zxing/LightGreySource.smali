.class public Lcom/ailiwean/core/zxing/LightGreySource;
.super Lcom/ailiwean/core/zxing/core/LuminanceSource;
.source "LightGreySource.java"


# static fields
.field static startTime:J

.field public static stepX:I

.field public static stepY:I


# instance fields
.field private final delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ailiwean/core/zxing/LightGreySource;->startTime:J

    const/4 v0, 0x2

    .line 34
    sput v0, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    .line 35
    sput v0, Lcom/ailiwean/core/zxing/LightGreySource;->stepY:I

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V
    .locals 2

    .line 28
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;-><init>(II)V

    .line 29
    iput-object p1, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-void
.end method


# virtual methods
.method public crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 205
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->crop(IIII)Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public getMatrix()[B
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getMatrix()[B

    move-result-object v0

    return-object v0
.end method

.method public getRow(I[B)[B
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getRow(I[B)[B

    move-result-object p1

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 180
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/LightGreySource;->getWidth()I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 182
    aget-byte v1, p1, v0

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public invert()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-object v0
.end method

.method public isCropSupported()Z
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isCropSupported()Z

    move-result v0

    return v0
.end method

.method public isRotateSupported()Z
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->isRotateSupported()Z

    move-result v0

    return v0
.end method

.method public rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 223
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 2

    .line 228
    new-instance v0, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;

    iget-object v1, p0, Lcom/ailiwean/core/zxing/LightGreySource;->delegate:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->rotateCounterClockwise45()Lcom/ailiwean/core/zxing/core/LuminanceSource;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ailiwean/core/zxing/core/InvertedLuminanceSource;-><init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V

    return-object v0
.end method

.method public declared-synchronized toPut([BII)V
    .locals 12

    monitor-enter p0

    .line 39
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ailiwean/core/zxing/LightGreySource;->startTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 40
    monitor-exit p0

    return-void

    .line 43
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ailiwean/core/zxing/LightGreySource;->startTime:J

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "YUV_\u5904\u7406\u524d.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 47
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "YUV_\u5904\u7406\u540e.jpg"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 49
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 50
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 54
    :try_start_3
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 59
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 62
    :try_start_4
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v2

    .line 64
    :try_start_5
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 68
    :cond_2
    :goto_1
    array-length v2, p1

    div-int/lit8 v2, v2, 0x2

    mul-int/lit8 v2, v2, 0x3

    new-array v9, v2, [B

    const/4 v10, 0x0

    move v3, v10

    :goto_2
    mul-int v4, p2, p3

    if-ge v3, v4, :cond_3

    .line 71
    aget-byte v4, p1, v3

    aput-byte v4, v9, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    move v3, v10

    .line 73
    :goto_3
    div-int/lit8 v5, v4, 0x2

    if-ge v3, v5, :cond_5

    .line 74
    array-length v5, p1

    add-int/2addr v5, v3

    if-ge v5, v2, :cond_4

    .line 75
    array-length v5, p1

    add-int/2addr v5, v3

    const/16 v6, -0x7f

    aput-byte v6, v9, v5

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 78
    :cond_5
    invoke-static {v9, v10, v9, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    new-instance p1, Landroid/graphics/YuvImage;

    const/16 v5, 0x11

    const/4 v8, 0x0

    move-object v3, p1

    move-object v4, v9

    move v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Landroid/graphics/YuvImage;-><init>([BIII[I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const/16 v2, 0x64

    .line 83
    :try_start_6
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v10, v10, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, v3, v2, v4}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_4

    :catch_2
    move-exception p1

    .line 85
    :try_start_7
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_4
    move p1, v10

    .line 97
    :goto_5
    sget v0, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    add-int/2addr v0, p1

    if-ge v0, p3, :cond_e

    move v0, v10

    .line 98
    :goto_6
    sget v3, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    add-int/2addr v3, v0

    if-ge v3, p2, :cond_d

    const v3, 0x7fffffff

    move v4, p1

    move v5, v10

    .line 102
    :goto_7
    sget v6, Lcom/ailiwean/core/zxing/LightGreySource;->stepY:I

    add-int/2addr v6, p1

    if-ge v4, v6, :cond_9

    move v6, v0

    .line 103
    :goto_8
    sget v7, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    add-int/2addr v7, v0

    if-ge v6, v7, :cond_8

    mul-int v7, v4, p2

    add-int/2addr v7, v6

    .line 104
    aget-byte v7, v9, v7

    and-int/lit16 v8, v7, 0xff

    const/16 v11, 0x82

    if-ge v8, v11, :cond_6

    add-int/lit8 v5, v5, 0x1

    :cond_6
    and-int/lit16 v8, v7, 0xff

    if-le v3, v8, :cond_7

    and-int/lit16 v3, v7, 0xff

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_9
    if-nez v5, :cond_a

    goto :goto_b

    :cond_a
    move v4, p1

    .line 115
    :goto_9
    sget v5, Lcom/ailiwean/core/zxing/LightGreySource;->stepY:I

    add-int/2addr v5, p1

    if-ge v4, v5, :cond_c

    move v5, v0

    .line 116
    :goto_a
    sget v6, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    add-int/2addr v6, v0

    if-ge v5, v6, :cond_b

    mul-int v6, v4, p2

    add-int/2addr v6, v5

    .line 117
    div-int/lit8 v7, v3, 0x3

    mul-int/lit8 v7, v7, 0x2

    int-to-byte v7, v7

    aput-byte v7, v9, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 98
    :cond_c
    :goto_b
    sget v3, Lcom/ailiwean/core/zxing/LightGreySource;->stepX:I

    add-int/2addr v0, v3

    goto :goto_6

    .line 97
    :cond_d
    sget v0, Lcom/ailiwean/core/zxing/LightGreySource;->stepY:I

    add-int/2addr p1, v0

    goto :goto_5

    .line 167
    :cond_e
    new-instance p1, Landroid/graphics/YuvImage;

    const/16 v5, 0x11

    const/4 v8, 0x0

    move-object v3, p1

    move-object v4, v9

    move v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Landroid/graphics/YuvImage;-><init>([BIII[I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 169
    :try_start_8
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v10, v10, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, v0, v2, p2}, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_c

    :catch_3
    move-exception p1

    .line 172
    :try_start_9
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 175
    :goto_c
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    throw p1
.end method
