.class public Lme/panpf/sketch/request/CallbackHandler;
.super Ljava/lang/Object;
.source "CallbackHandler.java"


# static fields
.field private static final PARAM_CANCELED_CAUSE:Ljava/lang/String; = "canceledCause"

.field private static final PARAM_FAILED_CAUSE:Ljava/lang/String; = "failedCause"

.field private static final WHAT_CALLBACK_CANCELED:I = 0xabe3

.field private static final WHAT_CALLBACK_FAILED:I = 0xabe2

.field private static final WHAT_CALLBACK_STARTED:I = 0xabe1

.field private static final WHAT_RUN_CANCELED:I = 0x80eb

.field private static final WHAT_RUN_COMPLETED:I = 0x80e9

.field private static final WHAT_RUN_FAILED:I = 0x80ea

.field private static final WHAT_RUN_UPDATE_PROGRESS:I = 0x80ec

.field private static final handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lme/panpf/sketch/request/CallbackHandler$1;

    invoke-direct {v2}, Lme/panpf/sketch/request/CallbackHandler$1;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    sput-object v0, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static postCallbackCanceled(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/CancelCause;Z)V
    .locals 1

    if-eqz p0, :cond_2

    if-nez p2, :cond_1

    .line 152
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    sget-object p2, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v0, 0xabe3

    invoke-virtual {p2, v0, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 157
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 158
    const-string v0, "canceledCause"

    invoke-virtual {p1}, Lme/panpf/sketch/request/CancelCause;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 161
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 153
    :cond_1
    :goto_0
    invoke-interface {p0, p1}, Lme/panpf/sketch/request/Listener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    :cond_2
    :goto_1
    return-void
.end method

.method static postCallbackError(Lme/panpf/sketch/request/Listener;Lme/panpf/sketch/request/ErrorCause;Z)V
    .locals 1

    if-eqz p0, :cond_2

    if-nez p2, :cond_1

    .line 136
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    sget-object p2, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v0, 0xabe2

    invoke-virtual {p2, v0, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 141
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 142
    const-string v0, "failedCause"

    invoke-virtual {p1}, Lme/panpf/sketch/request/ErrorCause;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 145
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 137
    :cond_1
    :goto_0
    invoke-interface {p0, p1}, Lme/panpf/sketch/request/Listener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    :cond_2
    :goto_1
    return-void
.end method

.method static postCallbackStarted(Lme/panpf/sketch/request/Listener;Z)V
    .locals 1

    if-eqz p0, :cond_2

    if-nez p1, :cond_1

    .line 126
    invoke-static {}, Lme/panpf/sketch/util/SketchUtils;->isMainThread()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    sget-object p1, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v0, 0xabe1

    invoke-virtual {p1, v0, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 127
    :cond_1
    :goto_0
    invoke-interface {p0}, Lme/panpf/sketch/request/Listener;->onStarted()V

    :cond_2
    :goto_1
    return-void
.end method

.method static postRunCanceled(Lme/panpf/sketch/request/AsyncRequest;)V
    .locals 2

    .line 95
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->isSync()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runCanceledInMainThread()V

    goto :goto_0

    .line 98
    :cond_0
    sget-object v0, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v1, 0x80eb

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method

.method static postRunCompleted(Lme/panpf/sketch/request/AsyncRequest;)V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->isSync()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runCompletedInMainThread()V

    goto :goto_0

    .line 87
    :cond_0
    sget-object v0, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v1, 0x80e9

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method

.method static postRunError(Lme/panpf/sketch/request/AsyncRequest;)V
    .locals 2

    .line 106
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->isSync()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->runErrorInMainThread()V

    goto :goto_0

    .line 109
    :cond_0
    sget-object v0, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v1, 0x80ea

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method

.method static postRunUpdateProgress(Lme/panpf/sketch/request/AsyncRequest;II)V
    .locals 2

    .line 117
    invoke-virtual {p0}, Lme/panpf/sketch/request/AsyncRequest;->isSync()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/request/AsyncRequest;->runUpdateProgressInMainThread(II)V

    goto :goto_0

    .line 120
    :cond_0
    sget-object v0, Lme/panpf/sketch/request/CallbackHandler;->handler:Landroid/os/Handler;

    const v1, 0x80ec

    invoke-virtual {v0, v1, p1, p2, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method
