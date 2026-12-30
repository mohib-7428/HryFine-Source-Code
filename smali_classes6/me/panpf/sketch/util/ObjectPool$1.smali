.class Lme/panpf/sketch/util/ObjectPool$1;
.super Ljava/lang/Object;
.source "ObjectPool.java"

# interfaces
.implements Lme/panpf/sketch/util/ObjectPool$ObjectFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/panpf/sketch/util/ObjectPool;-><init>(Ljava/lang/Class;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$classType:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lme/panpf/sketch/util/ObjectPool$1;->val$classType:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newObject()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 46
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/ObjectPool$1;->val$classType:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 51
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    return-object v0

    :catch_1
    move-exception v1

    .line 48
    invoke-virtual {v1}, Ljava/lang/InstantiationException;->printStackTrace()V

    return-object v0
.end method
