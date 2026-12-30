.class Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;
.super Lme/panpf/sketch/util/LruCache;
.source "LruMemoryCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/LruMemoryCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RefBitmapLruCache"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/panpf/sketch/util/LruCache<",
        "Ljava/lang/String;",
        "Lme/panpf/sketch/drawable/SketchRefBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 204
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 201
    check-cast p2, Ljava/lang/String;

    check-cast p3, Lme/panpf/sketch/drawable/SketchRefBitmap;

    check-cast p4, Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {p0, p1, p2, p3, p4}, Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;->entryRemoved(ZLjava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/drawable/SketchRefBitmap;)V

    return-void
.end method

.method protected entryRemoved(ZLjava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;Lme/panpf/sketch/drawable/SketchRefBitmap;)V
    .locals 0

    .line 221
    const-string p1, "LruMemoryCache:entryRemoved"

    const/4 p2, 0x0

    invoke-virtual {p3, p1, p2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsCached(Ljava/lang/String;Z)V

    return-void
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 201
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;->put(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)Lme/panpf/sketch/drawable/SketchRefBitmap;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)Lme/panpf/sketch/drawable/SketchRefBitmap;
    .locals 2

    .line 209
    const-string v0, "LruMemoryCache:put"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lme/panpf/sketch/drawable/SketchRefBitmap;->setIsCached(Ljava/lang/String;Z)V

    .line 210
    invoke-super {p0, p1, p2}, Lme/panpf/sketch/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lme/panpf/sketch/drawable/SketchRefBitmap;

    return-object p1
.end method

.method public bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 201
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lme/panpf/sketch/drawable/SketchRefBitmap;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/cache/LruMemoryCache$RefBitmapLruCache;->sizeOf(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)I

    move-result p1

    return p1
.end method

.method public sizeOf(Ljava/lang/String;Lme/panpf/sketch/drawable/SketchRefBitmap;)I
    .locals 0

    .line 215
    invoke-virtual {p2}, Lme/panpf/sketch/drawable/SketchRefBitmap;->getByteCount()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    :cond_0
    return p1
.end method
