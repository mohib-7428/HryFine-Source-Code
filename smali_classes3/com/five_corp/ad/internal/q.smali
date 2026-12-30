.class public final Lcom/five_corp/ad/internal/q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lcom/five_corp/ad/internal/r;

.field public final c:Lcom/five_corp/ad/internal/t;

.field public final d:Lcom/five_corp/ad/internal/soundstate/c;

.field public final e:Lcom/five_corp/ad/internal/time/a;

.field public final f:Lcom/five_corp/ad/internal/context/h;

.field public final g:Ljava/util/HashSet;

.field public final h:Lcom/five_corp/ad/internal/hub/global/b;

.field public i:I

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Z


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/r;Lcom/five_corp/ad/internal/t;Lcom/five_corp/ad/internal/soundstate/c;Lcom/five_corp/ad/internal/time/a;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/hub/global/b;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/five_corp/ad/internal/q;->g:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->j:Z

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->k:Z

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->l:Z

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->m:Z

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    iput-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    iput-object p2, p0, Lcom/five_corp/ad/internal/q;->c:Lcom/five_corp/ad/internal/t;

    iput-object p3, p0, Lcom/five_corp/ad/internal/q;->d:Lcom/five_corp/ad/internal/soundstate/c;

    iput-object p4, p0, Lcom/five_corp/ad/internal/q;->e:Lcom/five_corp/ad/internal/time/a;

    iput-object p5, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iput-object p6, p0, Lcom/five_corp/ad/internal/q;->h:Lcom/five_corp/ad/internal/hub/global/b;

    const/4 p1, 0x1

    iput p1, p0, Lcom/five_corp/ad/internal/q;->i:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-boolean v0, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/five_corp/ad/internal/f;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/five_corp/ad/internal/f;->d()V

    :cond_0
    return-void
.end method

.method public final a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V
    .locals 10

    move-object v0, p0

    .line 20
    new-instance v9, Lcom/five_corp/ad/internal/beacon/a;

    iget-object v2, v0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iget-object v1, v0, Lcom/five_corp/ad/internal/q;->d:Lcom/five_corp/ad/internal/soundstate/c;

    invoke-virtual {v1}, Lcom/five_corp/ad/internal/soundstate/c;->a()Lcom/five_corp/ad/internal/soundstate/a;

    move-result-object v4

    move-object v1, v9

    move v3, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v1 .. v8}, Lcom/five_corp/ad/internal/beacon/a;-><init>(Lcom/five_corp/ad/internal/context/h;ILcom/five_corp/ad/internal/soundstate/a;JD)V

    move-object/from16 v1, p6

    iput-object v1, v9, Lcom/five_corp/ad/internal/beacon/a;->k:Lcom/five_corp/ad/internal/ad/beacon/a;

    move-object/from16 v1, p7

    iput-object v1, v9, Lcom/five_corp/ad/internal/beacon/a;->l:Ljava/util/HashMap;

    iget-object v1, v0, Lcom/five_corp/ad/internal/q;->h:Lcom/five_corp/ad/internal/hub/global/b;

    invoke-virtual {v1, v9}, Lcom/five_corp/ad/internal/hub/global/b;->a(Lcom/five_corp/ad/internal/beacon/a;)V

    return-void
.end method

.method public final a(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x6

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 3
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 4
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->i:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    return-void
.end method

.method public final a(JDLcom/five_corp/ad/internal/ad/beacon/a;)V
    .locals 9

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->e:Lcom/five_corp/ad/internal/time/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 6
    monitor-enter v1

    .line 7
    :try_start_0
    iput-wide v2, v1, Lcom/five_corp/ad/internal/context/h;->i:J

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    .line 8
    invoke-virtual/range {v1 .. v8}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 9
    sget-object v0, Lcom/five_corp/ad/internal/ad/beacon/e;->c:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, v0}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-boolean v0, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 10
    iget-object v0, v0, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 11
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/five_corp/ad/internal/f;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/five_corp/ad/internal/f;->e()V

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 12
    monitor-exit v1

    throw v0
.end method

