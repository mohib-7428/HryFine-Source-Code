.class Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;
.super Lme/panpf/sketch/cache/recycle/BaseKeyPool;
.source "SizeConfigStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/recycle/SizeConfigStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "KeyPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/panpf/sketch/cache/recycle/BaseKeyPool<",
        "Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 169
    invoke-direct {p0}, Lme/panpf/sketch/cache/recycle/BaseKeyPool;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic create()Lme/panpf/sketch/cache/recycle/Poolable;
    .locals 1

    .line 169
    invoke-virtual {p0}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;->create()Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;

    move-result-object v0

    return-object v0
.end method

.method protected create()Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;
    .locals 1

    .line 179
    new-instance v0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;

    invoke-direct {v0, p0}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;-><init>(Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;)V

    return-object v0
.end method

.method public get(ILandroid/graphics/Bitmap$Config;)Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;
    .locals 1

    .line 172
    invoke-virtual {p0}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;->get()Lme/panpf/sketch/cache/recycle/Poolable;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;

    .line 173
    invoke-virtual {v0, p1, p2}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->init(ILandroid/graphics/Bitmap$Config;)V

    return-object v0
.end method
