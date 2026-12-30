.class public Lme/panpf/sketch/cache/MemorySizeCalculator;
.super Ljava/lang/Object;
.source "MemorySizeCalculator.java"


# static fields
.field static final BITMAP_POOL_TARGET_SCREENS:I = 0x3

.field static final BYTES_PER_ARGB_8888_PIXEL:I = 0x4

.field static final LOW_MEMORY_MAX_SIZE_MULTIPLIER:F = 0.33f

.field static final MAX_SIZE_MULTIPLIER:F = 0.4f

.field static final MEMORY_CACHE_TARGET_SCREENS:I = 0x3

.field private static final NAME:Ljava/lang/String; = "MemorySizeCalculator"


# instance fields
.field private final bitmapPoolSize:I

.field private final memoryCacheSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 11

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 30
    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 32
    invoke-static {v0}, Lme/panpf/sketch/cache/MemorySizeCalculator;->getMaxSize(Landroid/app/ActivityManager;)I

    move-result v2

    .line 34
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int/2addr v3, v1

    mul-int/lit8 v3, v3, 0xc

    add-int v1, v3, v3

    const/4 v4, 0x0

    if-gt v1, v2, :cond_1

    .line 40
    iput v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->memoryCacheSize:I

    .line 41
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    iput v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->bitmapPoolSize:I

    goto :goto_2

    :cond_1
    int-to-float v3, v2

    const/high16 v5, 0x40c00000    # 6.0f

    div-float/2addr v3, v5

    .line 43
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x3

    .line 44
    iput v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->memoryCacheSize:I

    .line 45
    invoke-static {}, Lme/panpf/sketch/cache/BitmapPoolUtils;->sdkSupportInBitmap()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    iput v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->bitmapPoolSize:I

    :goto_2
    const v3, 0x20002

    .line 48
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 49
    iget v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->memoryCacheSize:I

    .line 50
    invoke-static {p1, v3}, Lme/panpf/sketch/cache/MemorySizeCalculator;->toMb(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    iget v3, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->bitmapPoolSize:I

    invoke-static {p1, v3}, Lme/panpf/sketch/cache/MemorySizeCalculator;->toMb(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    if-le v1, v2, :cond_3

    const/4 v4, 0x1

    :cond_3
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {p1, v2}, Lme/panpf/sketch/cache/MemorySizeCalculator;->toMb(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 51
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v0}, Lme/panpf/sketch/cache/MemorySizeCalculator;->isLowMemoryDevice(Landroid/app/ActivityManager;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    .line 49
    const-string v0, "MemorySizeCalculator"

    const-string v1, "Calculated memory cache size: %s pool size: %s memory class limited? %s max size: %s memoryClass: %d isLowMemoryDevice: %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_4
    return-void
.end method

.method private static getMaxSize(Landroid/app/ActivityManager;)I
    .locals 2

    .line 56
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result v0

    const/high16 v1, 0x100000

    mul-int/2addr v0, v1

    .line 57
    invoke-static {p0}, Lme/panpf/sketch/cache/MemorySizeCalculator;->isLowMemoryDevice(Landroid/app/ActivityManager;)Z

    move-result p0

    int-to-float v0, v0

    if-eqz p0, :cond_0

    const p0, 0x3ea8f5c3    # 0.33f

    goto :goto_0

    :cond_0
    const p0, 0x3ecccccd    # 0.4f

    :goto_0
    mul-float/2addr v0, p0

    .line 58
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static isLowMemoryDevice(Landroid/app/ActivityManager;)Z
    .locals 0

    .line 70
    invoke-virtual {p0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result p0

    return p0
.end method

.method private static toMb(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    int-to-long v0, p1

    .line 63
    invoke-static {p0, v0, v1}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBitmapPoolSize()I
    .locals 1

    .line 84
    iget v0, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->bitmapPoolSize:I

    return v0
.end method

.method public getMemoryCacheSize()I
    .locals 1

    .line 77
    iget v0, p0, Lme/panpf/sketch/cache/MemorySizeCalculator;->memoryCacheSize:I

    return v0
.end method