.method public final a(Lcom/five_corp/ad/internal/ad/beacon/e;)V
    .locals 9

    iget-boolean v0, p1, Lcom/five_corp/ad/internal/ad/beacon/e;->b:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->g:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iget-object v0, v0, Lcom/five_corp/ad/internal/context/h;->a:Lcom/five_corp/ad/internal/ad/a;

    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/a;->u:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/five_corp/ad/internal/ad/beacon/d;

    iget-object v2, v1, Lcom/five_corp/ad/internal/ad/beacon/d;->a:Lcom/five_corp/ad/internal/ad/beacon/e;

    if-ne v2, p1, :cond_1

    iget-object v2, p0, Lcom/five_corp/ad/internal/q;->h:Lcom/five_corp/ad/internal/hub/global/b;

    iget-object v3, v1, Lcom/five_corp/ad/internal/ad/beacon/d;->b:Ljava/lang/String;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/d;->d:Ljava/lang/String;

    .line 21
    iget-object v2, v2, Lcom/five_corp/ad/internal/hub/global/b;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 22
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/five_corp/ad/internal/hub/global/c;

    check-cast v4, Lcom/five_corp/ad/internal/v;

    .line 23
    iget-object v5, v4, Lcom/five_corp/ad/internal/v;->c:Lcom/five_corp/ad/internal/bgtask/b;

    .line 24
    new-instance v6, Lcom/five_corp/ad/internal/bgtask/k;

    iget-object v4, v4, Lcom/five_corp/ad/internal/v;->b:Lcom/five_corp/ad/internal/http/d;

    invoke-direct {v6, v3, v1, v4}, Lcom/five_corp/ad/internal/bgtask/k;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/five_corp/ad/internal/http/d;)V

    .line 25
    iget-object v4, v5, Lcom/five_corp/ad/internal/bgtask/b;->b:Lcom/five_corp/ad/internal/bgtask/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    new-instance v7, Lcom/five_corp/ad/internal/bgtask/g;

    iget-object v8, v4, Lcom/five_corp/ad/internal/bgtask/a;->c:Lcom/five_corp/ad/internal/logger/a;

    invoke-direct {v7, v6, v8}, Lcom/five_corp/ad/internal/bgtask/g;-><init>(Lcom/five_corp/ad/internal/bgtask/n;Lcom/five_corp/ad/internal/logger/a;)V

    invoke-virtual {v4, v7}, Lcom/five_corp/ad/internal/bgtask/a;->a(Lcom/five_corp/ad/internal/bgtask/g;)V

    .line 27
    iget-object v4, v5, Lcom/five_corp/ad/internal/bgtask/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/five_corp/ad/internal/bgtask/e;

    .line 28
    iget-object v6, v5, Lcom/five_corp/ad/internal/bgtask/e;->d:Landroid/os/Handler;

    .line 29
    new-instance v7, Lcom/five_corp/ad/internal/bgtask/c;

    invoke-direct {v7, v5}, Lcom/five_corp/ad/internal/bgtask/c;-><init>(Lcom/five_corp/ad/internal/bgtask/e;)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/l;J)V
    .locals 11

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->h:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance v10, Lcom/five_corp/ad/internal/beacon/c;

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iget-object v2, v1, Lcom/five_corp/ad/internal/context/h;->a:Lcom/five_corp/ad/internal/ad/a;

    iget-object v1, v1, Lcom/five_corp/ad/internal/context/h;->c:Lcom/five_corp/ad/internal/context/s;

    iget-object v3, v1, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->d:Lcom/five_corp/ad/internal/soundstate/c;

    invoke-virtual {v1}, Lcom/five_corp/ad/internal/soundstate/c;->a()Lcom/five_corp/ad/internal/soundstate/a;

    move-result-object v5

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    monitor-enter v1

    .line 13
    :try_start_0
    iget-wide v6, v1, Lcom/five_corp/ad/internal/context/h;->i:J

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->f:Lcom/five_corp/ad/internal/context/h;

    iget-object v9, v1, Lcom/five_corp/ad/internal/context/h;->h:Lcom/five_corp/ad/internal/beacon/f;

    move-object v1, v10

    move-object v4, p1

    move-wide v6, p2

    invoke-direct/range {v1 .. v9}, Lcom/five_corp/ad/internal/beacon/c;-><init>(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/l;Lcom/five_corp/ad/internal/soundstate/a;JLjava/lang/Long;Lcom/five_corp/ad/internal/beacon/f;)V

    invoke-virtual {v0, v10}, Lcom/five_corp/ad/internal/hub/global/b;->a(Lcom/five_corp/ad/internal/beacon/c;)V

    sget-object p2, Lcom/five_corp/ad/internal/ad/beacon/e;->e:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p2}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-boolean p2, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 15
    iget-object p1, p1, Lcom/five_corp/ad/internal/l;->a:Lcom/five_corp/ad/internal/m;

    .line 16
    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 17
    iget-object p2, p2, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 18
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/five_corp/ad/internal/f;

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/five_corp/ad/internal/f;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    :cond_0
    const/4 p1, 0x1

    .line 19
    iput-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1
