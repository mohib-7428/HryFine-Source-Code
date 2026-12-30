.class public Lcom/tencent/beacon/a/b/j;
.super Lcom/tencent/beacon/a/b/h;
.source "AttaReport.java"


# static fields
.field private static volatile e:Lcom/tencent/beacon/a/b/j;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/tencent/beacon/a/b/h;-><init>()V

    return-void
.end method

.method public static e()Lcom/tencent/beacon/a/b/j;
    .locals 2

    .line 1
    sget-object v0, Lcom/tencent/beacon/a/b/j;->e:Lcom/tencent/beacon/a/b/j;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lcom/tencent/beacon/a/b/j;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lcom/tencent/beacon/a/b/j;->e:Lcom/tencent/beacon/a/b/j;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lcom/tencent/beacon/a/b/j;

    invoke-direct {v1}, Lcom/tencent/beacon/a/b/j;-><init>()V

    sput-object v1, Lcom/tencent/beacon/a/b/j;->e:Lcom/tencent/beacon/a/b/j;

    .line 5
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 6
    :cond_1
    :goto_0
    sget-object v0, Lcom/tencent/beacon/a/b/j;->e:Lcom/tencent/beacon/a/b/j;

    return-object v0
.end method


# virtual methods
.method b()Ljava/lang/String;
    .locals 1

    const-string v0, "00400014144"

    return-object v0
.end method

.method c()Ljava/lang/String;
    .locals 1

    const-string v0, "6478159937"

    return-object v0
.end method
