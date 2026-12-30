.class Lme/panpf/sketch/zoom/block/BlockManager$1;
.super Ljava/lang/Object;
.source "BlockManager.java"

# interfaces
.implements Lme/panpf/sketch/util/ObjectPool$ObjectFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/BlockManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
        "Lme/panpf/sketch/zoom/block/Block;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/zoom/block/BlockManager;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/block/BlockManager;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager$1;->this$0:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newObject()Ljava/lang/Object;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/block/BlockManager$1;->newObject()Lme/panpf/sketch/zoom/block/Block;

    move-result-object v0

    return-object v0
.end method

.method public newObject()Lme/panpf/sketch/zoom/block/Block;
    .locals 1

    .line 62
    new-instance v0, Lme/panpf/sketch/zoom/block/Block;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/block/Block;-><init>()V

    return-object v0
.end method
