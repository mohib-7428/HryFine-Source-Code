.class Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ShowPressedFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/ShowPressedFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PressedStatusManager"
.end annotation


# instance fields
.field private runnable:Ljava/lang/Runnable;

.field final synthetic this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/viewfun/ShowPressedFunction;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 157
    new-instance p1, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;

    invoke-direct {p1, p0}, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager$1;-><init>(Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;)V

    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->runnable:Ljava/lang/Runnable;

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/viewfun/ShowPressedFunction;Lme/panpf/sketch/viewfun/ShowPressedFunction$1;)V
    .locals 0

    .line 155
    invoke-direct {p0, p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;-><init>(Lme/panpf/sketch/viewfun/ShowPressedFunction;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 167
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$102(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 168
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {p1, v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$302(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 169
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;

    move-result-object p1

    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->runnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 1

    .line 175
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onShowPress(Landroid/view/MotionEvent;)V

    .line 177
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$102(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 178
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {p1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 183
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$302(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 185
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$100(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 186
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {v0, v1}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$102(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z

    .line 187
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    .line 189
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->this$0:Lme/panpf/sketch/viewfun/ShowPressedFunction;

    invoke-static {v0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;->runnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 191
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
