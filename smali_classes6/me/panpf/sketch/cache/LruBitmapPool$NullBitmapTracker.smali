.class Lme/panpf/sketch/cache/LruBitmapPool$NullBitmapTracker;
.super Ljava/lang/Object;
.source "LruBitmapPool.java"

# interfaces
.implements Lme/panpf/sketch/cache/LruBitmapPool$BitmapTracker;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/LruBitmapPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NullBitmapTracker"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/cache/LruBitmapPool$1;)V
    .locals 0

    .line 357
    invoke-direct {p0}, Lme/panpf/sketch/cache/LruBitmapPool$NullBitmapTracker;-><init>()V

    return-void
.end method


# virtual methods
.method public add(Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public remove(Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method
