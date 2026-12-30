.class public Lcom/lhzl/skin/SkinChangeHelper;
.super Ljava/lang/Object;
.source "SkinChangeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;
    }
.end annotation


# static fields
.field private static final ourInstance:Lcom/lhzl/skin/SkinChangeHelper;


# instance fields
.field private skinChangeListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/lhzl/skin/SkinChangeHelper;

    invoke-direct {v0}, Lcom/lhzl/skin/SkinChangeHelper;-><init>()V

    sput-object v0, Lcom/lhzl/skin/SkinChangeHelper;->ourInstance:Lcom/lhzl/skin/SkinChangeHelper;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    return-void
.end method

.method public static getInstance()Lcom/lhzl/skin/SkinChangeHelper;
    .locals 1

    .line 16
    sget-object v0, Lcom/lhzl/skin/SkinChangeHelper;->ourInstance:Lcom/lhzl/skin/SkinChangeHelper;

    return-object v0
.end method


# virtual methods
.method public notifySkinChange()V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;

    .line 33
    invoke-interface {v1}, Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;->onSkinChange()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public registerListener(Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;)V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 23
    iget-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public unRegisterListener(Lcom/lhzl/skin/SkinChangeHelper$SkinChangeListener;)V
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    iget-object v0, p0, Lcom/lhzl/skin/SkinChangeHelper;->skinChangeListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
