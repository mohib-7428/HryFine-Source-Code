.class final Lme/panpf/sketch/request/CallbackHandler$1;
.super Ljava/lang/Object;
.source "CallbackHandler.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/CallbackHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 47
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 68
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/request/Listener;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "canceledCause"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/request/CancelCause;->valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/CancelCause;

    move-result-object p1

    invoke-interface {v0, p1}, Lme/panpf/sketch/request/Listener;->onCanceled(Lme/panpf/sketch/request/CancelCause;)V

    goto :goto_0

    .line 65
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/request/Listener;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "failedCause"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/request/ErrorCause;->valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/ErrorCause;

    move-result-object p1

    invoke-interface {v0, p1}, Lme/panpf/sketch/request/Listener;->onError(Lme/panpf/sketch/request/ErrorCause;)V

    goto :goto_0

    .line 62
    :pswitch_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lme/panpf/sketch/request/Listener;

    invoke-interface {p1}, Lme/panpf/sketch/request/Listener;->onStarted()V

    goto :goto_0

    .line 55
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lme/panpf/sketch/request/AsyncRequest;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v1, p1}, Lme/panpf/sketch/request/AsyncRequest;->runUpdateProgressInMainThread(II)V

    goto :goto_0

    .line 52
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lme/panpf/sketch/request/AsyncRequest;

    invoke-virtual {p1}, Lme/panpf/sketch/request/AsyncRequest;->runCanceledInMainThread()V

    goto :goto_0

    .line 58
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lme/panpf/sketch/request/AsyncRequest;

    invoke-virtual {p1}, Lme/panpf/sketch/request/AsyncRequest;->runErrorInMainThread()V

    goto :goto_0

    .line 49
    :pswitch_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lme/panpf/sketch/request/AsyncRequest;

    invoke-virtual {p1}, Lme/panpf/sketch/request/AsyncRequest;->runCompletedInMainThread()V

    :goto_0
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x80e9
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xabe1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
