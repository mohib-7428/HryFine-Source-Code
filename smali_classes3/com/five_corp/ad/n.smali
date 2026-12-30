.class public final Lcom/five_corp/ad/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/adselector/b;
.implements Lcom/five_corp/ad/internal/hub/ad_instance/b;
.implements Lcom/five_corp/ad/internal/hub/ad_instance/j;


# instance fields
.field public final synthetic a:Lcom/five_corp/ad/FiveAdInterstitial;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 0

    iput-object p1, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdInterstitial;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdInterstitial;->j:Lcom/five_corp/ad/f;

    sget-object v2, Lcom/five_corp/ad/t;->d:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdInterstitial;->i:Lcom/five_corp/ad/t;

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
    iget-object v0, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdInterstitial;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    sget-object v2, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdInterstitial;->i:Lcom/five_corp/ad/t;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lcom/five_corp/ad/FiveAdInterstitial;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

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
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/five_corp/ad/n$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/five_corp/ad/n$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/n;Lcom/five_corp/ad/internal/context/h;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdInterstitial;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdInterstitial;->j:Lcom/five_corp/ad/f;

    sget-object v2, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    iput-object v2, v1, Lcom/five_corp/ad/FiveAdInterstitial;->i:Lcom/five_corp/ad/t;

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
    .locals 9

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iget-object v1, v0, Lcom/five_corp/ad/FiveAdInterstitial;->a:Landroid/content/Context;

    iget-object v2, v0, Lcom/five_corp/ad/FiveAdInterstitial;->b:Lcom/five_corp/ad/k;

    iget-object v4, v0, Lcom/five_corp/ad/FiveAdInterstitial;->e:Lcom/five_corp/ad/internal/r;

    iget-object v5, v0, Lcom/five_corp/ad/FiveAdInterstitial;->f:Lcom/five_corp/ad/internal/soundstate/c;

    iget-object v7, v0, Lcom/five_corp/ad/FiveAdInterstitial;->g:Lcom/five_corp/ad/internal/hub/global/b;

    iget-object v8, v0, Lcom/five_corp/ad/FiveAdInterstitial;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    const/4 v3, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v8}, Lcom/five_corp/ad/f;->a(Landroid/content/Context;Lcom/five_corp/ad/k;Landroid/widget/FrameLayout;Lcom/five_corp/ad/internal/r;Lcom/five_corp/ad/internal/soundstate/c;Lcom/five_corp/ad/internal/context/h;Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/internal/hub/ad_instance/e;)Lcom/five_corp/ad/f;

    move-result-object p1

    iget-object v0, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdInterstitial;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/n;->a:Lcom/five_corp/ad/FiveAdInterstitial;

    iput-object p1, v1, Lcom/five_corp/ad/FiveAdInterstitial;->j:Lcom/five_corp/ad/f;

    sget-object p1, Lcom/five_corp/ad/t;->c:Lcom/five_corp/ad/t;

    iput-object p1, v1, Lcom/five_corp/ad/FiveAdInterstitial;->i:Lcom/five_corp/ad/t;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, v1, Lcom/five_corp/ad/FiveAdInterstitial;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    .line 3
    iget-object p1, p1, Lcom/five_corp/ad/internal/hub/ad_instance/e;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 4
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/five_corp/ad/internal/hub/ad_instance/c;

    invoke-interface {v0}, Lcom/five_corp/ad/internal/hub/ad_instance/c;->b()V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 5
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
