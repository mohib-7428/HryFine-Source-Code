.class public Lcom/ironsource/me;
.super Lcom/ironsource/k3;
.source "SourceFile"


# static fields
.field private static R:Lcom/ironsource/me;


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

    iput-object v0, p0, Lcom/ironsource/me;->Q:Lcom/ironsource/L8;

    .line 6
    const-string v0, "outcome"

    iput-object v0, p0, Lcom/ironsource/k3;->H:Ljava/lang/String;

    const/4 v0, 0x3

    .line 7
    iput v0, p0, Lcom/ironsource/k3;->G:I

    .line 8
    const-string v0, "RV"

    iput-object v0, p0, Lcom/ironsource/k3;->I:Ljava/lang/String;

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/ironsource/me;->P:Ljava/lang/String;

    return-void
.end method

.method public static declared-synchronized i()Lcom/ironsource/me;
    .locals 2

    const-class v0, Lcom/ironsource/me;

    monitor-enter v0

    .line 1
    :try_start_0
    sget-object v1, Lcom/ironsource/me;->R:Lcom/ironsource/me;

    if-nez v1, :cond_0

    .line 2
    new-instance v1, Lcom/ironsource/me;

    invoke-direct {v1}, Lcom/ironsource/me;-><init>()V

    sput-object v1, Lcom/ironsource/me;->R:Lcom/ironsource/me;

    .line 3
    invoke-virtual {v1}, Lcom/ironsource/k3;->e()V

    .line 5
    :cond_0
    sget-object v1, Lcom/ironsource/me;->R:Lcom/ironsource/me;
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
    iget-object p1, p0, Lcom/ironsource/me;->Q:Lcom/ironsource/L8;

    sget-object v0, Lcom/ironsource/mediationsdk/IronSource$a;->b:Lcom/ironsource/mediationsdk/IronSource$a;

    invoke-interface {p1, v0}, Lcom/ironsource/L8;->a(Lcom/ironsource/mediationsdk/IronSource$a;)I

    move-result p1

    return p1
.end method

.method protected d()V
    .locals 2

    .line 12
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->X:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 13
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->Y:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 14
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->Z:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 15
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->a0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 16
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->v0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 17
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->E0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 18
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->F0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 19
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->G0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 20
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->H0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->I0:Lcom/ironsource/y5;

    invoke-virtual {v1}, Lcom/ironsource/y5;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 22
    iget-object v0, p0, Lcom/ironsource/k3;->J:Ljava/util/Set;

    sget-object v1, Lcom/ironsource/y5;->J0:Lcom/ironsource/y5;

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
    sget-object v0, Lcom/ironsource/y5;->b:Lcom/ironsource/y5;

    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->Q:Lcom/ironsource/y5;

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->R:Lcom/ironsource/y5;

    .line 4
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->S:Lcom/ironsource/y5;

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->a0:Lcom/ironsource/y5;

    .line 6
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->b0:Lcom/ironsource/y5;

    .line 7
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->y0:Lcom/ironsource/y5;

    .line 8
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->d0:Lcom/ironsource/y5;

    .line 9
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->L0:Lcom/ironsource/y5;

    .line 10
    invoke-virtual {v0}, Lcom/ironsource/y5;->c()I

    move-result v0

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/ironsource/y5;->M0:Lcom/ironsource/y5;

    .line 11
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
    .locals 1

    const/16 v0, 0xf

    if-eq p1, v0, :cond_1

    const/16 v0, 0x12c

    if-lt p1, v0, :cond_0

    const/16 v0, 0x190

    if-ge p1, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string p1, ""

    return-object p1

    .line 2
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/ironsource/me;->P:Ljava/lang/String;

    return-object p1
.end method

.method protected f(Lcom/ironsource/x5;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/x5;->c()I

    move-result v0

    const/16 v1, 0xf

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/ironsource/x5;->c()I

    move-result v0

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/ironsource/x5;->c()I

    move-result v0

    const/16 v1, 0x190

    if-ge v0, v1, :cond_1

    .line 2
    :cond_0
    invoke-virtual {p1}, Lcom/ironsource/x5;->b()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "placement"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/me;->P:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method protected j(Lcom/ironsource/x5;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
