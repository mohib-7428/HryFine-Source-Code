.class public Lme/panpf/sketch/viewfun/ClickRetryFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ClickRetryFunction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;
    }
.end annotation


# instance fields
.field private clickRetryOnDisplayErrorEnabled:Z

.field private clickRetryOnPauseDownloadEnabled:Z

.field private displayError:Z

.field private pauseDownload:Z

.field private redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

.field private view:Lme/panpf/sketch/viewfun/FunctionCallbackView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionCallbackView;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 44
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    return-void
.end method

.method static synthetic access$100(Lme/panpf/sketch/viewfun/ClickRetryFunction;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnPauseDownloadEnabled:Z

    return p0
.end method

.method static synthetic access$200(Lme/panpf/sketch/viewfun/ClickRetryFunction;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->pauseDownload:Z

    return p0
.end method


# virtual methods
.method public isClickRetryOnDisplayErrorEnabled()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnDisplayErrorEnabled:Z

    return v0
.end method

.method public isClickRetryOnPauseDownloadEnabled()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnPauseDownloadEnabled:Z

    return v0
.end method

.method public isClickable()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnDisplayErrorEnabled:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->displayError:Z

    if-nez v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnPauseDownloadEnabled:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->pauseDownload:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onClick(Landroid/view/View;)Z
    .locals 1

    .line 81
    invoke-virtual {p0}, Lme/panpf/sketch/viewfun/ClickRetryFunction;->isClickable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 82
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    if-nez p1, :cond_0

    .line 83
    new-instance p1, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lme/panpf/sketch/viewfun/ClickRetryFunction$RetryOnPauseDownloadRedisplayListener;-><init>(Lme/panpf/sketch/viewfun/ClickRetryFunction;Lme/panpf/sketch/viewfun/ClickRetryFunction$1;)V

    iput-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    .line 86
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->redisplay(Lme/panpf/sketch/request/RedisplayListener;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z
    .locals 2

    .line 68
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->pauseDownload:Z

    .line 70
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->updateClickable()V

    return v1
.end method

.method public onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z
    .locals 2

    .line 60
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->displayError:Z

    .line 62
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->updateClickable()V

    return v1
.end method

.method public onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 1

    const/4 p1, 0x0

    .line 50
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->displayError:Z

    .line 51
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->pauseDownload:Z

    .line 53
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->view:Lme/panpf/sketch/viewfun/FunctionCallbackView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionCallbackView;->updateClickable()V

    return p1
.end method

.method public setClickRetryOnDisplayErrorEnabled(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnDisplayErrorEnabled:Z

    return-void
.end method

.method public setClickRetryOnPauseDownloadEnabled(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ClickRetryFunction;->clickRetryOnPauseDownloadEnabled:Z

    return-void
.end method
