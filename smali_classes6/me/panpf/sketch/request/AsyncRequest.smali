.class abstract Lme/panpf/sketch/request/AsyncRequest;
.super Lme/panpf/sketch/request/BaseRequest;
.source "AsyncRequest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/AsyncRequest$RunStatus;
    }
.end annotation


# instance fields
.field private runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

.field private sync:Z


# direct methods
.method constructor <init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2, p3, p4}, Lme/panpf/sketch/request/BaseRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;)V

    return-void
.end method

.method private executeDispatch()V
    .locals 1

    .line 62
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->START_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/AsyncRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 63
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runDispatch()V

    return-void
.end method

.method private executeDownload()V
    .locals 1

    .line 79
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->START_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/AsyncRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 80
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runDownload()V

    return-void
.end method

.method private executeLoad()V
    .locals 1

    .line 96
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->START_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/request/AsyncRequest;->setStatus(Lme/panpf/sketch/request/BaseRequest$Status;)V

    .line 97
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runLoad()V

    return-void
.end method


# virtual methods
.method public isSync()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lme/panpf/sketch/request/AsyncRequest;->sync:Z

    return v0
.end method

.method postRunCanceled()V
    .locals 0

    .line 118
    invoke-static {p0}, Lme/panpf/sketch/request/CallbackHandler;->postRunCanceled(Lme/panpf/sketch/request/AsyncRequest;)V

    return-void
.end method

.method protected postRunCompleted()V
    .locals 0

    .line 111
    invoke-static {p0}, Lme/panpf/sketch/request/CallbackHandler;->postRunCompleted(Lme/panpf/sketch/request/AsyncRequest;)V

    return-void
.end method

.method protected postRunError()V
    .locals 0

    .line 125
    invoke-static {p0}, Lme/panpf/sketch/request/CallbackHandler;->postRunError(Lme/panpf/sketch/request/AsyncRequest;)V

    return-void
.end method

.method postRunUpdateProgress(II)V
    .locals 0

    .line 132
    invoke-static {p0, p1, p2}, Lme/panpf/sketch/request/CallbackHandler;->postRunUpdateProgress(Lme/panpf/sketch/request/AsyncRequest;II)V

    return-void
.end method

.method public final run()V
    .locals 3

    .line 17
    iget-object v0, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    if-eqz v0, :cond_3

    .line 18
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$1;->$SwitchMap$me$panpf$sketch$request$AsyncRequest$RunStatus:[I

    iget-object v1, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v1}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown runStatus: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v2}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    .line 26
    :cond_0
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeLoad()V

    goto :goto_0

    .line 23
    :cond_1
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeDownload()V

    goto :goto_0

    .line 20
    :cond_2
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeDispatch()V

    :cond_3
    :goto_0
    return-void
.end method

.method protected abstract runCanceledInMainThread()V
.end method

.method protected abstract runCompletedInMainThread()V
.end method

.method protected abstract runDispatch()V
.end method

.method protected abstract runDownload()V
.end method

.method protected abstract runErrorInMainThread()V
.end method

.method protected abstract runLoad()V
.end method

.method protected abstract runUpdateProgressInMainThread(II)V
.end method

.method public setSync(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lme/panpf/sketch/request/AsyncRequest;->sync:Z

    return-void
.end method

.method final submit()V
    .locals 0

    .line 104
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->submitRunDispatch()V

    return-void
.end method

.method protected submitRunDispatch()V
    .locals 1

    .line 53
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DISPATCH:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    iput-object v0, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 54
    iget-boolean v0, p0, Lme/panpf/sketch/request/AsyncRequest;->sync:Z

    if-eqz v0, :cond_0

    .line 55
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeDispatch()V

    goto :goto_0

    .line 57
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getExecutor()Lme/panpf/sketch/request/RequestExecutor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/RequestExecutor;->submitDispatch(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method protected submitRunDownload()V
    .locals 1

    .line 70
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DOWNLOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    iput-object v0, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 71
    iget-boolean v0, p0, Lme/panpf/sketch/request/AsyncRequest;->sync:Z

    if-eqz v0, :cond_0

    .line 72
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeDownload()V

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getExecutor()Lme/panpf/sketch/request/RequestExecutor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/RequestExecutor;->submitDownload(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method protected submitRunLoad()V
    .locals 1

    .line 87
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->LOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    iput-object v0, p0, Lme/panpf/sketch/request/AsyncRequest;->runStatus:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 88
    iget-boolean v0, p0, Lme/panpf/sketch/request/AsyncRequest;->sync:Z

    if-eqz v0, :cond_0

    .line 89
    invoke-direct {p0}, Lme/panpf/sketch/request/AsyncRequest;->executeLoad()V

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getExecutor()Lme/panpf/sketch/request/RequestExecutor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lme/panpf/sketch/request/RequestExecutor;->submitLoad(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
