.class Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;
.super Lme/panpf/sketch/cache/recycle/BaseKeyPool;
.source "AttributeStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/recycle/AttributeStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "KeyPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/panpf/sketch/cache/recycle/BaseKeyPool<",
        "Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Lme/panpf/sketch/cache/recycle/BaseKeyPool;-><init>()V

    return-void
.end method


# virtual methods
.method protected create()Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;
    .locals 1

    .line 77
    new-instance v0, Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;

    invoke-direct {v0, p0}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;-><init>(Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;)V

    return-object v0
.end method

.method protected bridge synthetic create()Lme/panpf/sketch/cache/recycle/Poolable;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;->create()Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;

    move-result-object v0

    return-object v0
.end method

.method public get(IILandroid/graphics/Bitmap$Config;)Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;
    .locals 1

    .line 70
    invoke-virtual {p0}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$KeyPool;->get()Lme/panpf/sketch/cache/recycle/Poolable;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;

    .line 71
    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/cache/recycle/AttributeStrategy$Key;->init(IILandroid/graphics/Bitmap$Config;)V

    return-object v0
.end method
