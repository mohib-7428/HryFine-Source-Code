.class Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector$1;
.super Ljava/lang/Object;
.source "FroyoScaleDragGestureDetector.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector$1;->this$0:Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 35
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 37
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector$1;->this$0:Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;

    iget-object v1, v1, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    .line 41
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    .line 40
    invoke-interface {v1, v0, v2, p1}, Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;->onScale(FFF)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    .line 47
    iget-object p1, p0, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector$1;->this$0:Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;

    iget-object p1, p1, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    invoke-interface {p1}, Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;->onScaleBegin()Z

    move-result p1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 52
    iget-object p1, p0, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector$1;->this$0:Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;

    iget-object p1, p1, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;->mListener:Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;

    invoke-interface {p1}, Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;->onScaleEnd()V

    return-void
.end method
