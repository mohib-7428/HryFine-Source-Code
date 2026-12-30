.class public Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetectorCompat;
.super Ljava/lang/Object;
.source "ScaleDragGestureDetectorCompat.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance(Landroid/content/Context;Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;)Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;
    .locals 1

    .line 28
    new-instance v0, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;

    invoke-direct {v0, p0}, Lme/panpf/sketch/zoom/gestures/FroyoScaleDragGestureDetector;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-interface {v0, p1}, Lme/panpf/sketch/zoom/gestures/ScaleDragGestureDetector;->setOnGestureListener(Lme/panpf/sketch/zoom/gestures/OnScaleDragGestureListener;)V

    return-object v0
.end method
