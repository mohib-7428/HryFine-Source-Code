.class public Lme/panpf/sketch/cache/BitmapPoolUtils;
.super Ljava/lang/Object;
.source "BitmapPoolUtils.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "BitmapPoolUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static freeBitmapToPool(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    .line 112
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 116
    :cond_0
    invoke-interface {p1, p0}, Lme/panpf/sketch/cache/BitmapPool;->put(Landroid/graphics/Bitmap;)Z

    move-result p1

    .line 117
    const-string v1, "BitmapPoolUtils"

    const v2, 0x20002

    const/4 v3, 0x1

    if-eqz p1, :cond_2

    .line 118
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 119
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    .line 120
    array-length v4, v2

    if-le v4, v3, :cond_1

    aget-object v0, v2, v3

    goto :goto_0

    :cond_1
    aget-object v0, v2, v0

    .line 122
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 123
    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 121
    const-string v0, "Put to bitmap pool. info:%dx%d,%s,%s - %s.%s:%d"

    invoke-static {v1, v0, p0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    .line 126
    :cond_2
    invoke-static {v2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 127
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    .line 128
    array-length v4, v2

    if-le v4, v3, :cond_3

    aget-object v0, v2, v3

    goto :goto_1

    :cond_3
    aget-object v0, v2, v0

    .line 130
    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 131
    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 129
    const-string v2, "Recycle bitmap. info:%dx%d,%s,%s - %s.%s:%d"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 133
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    :goto_2
    return p1

    :cond_6
    :goto_3
    return v0
.end method

.method public static freeBitmapToPoolForRegionDecoder(Landroid/graphics/Bitmap;Lme/panpf/sketch/cache/BitmapPool;)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 183
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 187
    :cond_0
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {p1, p0}, Lme/panpf/sketch/cache/BitmapPool;->put(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v0

    .line 188
    :goto_0
    const-string v1, "BitmapPoolUtils"

    const v3, 0x20002

    if-nez p1, :cond_4

    .line 189
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 190
    new-instance v3, Ljava/lang/Exception;

    invoke-direct {v3}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    .line 191
    array-length v4, v3

    if-le v4, v2, :cond_2

    aget-object v0, v3, v2

    goto :goto_1

    :cond_2
    aget-object v0, v3, v0

    .line 193
    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 194
    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 192
    const-string v2, "Recycle bitmap. info:%dx%d,%s,%s - %s.%s:%d"

    invoke-static {v1, v2, v0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 196
    :cond_3
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_3

    .line 198
    :cond_4
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 199
    new-instance v3, Ljava/lang/Exception;

    invoke-direct {v3}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    .line 200
    array-length v4, v3

    if-le v4, v2, :cond_5

    aget-object v0, v3, v2

    goto :goto_2

    :cond_5
    aget-object v0, v3, v0

    .line 202
    :goto_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {p0}, Lme/panpf/sketch/util/SketchUtils;->toHexString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 203
    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 201
    const-string v0, "Put to bitmap pool. info:%dx%d,%s,%s - %s.%s:%d"

    invoke-static {v1, v0, p0}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_6
    :goto_3
    return p1

    :cond_7
    :goto_4
    return v0
.end method

.method public static sdkSupportInBitmap()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static sdkSupportInBitmapForRegionDecoder()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static setInBitmapFromPool(Landroid/graphics/BitmapFactory$Options;IILjava/lang/String;Lme/panpf/sketch/cache/BitmapPool;)Z
    .locals 11

    .line 59
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 63
    :cond_0
    const-string v0, "BitmapPoolUtils"

    if-eqz p1, :cond_6

    if-nez p2, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 69
    const-string p0, "outMimeType is empty"

    invoke-static {v0, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 74
    :cond_2
    iget v2, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v3, 0x1

    if-gtz v2, :cond_3

    .line 75
    iput v3, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 78
    :cond_3
    iget v2, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 79
    invoke-static {p3}, Lme/panpf/sketch/decode/ImageType;->valueOfMimeType(Ljava/lang/String;)Lme/panpf/sketch/decode/ImageType;

    int-to-float p3, v2

    .line 83
    invoke-static {p1, p3}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result v4

    .line 84
    invoke-static {p2, p3}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p3

    .line 85
    iget-object v5, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-interface {p4, v4, p3, v5}, Lme/panpf/sketch/cache/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_4

    const p4, 0x20002

    .line 91
    invoke-static {p4}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p4

    if-eqz p4, :cond_4

    .line 92
    iget-object p4, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p4}, Lme/panpf/sketch/util/SketchUtils;->computeByteCount(IILandroid/graphics/Bitmap$Config;)I

    move-result p4

    .line 94
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 95
    invoke-virtual {p3}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {p3}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    .line 93
    const-string p2, "setInBitmapFromPool. options=%dx%d,%s,%d,%d. inBitmap=%s,%d"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 98
    :cond_4
    iput-object p3, p0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    .line 99
    iput-boolean v3, p0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    if-eqz p3, :cond_5

    move v1, v3

    :cond_5
    return v1

    .line 64
    :cond_6
    :goto_0
    const-string p0, "outWidth or ourHeight is 0"

    invoke-static {v0, p0}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static setInBitmapFromPoolForRegionDecoder(Landroid/graphics/BitmapFactory$Options;Landroid/graphics/Rect;Lme/panpf/sketch/cache/BitmapPool;)Z
    .locals 10

    .line 147
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmapForRegionDecoder()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 151
    :cond_0
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v2, 0x1

    if-lt v0, v2, :cond_1

    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_0

    :cond_1
    move v0, v2

    .line 152
    :goto_0
    iget-object v5, p0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 154
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v4, v0

    invoke-static {v3, v4}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result v3

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-static {p1, v4}, Lme/panpf/sketch/util/SketchUtils;->ceil(IF)I

    move-result p1

    .line 156
    invoke-interface {p2, v3, p1, v5}, Lme/panpf/sketch/cache/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2

    const v4, 0x20002

    .line 159
    invoke-static {v4}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 160
    invoke-static {v3, p1, v5}, Lme/panpf/sketch/util/SketchUtils;->computeByteCount(IILandroid/graphics/Bitmap$Config;)I

    move-result v4

    .line 162
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 163
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p2}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object v4, p1

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object p1

    .line 161
    const-string v0, "BitmapPoolUtils"

    const-string v3, "setInBitmapFromPoolForRegionDecoder. options=%dx%d,%s,%d,%d. inBitmap=%s,%d"

    invoke-static {v0, v3, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 167
    :cond_2
    invoke-static {v3, p1, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 170
    :cond_3
    :goto_1
    iput-object p2, p0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_4

    move v1, v2

    :cond_4
    return v1
.end method
