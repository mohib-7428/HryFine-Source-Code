.class public Lme/panpf/sketch/util/KeyCounter;
.super Ljava/lang/Object;
.source "KeyCounter.java"


# instance fields
.field private number:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/util/KeyCounter;->number:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public getKey()I
    .locals 1

    .line 43
    iget-object v0, p0, Lme/panpf/sketch/util/KeyCounter;->number:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public refresh()V
    .locals 2

    .line 35
    iget-object v0, p0, Lme/panpf/sketch/util/KeyCounter;->number:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 36
    iget-object v0, p0, Lme/panpf/sketch/util/KeyCounter;->number:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/util/KeyCounter;->number:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    :goto_0
    return-void
.end method
