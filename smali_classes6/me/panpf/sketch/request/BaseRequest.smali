.class public abstract Lme/panpf/sketch/request/BaseRequest;
.super Ljava/lang/Object;
.source "BaseRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/BaseRequest$Status;
    }
.end annotation


# instance fields
.field private cancelCause:Lme/panpf/sketch/request/CancelCause;

.field private diskCacheKey:Ljava/lang/String;

.field private errorCause:Lme/panpf/sketch/request/ErrorCause;

.field private key:Ljava/lang/String;

.field private logName:Ljava/lang/String;

.field private sketch:Lme/panpf/sketch/Sketch;

.field private status:Lme/panpf/sketch/request/BaseRequest$Status;

.field private uri:Ljava/lang/String;

.field private uriModel:Lme/panpf/sketch/uri/UriModel;


# direct methods
.method constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, "Request"

    iput-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->logName:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lme/panpf/sketch/request/BaseRequest;->sketch:Lme/panpf/sketch/Sketch;

    .line 41
    iput-object p2, p0, Lme/panpf/sketch/request/BaseRequest;->uri:Ljava/lang/String;

    .line 42
    iput-object p3, p0, Lme/panpf/sketch/request/BaseRequest;->uriModel:Lme/panpf/sketch/uri/UriModel;

    .line 43
    iput-object p4, p0, Lme/panpf/sketch/request/BaseRequest;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public cancel(Lme/panpf/sketch/request/CancelCause;)Z
    .locals 1

    .line 145
    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 146
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/BaseRequest;->doCancel(Lme/panpf/sketch/request/CancelCause;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected doCancel(Lme/panpf/sketch/request/CancelCause;)V
    .locals 0

    .line 135
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/BaseRequest;->setCancelCause(Lme/panpf/sketch/request/CancelCause;)V

    .line 136
    sget-object p1, Lme/panpf/sketch/request/BaseRequest$Status;->CANCELED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/BaseRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    return-void
.end method

.method protected doError(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 130
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/BaseRequest;->setErrorCause(Lme/panpf/sketch/request/ErrorCause;)V

    .line 131
    sget-object p1, Lme/panpf/sketch/request/BaseRequest$Status;->FAILED:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/BaseRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    return-void
.end method

.method public getCancelCause()Lme/panpf/sketch/request/CancelCause;
    .locals 1

    .line 109
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->cancelCause:Lme/panpf/sketch/request/CancelCause;

    return-object v0
.end method

.method public getConfiguration()Lme/panpf/sketch/Configuration;
    .locals 1

    .line 55
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 51
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->sketch:Lme/panpf/sketch/Sketch;

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getDiskCacheKey()Ljava/lang/String;
    .locals 2

    .line 71
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->diskCacheKey:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->uriModel:Lme/panpf/sketch/uri/UriModel;

    iget-object v1, p0, Lme/panpf/sketch/request/BaseRequest;->uri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lme/panpf/sketch/uri/UriModel;->getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->diskCacheKey:Ljava/lang/String;

    .line 74
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->diskCacheKey:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorCause()Lme/panpf/sketch/request/ErrorCause;
    .locals 1

    .line 95
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getLogName()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->logName:Ljava/lang/String;

    return-object v0
.end method

.method public getSketch()Lme/panpf/sketch/Sketch;
    .locals 1

    .line 47
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->sketch:Lme/panpf/sketch/Sketch;

    return-object v0
.end method

.method public getStatus()Lme/panpf/sketch/request/BaseRequest$Status;
    .locals 1

    .line 87
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    return-object v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    .line 154
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public getUriModel()Lme/panpf/sketch/uri/UriModel;
    .locals 1

    .line 63
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->uriModel:Lme/panpf/sketch/uri/UriModel;

    return-object v0
.end method

.method public isCanceled()Z
    .locals 2

    .line 126
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    sget-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->CANCELED:Lme/panpf/sketch/request/BaseRequest$Status;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isFinished()Z
    .locals 2

    .line 122
    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    if-eqz v0, :cond_1

    sget-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    sget-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->CANCELED:Lme/panpf/sketch/request/BaseRequest$Status;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    sget-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->FAILED:Lme/panpf/sketch/request/BaseRequest$Status;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected setCancelCause(Lme/panpf/sketch/request/CancelCause;)V
    .locals 3

    .line 113
    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 114
    iput-object p1, p0, Lme/panpf/sketch/request/BaseRequest;->cancelCause:Lme/panpf/sketch/request/CancelCause;

    const v0, 0x10002

    .line 115
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lme/panpf/sketch/request/CancelCause;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Request cancel. %s. %s. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void
.end method

.method protected setErrorCause(Lme/panpf/sketch/request/ErrorCause;)V
    .locals 3

    .line 100
    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    iput-object p1, p0, Lme/panpf/sketch/request/BaseRequest;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    const v0, 0x10002

    .line 102
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getLogName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lme/panpf/sketch/request/ErrorCause;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lme/panpf/sketch/request/BaseRequest;->getKey()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Request error. %s. %s. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void
.end method

.method setLogName(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lme/panpf/sketch/request/BaseRequest;->logName:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lme/panpf/sketch/request/BaseRequest;->status:Lme/panpf/sketch/request/BaseRequest$Status;

    return-void
.end method
