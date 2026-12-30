.class public final Lcom/five_corp/ad/internal/context/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/FiveAdConfig;

.field public final b:Lcom/five_corp/ad/internal/cache/o;

.field public final c:Lcom/five_corp/ad/internal/time/a;

.field public final d:Lcom/five_corp/ad/internal/soundstate/e;

.field public final e:Lcom/five_corp/ad/internal/http/auxcache/h;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/FiveAdConfig;Lcom/five_corp/ad/internal/cache/o;Lcom/five_corp/ad/internal/time/a;Lcom/five_corp/ad/internal/soundstate/e;Lcom/five_corp/ad/internal/http/auxcache/h;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/context/d;->a:Lcom/five_corp/ad/FiveAdConfig;

    iput-object p2, p0, Lcom/five_corp/ad/internal/context/d;->b:Lcom/five_corp/ad/internal/cache/o;

    iput-object p3, p0, Lcom/five_corp/ad/internal/context/d;->c:Lcom/five_corp/ad/internal/time/a;

    iput-object p4, p0, Lcom/five_corp/ad/internal/context/d;->d:Lcom/five_corp/ad/internal/soundstate/e;

    iput-object p5, p0, Lcom/five_corp/ad/internal/context/d;->e:Lcom/five_corp/ad/internal/http/auxcache/h;

    return-void
.end method

