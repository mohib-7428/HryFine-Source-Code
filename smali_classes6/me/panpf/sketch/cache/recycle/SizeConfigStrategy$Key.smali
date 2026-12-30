.class final Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;
.super Ljava/lang/Object;
.source "SizeConfigStrategy.java"

# interfaces
.implements Lme/panpf/sketch/cache/recycle/Poolable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/recycle/SizeConfigStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Key"
.end annotation


# instance fields
.field private config:Landroid/graphics/Bitmap$Config;

.field private final pool:Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;

.field private size:I


# direct methods
.method public constructor <init>(Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;)V
    .locals 0

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-object p1, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->pool:Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;

    return-void
.end method

.method constructor <init>(Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;ILandroid/graphics/Bitmap$Config;)V
    .locals 0

    .line 196
    invoke-direct {p0, p1}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;-><init>(Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;)V

    .line 197
    invoke-virtual {p0, p2, p3}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->init(ILandroid/graphics/Bitmap$Config;)V

    return-void
.end method

.method static synthetic access$000(Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;)I
    .locals 0

    .line 184
    iget p0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 217
    instance-of v0, p1, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 218
    check-cast p1, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;

    .line 219
    iget v0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    iget v2, p1, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->config:Landroid/graphics/Bitmap$Config;

    iget-object p1, p1, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->config:Landroid/graphics/Bitmap$Config;

    if-nez v0, :cond_0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/graphics/Bitmap$Config;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 226
    iget v0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    mul-int/lit8 v0, v0, 0x1f

    .line 227
    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->config:Landroid/graphics/Bitmap$Config;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap$Config;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public init(ILandroid/graphics/Bitmap$Config;)V
    .locals 0

    .line 201
    iput p1, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    .line 202
    iput-object p2, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->config:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public offer()V
    .locals 1

    .line 207
    iget-object v0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->pool:Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;

    invoke-virtual {v0, p0}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$KeyPool;->offer(Lme/panpf/sketch/cache/recycle/Poolable;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 212
    iget v0, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->size:I

    iget-object v1, p0, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy$Key;->config:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1}, Lme/panpf/sketch/cache/recycle/SizeConfigStrategy;->access$100(ILandroid/graphics/Bitmap$Config;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
