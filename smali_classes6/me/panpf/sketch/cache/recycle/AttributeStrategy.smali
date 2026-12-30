.class public Lme/panpf/sketch/cache/recycle/AttributeStrategy;
.super Ljava/lang/Object;
.source "AttributeStrategy.java"

# interfaces
.implements Lme/panpf/sketch/cache/recycle/LruPoolStrategy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;,
        Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;
    }
.end annotation


# instance fields
.field private final groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/cache/recycle/GroupedLinkedMap<",
            "Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final keyPool:Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;

    invoke-direct {v0}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->keyPool:Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;

    .line 13
    new-instance v0, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    invoke-direct {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    return-void
.end method

.method static synthetic access$000(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    .locals 0

    .line 11
    invoke-static {p0, p1, p2}, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->getBitmapString(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getBitmapString(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "], "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getBitmapString(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 2

    .line 16
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->getBitmapString(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 1

    .line 31
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->keyPool:Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;->get(IILandroid/graphics/Bitmap$Config;)Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;

    move-result-object p1

    .line 33
    iget-object p2, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    invoke-virtual {p2, p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->get(Lme/panpf/sketch/cache/recycle/Poolable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 64
    const-string v0, "AttributeStrategy"

    return-object v0
.end method

.method public getSize(Landroid/graphics/Bitmap;)I
    .locals 0

    .line 53
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getByteCount(Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

.method public logBitmap(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
    .locals 0

    .line 48
    invoke-static {p1, p2, p3}, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->getBitmapString(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p1}, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->getBitmapString(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public put(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 24
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->keyPool:Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;->get(IILandroid/graphics/Bitmap$Config;)Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    invoke-virtual {v1, v0, p1}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->put(Lme/panpf/sketch/cache/recycle/Poolable;Ljava/lang/Object;)V

    return-void
.end method

.method public removeLast()Landroid/graphics/Bitmap;
    .locals 1

    .line 38
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    invoke-virtual {v0}, Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AttributeStrategy("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/AttributeStrategy;->groupedMap:Lme/panpf/sketch/cache/recycle/GroupedLinkedMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