.method public static synthetic a(Lcom/five_corp/ad/internal/context/b;Lcom/five_corp/ad/internal/context/h;)V
    .locals 0

    .line 29
    invoke-interface {p0, p1}, Lcom/five_corp/ad/internal/context/b;->a(Lcom/five_corp/ad/internal/context/h;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/five_corp/ad/internal/ad/a;Ljava/lang/String;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/b;Lcom/five_corp/ad/internal/context/c;)V
    .locals 13

    move-object v1, p0

    move-object v0, p1

    move-object/from16 v5, p3

    move-object/from16 v10, p6

    iget-object v2, v5, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v2, v2, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/five_corp/ad/internal/ad/a;->a(Lcom/five_corp/ad/internal/ad/a;Ljava/lang/String;)Lcom/five_corp/ad/internal/ad/format_config/a;

    move-result-object v6

    const/4 v2, 0x0

    if-nez v6, :cond_0

    new-instance v0, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->H5:Lcom/five_corp/ad/internal/m;

    .line 1
    invoke-direct {v0, v3, v2, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2
    invoke-interface {v10, v0}, Lcom/five_corp/ad/internal/context/c;->a(Lcom/five_corp/ad/internal/l;)V

    return-void

    :cond_0
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    const/4 v4, 0x2

    const/4 v7, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v7, :cond_2

    if-eq v3, v4, :cond_1

    const/4 v8, 0x3

    if-eq v3, v8, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, v6, Lcom/five_corp/ad/internal/ad/format_config/a;->c:Lcom/five_corp/ad/internal/ad/fullscreen/h;

    if-nez v3, :cond_3

    new-instance v0, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->U5:Lcom/five_corp/ad/internal/m;

    .line 3
    invoke-direct {v0, v3, v2, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4
    invoke-interface {v10, v0}, Lcom/five_corp/ad/internal/context/c;->a(Lcom/five_corp/ad/internal/l;)V

    return-void

    :cond_2
    iget-object v3, v6, Lcom/five_corp/ad/internal/ad/format_config/a;->b:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-nez v3, :cond_3

    new-instance v0, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->T5:Lcom/five_corp/ad/internal/m;

    .line 5
    invoke-direct {v0, v3, v2, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    invoke-interface {v10, v0}, Lcom/five_corp/ad/internal/context/c;->a(Lcom/five_corp/ad/internal/l;)V

    return-void

    .line 7
    :cond_3
    :goto_0
    sget-object v3, Lcom/five_corp/ad/internal/context/a;->a:[I

    iget-object v8, v0, Lcom/five_corp/ad/internal/ad/a;->a:Lcom/five_corp/ad/CreativeType;

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    aget v3, v3, v8

    if-eq v3, v7, :cond_6

    if-eq v3, v4, :cond_4

    new-instance v3, Lcom/five_corp/ad/internal/l;

    sget-object v4, Lcom/five_corp/ad/internal/m;->I5:Lcom/five_corp/ad/internal/m;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "CreativeType: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lcom/five_corp/ad/internal/ad/a;->a:Lcom/five_corp/ad/CreativeType;

    iget v8, v8, Lcom/five_corp/ad/CreativeType;->value:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 8
    invoke-direct {v3, v4, v7, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 9
    new-instance v4, Lcom/five_corp/ad/internal/util/b;

    const/4 v7, 0x0

    invoke-direct {v4, v7, v3, v2}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_1

    .line 10
    :cond_4
    iget v3, v0, Lcom/five_corp/ad/internal/ad/a;->d:I

    if-ne v3, v7, :cond_5

    sget-object v3, Lcom/five_corp/ad/internal/beacon/f;->d:Lcom/five_corp/ad/internal/beacon/f;

    .line 11
    new-instance v4, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v4, v7, v2, v3}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_1

    .line 12
    :cond_5
    sget-object v3, Lcom/five_corp/ad/internal/beacon/f;->c:Lcom/five_corp/ad/internal/beacon/f;

    .line 13
    new-instance v4, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v4, v7, v2, v3}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_1

    .line 14
    :cond_6
    sget-object v3, Lcom/five_corp/ad/internal/beacon/f;->b:Lcom/five_corp/ad/internal/beacon/f;

    .line 15
    new-instance v4, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v4, v7, v2, v3}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    .line 16
    :goto_1
    iget-boolean v2, v4, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v2, :cond_7

    .line 17
    iget-object v0, v4, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 18
    invoke-interface {v10, v0}, Lcom/five_corp/ad/internal/context/c;->a(Lcom/five_corp/ad/internal/l;)V

    return-void

    .line 19
    :cond_7
    iget-object v2, v4, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 20
    move-object v9, v2

    check-cast v9, Lcom/five_corp/ad/internal/beacon/f;

    iget-object v2, v1, Lcom/five_corp/ad/internal/context/d;->b:Lcom/five_corp/ad/internal/cache/o;

    iget-object v3, v0, Lcom/five_corp/ad/internal/ad/a;->B:Ljava/util/ArrayList;

    monitor-enter v2

    .line 21
    :try_start_0
    new-instance v11, Lcom/five_corp/ad/internal/cache/p;

    iget-object v4, v2, Lcom/five_corp/ad/internal/cache/o;->a:Lcom/five_corp/ad/internal/storage/d;

    invoke-virtual {v4, v3}, Lcom/five_corp/ad/internal/storage/d;->a(Ljava/util/ArrayList;)Ljava/util/HashMap;

    move-result-object v3

    invoke-direct {v11, v3}, Lcom/five_corp/ad/internal/cache/p;-><init>(Ljava/util/HashMap;)V

    iget-object v3, v2, Lcom/five_corp/ad/internal/cache/o;->b:Lcom/five_corp/ad/internal/util/d;

    .line 22
    iget-object v3, v3, Lcom/five_corp/ad/internal/util/d;->a:Ljava/util/ArrayList;

    .line 23
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v11}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    new-instance v12, Lcom/five_corp/ad/internal/context/h;

    move-object v2, v12

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v7, p4

    move-object v8, v11

    invoke-direct/range {v2 .. v9}, Lcom/five_corp/ad/internal/context/h;-><init>(Lcom/five_corp/ad/internal/ad/a;Ljava/lang/String;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/ad/format_config/a;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/cache/p;Lcom/five_corp/ad/internal/beacon/f;)V

    iget-object v2, v1, Lcom/five_corp/ad/internal/context/d;->e:Lcom/five_corp/ad/internal/http/auxcache/h;

    .line 26
    iget-object v3, v2, Lcom/five_corp/ad/internal/http/auxcache/h;->a:Landroid/os/Handler;

    .line 27
    new-instance v4, Lcom/five_corp/ad/internal/http/auxcache/a;

    invoke-direct {v4, v2, v12}, Lcom/five_corp/ad/internal/http/auxcache/a;-><init>(Lcom/five_corp/ad/internal/http/auxcache/h;Lcom/five_corp/ad/internal/context/h;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 28
    iget-object v2, v1, Lcom/five_corp/ad/internal/context/d;->c:Lcom/five_corp/ad/internal/time/a;

    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/a;->B:Ljava/util/ArrayList;

    new-instance v3, Lcom/five_corp/ad/internal/context/d$$ExternalSyntheticLambda0;

    move-object/from16 v4, p5

    invoke-direct {v3, v4, v12}, Lcom/five_corp/ad/internal/context/d$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/internal/context/b;Lcom/five_corp/ad/internal/context/h;)V

    invoke-static/range {p6 .. p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/five_corp/ad/internal/context/d$$ExternalSyntheticLambda1;

    invoke-direct {v4, v10}, Lcom/five_corp/ad/internal/context/d$$ExternalSyntheticLambda1;-><init>(Lcom/five_corp/ad/internal/context/c;)V

    invoke-static {v2, v0, v11, v3, v4}, Lcom/five_corp/ad/internal/context/l;->a(Lcom/five_corp/ad/internal/time/a;Ljava/util/ArrayList;Lcom/five_corp/ad/internal/cache/p;Lcom/five_corp/ad/internal/context/j;Lcom/five_corp/ad/internal/context/k;)V

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method
