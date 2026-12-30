.class public Lcom/lhzl/sportmodule/observer/SportEndHelper;
.super Ljava/lang/Object;
.source "SportEndHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;
    }
.end annotation


# static fields
.field private static ourInstance:Lcom/lhzl/sportmodule/observer/SportEndHelper;


# instance fields
.field private sportEndSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/lhzl/sportmodule/observer/SportEndHelper;

    invoke-direct {v0}, Lcom/lhzl/sportmodule/observer/SportEndHelper;-><init>()V

    sput-object v0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->ourInstance:Lcom/lhzl/sportmodule/observer/SportEndHelper;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    return-void
.end method

.method public static getInstance()Lcom/lhzl/sportmodule/observer/SportEndHelper;
    .locals 1

    .line 16
    sget-object v0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->ourInstance:Lcom/lhzl/sportmodule/observer/SportEndHelper;

    return-object v0
.end method


# virtual methods
.method public notifySportEnd()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;

    .line 35
    invoke-interface {v1}, Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;->onSportEnd()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public registerListener(Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;)V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 23
    iget-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public unRegisterListener(Lcom/lhzl/sportmodule/observer/SportEndHelper$SportEndListener;)V
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lcom/lhzl/sportmodule/observer/SportEndHelper;->sportEndSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