.end method

.method public final synthetic b()V
    .locals 1

    .line 1
    sget-object v0, Lcom/five_corp/ad/internal/ad/beacon/e;->j:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, v0}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    return-void
.end method

.method public final b(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x6

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 2
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 3
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->i:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    return-void
.end method

.method public final b(JDLcom/five_corp/ad/internal/ad/beacon/a;)V
    .locals 9

    .line 4
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v8, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;

    move-object v1, v8

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;-><init>(Lcom/five_corp/ad/internal/q;JDLcom/five_corp/ad/internal/ad/beacon/a;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b(Lcom/five_corp/ad/internal/l;J)V
    .locals 2

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v1, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda12;-><init>(Lcom/five_corp/ad/internal/q;Lcom/five_corp/ad/internal/l;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final c()V
    .locals 2

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v1, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda13;-><init>(Lcom/five_corp/ad/internal/q;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final c(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x7

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 1
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->f:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/f;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/five_corp/ad/internal/f;->c()V

    :cond_0
    return-void
.end method

.method public final d()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v1, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda7;-><init>(Lcom/five_corp/ad/internal/q;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final d(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v1, 0x12

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 1
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    return-void
.end method

.method public final e()V
    .locals 3

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda10;-><init>(Lcom/five_corp/ad/internal/r;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final e(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x6

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 1
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->i:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/i;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/five_corp/ad/internal/i;->a()V

    :cond_0
    return-void
.end method

.method public final f()V
    .locals 3

    .line 6
    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    iget-object v1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda4;-><init>(Lcom/five_corp/ad/internal/r;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v1, 0x9

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 1
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->h:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/f;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/five_corp/ad/internal/f;->a()V

    :cond_0
    const/4 p1, 0x3

    .line 5
    iput p1, p0, Lcom/five_corp/ad/internal/q;->i:I

    return-void
.end method

.method public final g(JD)V
    .locals 10

    iget v0, p0, Lcom/five_corp/ad/internal/q;->i:I

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v3, 0x8

    move-object v2, p0

    move-wide v4, p1

    move-wide v6, p3

    .line 1
    invoke-virtual/range {v2 .. v9}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->g:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    iget-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/f;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/five_corp/ad/internal/f;->a()V

    goto :goto_0

    .line 5
    :cond_1
    iget-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 6
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 7
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/f;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/five_corp/ad/internal/f;->a()V

    :cond_2
    :goto_0
    const/4 p1, 0x2

    .line 8
    iput p1, p0, Lcom/five_corp/ad/internal/q;->i:I

    return-void
.end method

.method public final h(JD)V
    .locals 9

    iget-boolean v0, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/five_corp/ad/internal/q;->l:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->l:Z

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v2, 0x13

    move-object v1, p0

    move-wide v3, p1

    move-wide v5, p3

    .line 1
    invoke-virtual/range {v1 .. v8}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/p;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/five_corp/ad/internal/p;->a()V

    :cond_0
    return-void
.end method

.method public final i(JD)V
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v1, 0x11

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 1
    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    return-void
.end method

.method public final j(JD)V
    .locals 9

    iget-boolean v0, p0, Lcom/five_corp/ad/internal/q;->j:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/five_corp/ad/internal/q;->j:Z

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, 0x2

    move-object v1, p0

    move-wide v3, p1

    move-wide v5, p3

    .line 1
    invoke-virtual/range {v1 .. v8}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 2
    sget-object p1, Lcom/five_corp/ad/internal/ad/beacon/e;->d:Lcom/five_corp/ad/internal/ad/beacon/e;

    invoke-virtual {p0, p1}, Lcom/five_corp/ad/internal/q;->a(Lcom/five_corp/ad/internal/ad/beacon/e;)V

    :cond_0
    iget-boolean p1, p0, Lcom/five_corp/ad/internal/q;->m:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/five_corp/ad/internal/q;->b:Lcom/five_corp/ad/internal/r;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/r;->c:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/f;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/five_corp/ad/internal/f;->b()V

    :cond_1
    return-void
.end method

.method public final k(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda5;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda5;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final l(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda1;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda1;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final m(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda9;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda9;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final n(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda8;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda8;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final o(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda2;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda2;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final p(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda14;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda14;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final q(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final r(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda15;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda15;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final s(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final t(JD)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/q;->a:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda3;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda3;-><init>(Lcom/five_corp/ad/internal/q;JD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
