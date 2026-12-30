.class public final Lcom/five_corp/ad/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/adselector/b;
.implements Lcom/five_corp/ad/internal/hub/ad_instance/b;
.implements Lcom/five_corp/ad/internal/hub/ad_instance/j;


# instance fields
.field public final synthetic a:Lcom/five_corp/ad/FiveAdNative;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 0

    iput-object p1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdNative;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->k:Lcom/five_corp/ad/f;

    sget-object v2, Lcom/five_corp/ad/t;->d:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->j:Lcom/five_corp/ad/t;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final a(Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 3

    .line 3
    iget-object v0, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdNative;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    sget-object v2, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->j:Lcom/five_corp/ad/t;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lcom/five_corp/ad/FiveAdNative;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-virtual {v0, p1}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final a(Lcom/five_corp/ad/internal/context/h;)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdNative;->n:Landroid/os/Handler;

    new-instance v1, Lcom/five_corp/ad/s$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/five_corp/ad/s$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/s;Lcom/five_corp/ad/internal/context/h;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdNative;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    sget-object v2, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->j:Lcom/five_corp/ad/t;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final b(Lcom/five_corp/ad/internal/context/h;)V
    .locals 13

    .line 2
    iget-object v0, p1, Lcom/five_corp/ad/internal/context/h;->d:Lcom/five_corp/ad/internal/ad/format_config/a;

    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/format_config/a;->b:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v0, :cond_2

    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->a:I

    if-eqz v1, :cond_2

    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->b:I

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->a:Landroid/content/Context;

    iget-object v3, v1, Lcom/five_corp/ad/FiveAdNative;->b:Lcom/five_corp/ad/k;

    iget-object v4, v1, Lcom/five_corp/ad/FiveAdNative;->g:Landroid/widget/FrameLayout;

    iget-object v5, v1, Lcom/five_corp/ad/FiveAdNative;->e:Lcom/five_corp/ad/internal/r;

    iget-object v6, v1, Lcom/five_corp/ad/FiveAdNative;->f:Lcom/five_corp/ad/internal/soundstate/c;

    iget-object v8, v1, Lcom/five_corp/ad/FiveAdNative;->h:Lcom/five_corp/ad/internal/hub/global/b;

    iget-object v9, v1, Lcom/five_corp/ad/FiveAdNative;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    move-object v7, p1

    invoke-static/range {v2 .. v9}, Lcom/five_corp/ad/f;->a(Landroid/content/Context;Lcom/five_corp/ad/k;Landroid/widget/FrameLayout;Lcom/five_corp/ad/internal/r;Lcom/five_corp/ad/internal/soundstate/c;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/internal/hub/ad_instance/e;)Lcom/five_corp/ad/f;

    move-result-object p1

    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v1, v1, Lcom/five_corp/ad/FiveAdNative;->i:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iput-object p1, v2, Lcom/five_corp/ad/FiveAdNative;->k:Lcom/five_corp/ad/f;

    sget-object p1, Lcom/five_corp/ad/t;->c:Lcom/five_corp/ad/t;

    iput-object p1, v2, Lcom/five_corp/ad/FiveAdNative;->j:Lcom/five_corp/ad/t;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, v2, Lcom/five_corp/ad/FiveAdNative;->m:Lcom/five_corp/ad/NativeMainView;

    iget v1, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->b:I

    int-to-double v1, v1

    iget v0, v0, Lcom/five_corp/ad/internal/ad/custom_layout/c;->a:I

    int-to-double v3, v0

    div-double/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Lcom/five_corp/ad/NativeMainView;->setConfigHeightToWidthRatio(D)V

    iget-object p1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object p1, p1, Lcom/five_corp/ad/FiveAdNative;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/hub/ad_instance/e;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/five_corp/ad/internal/hub/ad_instance/c;

    invoke-interface {v0}, Lcom/five_corp/ad/internal/hub/ad_instance/c;->b()V

    goto :goto_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 5
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdNative;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_2
    iget-object v1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    sget-object v2, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->j:Lcom/five_corp/ad/t;

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    new-instance v6, Lcom/five_corp/ad/internal/l;

    sget-object v0, Lcom/five_corp/ad/internal/m;->I4:Lcom/five_corp/ad/internal/m;

    const/4 v2, 0x0

    .line 6
    invoke-direct {v6, v0, v2, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7
    iget-object v2, v1, Lcom/five_corp/ad/FiveAdNative;->h:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance v12, Lcom/five_corp/ad/internal/beacon/c;

    iget-object v4, p1, Lcom/five_corp/ad/internal/context/h;->a:Lcom/five_corp/ad/internal/ad/a;

    iget-object v5, v1, Lcom/five_corp/ad/FiveAdNative;->d:Lcom/five_corp/ad/internal/context/g;

    iget-object p1, v1, Lcom/five_corp/ad/FiveAdNative;->f:Lcom/five_corp/ad/internal/soundstate/c;

    invoke-virtual {p1}, Lcom/five_corp/ad/internal/soundstate/c;->a()Lcom/five_corp/ad/internal/soundstate/a;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v8, 0x0

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lcom/five_corp/ad/internal/beacon/c;-><init>(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/l;Lcom/five_corp/ad/internal/soundstate/a;JLjava/lang/Long;Lcom/five_corp/ad/internal/beacon/f;)V

    invoke-virtual {v2, v12}, Lcom/five_corp/ad/internal/hub/global/b;->b(Lcom/five_corp/ad/internal/beacon/c;)V

    iget-object p1, p0, Lcom/five_corp/ad/s;->a:Lcom/five_corp/ad/FiveAdNative;

    iget-object p1, p1, Lcom/five_corp/ad/FiveAdNative;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    .line 8
    iget-object v0, v0, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 9
    invoke-virtual {p1, v0}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method
