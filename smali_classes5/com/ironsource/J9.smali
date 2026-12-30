.class public Lcom/ironsource/J9;
.super Lcom/ironsource/k3;
.source "SourceFile"


# static fields
.field private static R:Lcom/ironsource/J9;


# instance fields
.field private P:Ljava/lang/String;

.field private final Q:Lcom/ironsource/L8;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/ironsource/k3;-><init>()V

    .line 4
    invoke-static {}, Lcom/ironsource/Mb;->h0()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->s()Lcom/ironsource/L8;

    move-result-object v0

    iput-object v0, p0, Lcom/ironsource/J9;->Q:Lcom/ironsource/L8;

    .line 6
    const-string v0, "ironbeast"

    iput-object v0, p0, Lcom/ironsource/k3;->H:Ljava/lang/String;

    const/4 v0, 0x2

    .line 7
    iput v0, p0, Lcom/ironsource/k3;->G:I

    .line 8
    const-string v0, "IS"

    iput-object v0, p0, Lcom/ironsource/k3;->I:Ljava/lang/String;

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/ironsource/J9;->P:Ljava/lang/String;

    return-void
.end method

.method public static declared-synchronized i()Lcom/ironsource/J9;
    .locals 2

    const-class v0, Lcom/ironsource/J9;

    monitor-enter v0

    .line 1
    :try_start_0
    sget-object v1, Lcom/ironsource/J9;->R:Lcom/ironsource/J9;

    if-nez v1, :cond_0

    .line 2
    new-instance v1, Lcom/ironsource/J9;

    invoke-direct {v1}, Lcom/ironsource/J9;-><init>()V

    sput-object v1, Lcom/ironsource/J9;->R:Lcom/ironsource/J9;

    .line 3
    invoke-virtual {v1}, Lcom/ironsource/k3;->e()V

    .line 6
    :cond_0
    sget-object v1, Lcom/ironsource/J9;->R:Lcom/ironsource/J9;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method protected c(Lcom/ironsource/x5;)I
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/x5;->c()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ironsource/k3;->f(I)I

    move-result p1

    .line 2
    sget-object v0, Lcom/ironsource/k3$e;->f:Lcom/ironsource/k3$e;

    invoke-virtual {v0}, Lcom/ironsource/k3$e;->b()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/ironsource/J9;->Q:Lcom/ironsource/L8;

    sget-object v0, Lcom/ironsource/mediationsdk/IronSource$a;->d:Lcom/ironsource/mediationsdk/IronSource$a;

    invoke-interface {p1, v0}, Lcom/ironsource/L8;->a(Lcom/ironsource/mediationsdk/IronSource$a;)I

    move-result p1

    return p1

    .line 4
    :cond_0
    sget-object v0, Lcom/ironsource/k3$e;->e:Lcom/ironsource/k3$e;

    invoke-virtual {v0}, Lcom/ironsource/k3$e;->b()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 5
    iget-object p1, p0, Lcom/ironsource/J9;->Q:Lcom/ironsource/L8;

    sget-object v0, Lcom/ironsource/mediationsdk/IronSource$a;->e:Lcom/ironsource/mediationsdk/IronSource$a;

    invoke-interface {p1, v0}, Lcom/ironsource/L8;->a(Lcom/ironsource/mediationsdk/IronSource$a;)I

    move-result p1

    return p1

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/ironsource/J9;->Q:Lcom/ironsource/L8;

    sget-object v0, Lcom/ironsource/mediationsdk/IronSource$a;->c:Lcom/ironsource/mediationsdk/IronSource$a;

    invoke-interface {p1, v0}, Lcom/ironsource/L8;->a(Lcom/ironsource/mediationsdk/IronSource$a;)I

    move-result p1

    return p1
.end method

.method protected d()V
    .locals 2

    .line 14
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->g1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 15
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->h1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 16
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->i1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 17
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->j1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 18
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->B1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 19
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->K1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 20
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->I1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->J1:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 24
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->f2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 25
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->A2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 26
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->m2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 27
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->J2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 28
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->F2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 29
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->g2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 30
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->n2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 31
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->h2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 32
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->L2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 33
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->o2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 34
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->M2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 35
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->i2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 36
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->p2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 37
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->k2:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->g3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 41
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->s3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 42
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->h3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 43
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->i3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->v3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->l3:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected d(Lcom/ironsource/x5;)Z
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/x5;->c()I

    move-result p1

    .line 2
    sget-object v0, Lcom/ironsource/y5;->j1:Lcom/ironsource/y5;

    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->k1:Lcom/ironsource/y5;

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->E1:Lcom/ironsource/y5;

    .line 4
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->M1:Lcom/ironsource/y5;

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->L1:Lcom/ironsource/y5;

    .line 6
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->k2:Lcom/ironsource/y5;

    .line 7
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->X2:Lcom/ironsource/y5;

    .line 8
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->W2:Lcom/ironsource/y5;

    .line 9
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->i3:Lcom/ironsource/y5;

    .line 10
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->l3:Lcom/ironsource/y5;

    .line 11
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->B3:Lcom/ironsource/y5;

    .line 12
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->A3:Lcom/ironsource/y5;

    .line 13
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method protected e(I)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/ironsource/J9;->P:Ljava/lang/String;

    return-object p1
.end method

.method protected f(Lcom/ironsource/x5;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/x5;->b()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "placement"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/J9;->P:Ljava/lang/String;

    return-void
.end method

.method protected j(Lcom/ironsource/x5;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
