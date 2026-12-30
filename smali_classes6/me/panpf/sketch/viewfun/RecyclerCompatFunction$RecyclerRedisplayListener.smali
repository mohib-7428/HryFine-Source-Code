.class Lme/panpf/sketch/viewfun/RecyclerCompatFunction$RecyclerRedisplayListener;
.super Ljava/lang/Object;
.source "RecyclerCompatFunction.java"

# interfaces
.implements Lme/panpf/sketch/request/RedisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/RecyclerCompatFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecyclerRedisplayListener"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/viewfun/RecyclerCompatFunction$1;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction$RecyclerRedisplayListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreCommit(Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 1

    const p2, 0x10002

    .line 72
    invoke-static {p2}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 73
    const-string p2, "restore image on attached to window. %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "RecyclerCompatFunction"

    invoke-static {v0, p2, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void
.end method
