.class public final Lcom/five_corp/ad/internal/adselector/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/context/d;

.field public final b:Lcom/five_corp/ad/internal/v;

.field public final c:Lcom/five_corp/ad/internal/context/r;

.field public final d:Lcom/five_corp/ad/internal/hub/global/b;

.field public final e:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/five_corp/ad/internal/adselector/a;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/five_corp/ad/internal/context/d;Lcom/five_corp/ad/internal/v;Lcom/five_corp/ad/internal/context/r;Lcom/five_corp/ad/internal/time/a;Lcom/five_corp/ad/internal/hub/global/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/adselector/a;->a:Lcom/five_corp/ad/internal/context/d;

    iput-object p2, p0, Lcom/five_corp/ad/internal/adselector/a;->b:Lcom/five_corp/ad/internal/v;

    iput-object p3, p0, Lcom/five_corp/ad/internal/adselector/a;->c:Lcom/five_corp/ad/internal/context/r;

    iput-object p5, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/five_corp/ad/internal/adselector/a;->e:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 7

    .line 36
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->a:Lcom/five_corp/ad/internal/context/d;

    iget-object v3, p2, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object v4, p2, Lcom/five_corp/ad/internal/context/i;->a:Lcom/five_corp/ad/internal/context/f;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda3;

    invoke-direct {v5, p3}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda3;-><init>(Lcom/five_corp/ad/internal/adselector/b;)V

    new-instance v6, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, p2, p3}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda4;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V

    const/4 v2, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/five_corp/ad/internal/context/d;->a(Lcom/five_corp/ad/internal/ad/a;Ljava/lang/String;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/b;Lcom/five_corp/ad/internal/context/c;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 10

    sget-object v0, Lcom/five_corp/ad/internal/context/f;->d:Lcom/five_corp/ad/internal/context/f;

    if-ne p1, v0, :cond_0

    iget-object v0, p2, Lcom/five_corp/ad/internal/context/s;->c:Lcom/five_corp/ad/internal/media_config/c;

    iget-boolean v0, v0, Lcom/five_corp/ad/internal/media_config/c;->c:Z

    if-nez v0, :cond_0

    iget-object v3, p2, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    new-instance v4, Lcom/five_corp/ad/internal/l;

    sget-object p1, Lcom/five_corp/ad/internal/m;->G5:Lcom/five_corp/ad/internal/m;

    const/4 p2, 0x0

    .line 21
    invoke-direct {v4, p1, p2, p2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 22
    iget-object p2, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance v0, Lcom/five_corp/ad/internal/beacon/c;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const-wide/16 v6, 0x0

    move-object v1, v0

    move-object v5, p3

    invoke-direct/range {v1 .. v9}, Lcom/five_corp/ad/internal/beacon/c;-><init>(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/l;Lcom/five_corp/ad/internal/soundstate/a;JLjava/lang/Long;Lcom/five_corp/ad/internal/beacon/f;)V

    invoke-virtual {p2, v0}, Lcom/five_corp/ad/internal/hub/global/b;->b(Lcom/five_corp/ad/internal/beacon/c;)V

    .line 23
    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 24
    invoke-interface {p4, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void

    .line 25
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 26
    new-instance v6, Lcom/five_corp/ad/internal/context/i;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/five_corp/ad/internal/context/i;-><init>(Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/soundstate/a;J)V

    .line 27
    iget-object p1, p0, Lcom/five_corp/ad/internal/adselector/a;->b:Lcom/five_corp/ad/internal/v;

    new-instance p3, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0, v6, p4}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda6;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V

    new-instance v0, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2, p4}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda7;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/adselector/b;)V

    .line 28
    new-instance p2, Ljava/lang/Thread;

    new-instance p4, Lcom/five_corp/ad/internal/u;

    invoke-direct {p4, p1, v6, v0, p3}, Lcom/five_corp/ad/internal/u;-><init>(Lcom/five_corp/ad/internal/v;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/ad_check/b;Lcom/five_corp/ad/internal/ad_check/c;)V

    invoke-direct {p2, p4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final synthetic a(Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;Lcom/five_corp/ad/internal/context/s;)V
    .locals 0

    .line 9
    invoke-virtual {p0, p1, p4, p2, p3}, Lcom/five_corp/ad/internal/adselector/a;->b(Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->c:Lcom/five_corp/ad/internal/context/r;

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 35
    new-instance v3, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p2, p3, p4}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda1;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V

    new-instance v1, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p3, p4}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda2;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V

    const-wide/16 v6, 0x2710

    move-object v2, p1

    invoke-virtual/range {v0 .. v7}, Lcom/five_corp/ad/internal/context/r;->a(Lcom/five_corp/ad/internal/context/q;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/context/p;JJ)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;Lcom/five_corp/ad/internal/l;)V
    .locals 11

    .line 10
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance v10, Lcom/five_corp/ad/internal/beacon/c;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const-wide/16 v6, 0x0

    move-object v1, v10

    move-object v3, p1

    move-object v4, p4

    move-object v5, p2

    invoke-direct/range {v1 .. v9}, Lcom/five_corp/ad/internal/beacon/c;-><init>(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/l;Lcom/five_corp/ad/internal/soundstate/a;JLjava/lang/Long;Lcom/five_corp/ad/internal/beacon/f;)V

    invoke-virtual {v0, v10}, Lcom/five_corp/ad/internal/hub/global/b;->b(Lcom/five_corp/ad/internal/beacon/c;)V

    .line 11
    iget-object p1, p4, Lcom/five_corp/ad/internal/l;->a:Lcom/five_corp/ad/internal/m;

    .line 12
    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 13
    invoke-interface {p3, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;Lcom/five_corp/ad/internal/ad_check/a;)V
    .locals 2

    .line 14
    iget v0, p3, Lcom/five_corp/ad/internal/ad_check/a;->a:I

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    iget-object p3, p3, Lcom/five_corp/ad/internal/ad_check/a;->b:Ljava/util/ArrayList;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    invoke-virtual {p0, p3, p1, p2}, Lcom/five_corp/ad/internal/adselector/a;->b(Ljava/util/List;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V

    return-void

    :cond_1
    sget-object p1, Lcom/five_corp/ad/FiveAdErrorCode;->SUPPRESSED:Lcom/five_corp/ad/FiveAdErrorCode;

    invoke-interface {p2, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void

    :cond_2
    sget-object p1, Lcom/five_corp/ad/FiveAdErrorCode;->NO_AD:Lcom/five_corp/ad/FiveAdErrorCode;

    invoke-interface {p2, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;Lcom/five_corp/ad/internal/l;)V
    .locals 10

    .line 29
    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object v3, v0, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v5, p1, Lcom/five_corp/ad/internal/context/i;->c:Lcom/five_corp/ad/internal/soundstate/a;

    .line 30
    iget-object p1, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    new-instance v0, Lcom/five_corp/ad/internal/beacon/c;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const-wide/16 v6, 0x0

    move-object v1, v0

    move-object v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/five_corp/ad/internal/beacon/c;-><init>(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/l;Lcom/five_corp/ad/internal/soundstate/a;JLjava/lang/Long;Lcom/five_corp/ad/internal/beacon/f;)V

    invoke-virtual {p1, v0}, Lcom/five_corp/ad/internal/hub/global/b;->b(Lcom/five_corp/ad/internal/beacon/c;)V

    .line 31
    iget-object p1, p3, Lcom/five_corp/ad/internal/l;->a:Lcom/five_corp/ad/internal/m;

    .line 32
    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 33
    invoke-interface {p2, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/adselector/b;Lcom/five_corp/ad/internal/l;)V
    .locals 5

    iget-object p1, p1, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    .line 15
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    .line 16
    invoke-virtual {p3}, Lcom/five_corp/ad/internal/l;->a()Ljava/lang/String;

    move-result-object v1

    .line 17
    new-instance v2, Lcom/five_corp/ad/internal/logger/b;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-direct {v2, v3, p1, v4, v1}, Lcom/five_corp/ad/internal/logger/b;-><init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0, v2}, Lcom/five_corp/ad/internal/hub/global/b;->a(Lcom/five_corp/ad/internal/logger/b;)V

    .line 19
    iget-object p1, p3, Lcom/five_corp/ad/internal/l;->a:Lcom/five_corp/ad/internal/m;

    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 20
    invoke-interface {p2, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method

.method public final a(Ljava/util/List;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lcom/five_corp/ad/internal/m;->e0:Lcom/five_corp/ad/internal/m;

    .line 1
    iget-object p2, p2, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object p2, p2, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->d:Lcom/five_corp/ad/internal/hub/global/b;

    const/4 v1, 0x0

    .line 3
    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DetailedErrorCode: AD_CHECK_ERROR_WIN_AD_LIST_EMPTY, information: null, exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", cause: null"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4
    new-instance v3, Lcom/five_corp/ad/internal/logger/b;

    const/4 v4, 0x5

    invoke-direct {v3, v4, p2, v1, v2}, Lcom/five_corp/ad/internal/logger/b;-><init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V

    .line 5
    invoke-virtual {v0, v3}, Lcom/five_corp/ad/internal/hub/global/b;->a(Lcom/five_corp/ad/internal/logger/b;)V

    .line 6
    iget-object p1, p1, Lcom/five_corp/ad/internal/m;->b:Lcom/five_corp/ad/FiveAdErrorCode;

    .line 7
    invoke-interface {p3, p1}, Lcom/five_corp/ad/internal/adselector/b;->a(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 8
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/five_corp/ad/internal/ad_check/e;

    iget-object p1, p1, Lcom/five_corp/ad/internal/ad_check/e;->a:Lcom/five_corp/ad/internal/ad/a;

    invoke-virtual {p0, p1, p2, p3}, Lcom/five_corp/ad/internal/adselector/a;->a(Lcom/five_corp/ad/internal/ad/a;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V

    return-void
.end method

.method public final b(Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 8

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->e:Landroid/os/Handler;

    new-instance v7, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/internal/adselector/a;Lcom/five_corp/ad/internal/context/f;Lcom/five_corp/ad/internal/context/s;Lcom/five_corp/ad/internal/soundstate/a;Lcom/five_corp/ad/internal/adselector/b;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b(Ljava/util/List;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/five_corp/ad/internal/adselector/a;->e:Landroid/os/Handler;

    new-instance v1, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/five_corp/ad/internal/adselector/a$$ExternalSyntheticLambda5;-><init>(Lcom/five_corp/ad/internal/adselector/a;Ljava/util/List;Lcom/five_corp/ad/internal/context/i;Lcom/five_corp/ad/internal/adselector/b;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
