.class Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;
.super Ljava/lang/Object;
.source "ClickRetryFunction.java"

# interfaces
.implements Lme/panpf/sketch/request/RedisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/ClickRetryFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RetryOnPauseDownloadRedisplayListener"
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/viewfun/ClickRetryFunction;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/viewfun/ClickRetryFunction;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;->this$0:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/viewfun/ClickRetryFunction;Lme/panpf/sketch/viewfun/ClickRetryFunction$1;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;-><init>(Lme/panpf/sketch/viewfun/ClickRetryFunction;)V

    return-void
.end method


# virtual methods
.method public onPreCommit(Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;->this$0:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-static {p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->access$100(Lme/panpf/sketch/viewfun/ClickRetryFunction;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;->this$0:Lme/panpf/sketch/viewfun/ClickRetryFunction;

    invoke-static {p1}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->access$200(Lme/panpf/sketch/viewfun/ClickRetryFunction;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 123
    sget-object p1, Lme/panpf/sketch/request/RequestLevel;->NET:Lme/panpf/sketch/request/RequestLevel;

    invoke-virtual {p2, p1}, Lme/panpf/sketch/request/DisplayOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DisplayOptions;

    :cond_0
    return-void
.end method
