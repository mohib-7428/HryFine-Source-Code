.class Lcom/ailiwean/core/RespectScaleQueue;
.super Ljava/lang/Object;
.source "RespectScaleQueue.java"

# interfaces
.implements Ljava/util/concurrent/BlockingQueue;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/ailiwean/core/TypeRunnable;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/BlockingQueue<",
        "TT;>;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "TT;>;"
        }
    .end annotation
.end field

.field otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "TT;>;"
        }
    .end annotation
.end field

.field scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "TT;>;"
        }
    .end annotation
.end field

.field takeIndex:I


# direct methods
.method private constructor <init>(III)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 89
    iput v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    .line 26
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    iput-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 27
    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, p2, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    iput-object p1, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 28
    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, p3, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    iput-object p1, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-void
.end method

.method public static create(III)Lcom/ailiwean/core/RespectScaleQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Lcom/ailiwean/core/RespectScaleQueue<",
            "Lcom/ailiwean/core/TypeRunnable;",
            ">;"
        }
    .end annotation

    .line 32
    new-instance v0, Lcom/ailiwean/core/RespectScaleQueue;

    invoke-direct {v0, p0, p1, p2}, Lcom/ailiwean/core/RespectScaleQueue;-><init>(III)V

    return-object v0
.end method


# virtual methods
.method public add(Lcom/ailiwean/core/TypeRunnable;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 19
    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/RespectScaleQueue;->add(Lcom/ailiwean/core/TypeRunnable;)Z

    move-result p1

    return p1
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public clear()V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 149
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 150
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public drainTo(Ljava/util/Collection;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "-TT;>;)I"
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method

.method public drainTo(Ljava/util/Collection;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "-TT;>;I)I"
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method

.method public element()Lcom/ailiwean/core/TypeRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic element()Ljava/lang/Object;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/ailiwean/core/RespectScaleQueue;->element()Lcom/ailiwean/core/TypeRunnable;

    move-result-object v0

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public offer(Lcom/ailiwean/core/TypeRunnable;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 42
    invoke-virtual {p1}, Lcom/ailiwean/core/TypeRunnable;->getType()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 43
    :cond_0
    invoke-virtual {p1}, Lcom/ailiwean/core/TypeRunnable;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 44
    :cond_1
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public offer(Lcom/ailiwean/core/TypeRunnable;JLjava/util/concurrent/TimeUnit;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;J",
            "Ljava/util/concurrent/TimeUnit;",
            ")Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic offer(Ljava/lang/Object;)Z
    .locals 0

    .line 19
    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/RespectScaleQueue;->offer(Lcom/ailiwean/core/TypeRunnable;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic offer(Ljava/lang/Object;JLjava/util/concurrent/TimeUnit;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 19
    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ailiwean/core/RespectScaleQueue;->offer(Lcom/ailiwean/core/TypeRunnable;JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    return p1
.end method

.method public peek()Lcom/ailiwean/core/TypeRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic peek()Ljava/lang/Object;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/ailiwean/core/RespectScaleQueue;->peek()Lcom/ailiwean/core/TypeRunnable;

    move-result-object v0

    return-object v0
.end method

.method public poll()Lcom/ailiwean/core/TypeRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public poll(I)Lcom/ailiwean/core/TypeRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 60
    iget-object p1, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 62
    iget-object p1, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 64
    iget-object p1, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public poll(JLjava/util/concurrent/TimeUnit;)Lcom/ailiwean/core/TypeRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TT;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic poll()Ljava/lang/Object;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/ailiwean/core/RespectScaleQueue;->poll()Lcom/ailiwean/core/TypeRunnable;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0, p1, p2, p3}, Lcom/ailiwean/core/RespectScaleQueue;->poll(JLjava/util/concurrent/TimeUnit;)Lcom/ailiwean/core/TypeRunnable;

    move-result-object p1

    return-object p1
.end method

.method public put(Lcom/ailiwean/core/TypeRunnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic put(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 19
    check-cast p1, Lcom/ailiwean/core/TypeRunnable;

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/RespectScaleQueue;->put(Lcom/ailiwean/core/TypeRunnable;)V

    return-void
.end method

.method public remainingCapacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public remove()Lcom/ailiwean/core/TypeRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic remove()Ljava/lang/Object;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/ailiwean/core/RespectScaleQueue;->remove()Lcom/ailiwean/core/TypeRunnable;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public size()I
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->size()I

    move-result v0

    iget-object v1, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public take()Lcom/ailiwean/core/TypeRunnable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 98
    iget v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    rem-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    if-nez v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    goto :goto_0

    .line 101
    :cond_0
    iget v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    goto :goto_0

    .line 102
    :cond_1
    iget v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->takeIndex:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_5

    .line 104
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->scaleQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    goto :goto_1

    .line 105
    :cond_3
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->otherQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    goto :goto_1

    .line 106
    :cond_4
    iget-object v0, p0, Lcom/ailiwean/core/RespectScaleQueue;->normalQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/TypeRunnable;

    :cond_5
    :goto_1
    return-object v0
.end method

.method public bridge synthetic take()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Lcom/ailiwean/core/RespectScaleQueue;->take()Lcom/ailiwean/core/TypeRunnable;

    move-result-object v0

    return-object v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 177
    new-array v0, v0, [Ljava/lang/Object;

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    return-object p1
.end method
