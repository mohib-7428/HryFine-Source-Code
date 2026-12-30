.class Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;
.super Ljava/lang/Object;
.source "ShowPressedFunction.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;


# direct methods
.method constructor <init>(Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;->this$1:Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 160
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;->this$1:Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$102(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 161
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;->this$1:Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;

    iget-object v0, v0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    return-void
.end method
