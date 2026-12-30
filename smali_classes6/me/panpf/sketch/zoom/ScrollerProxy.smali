.class public abstract Lme/panpf/sketch/zoom/ScrollerProxy;
.super Ljava/lang/Object;
.source "ScrollerProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/ScrollerProxy$PreGingerScroller;,
        Lme/panpf/sketch/zoom/ScrollerProxy$IcsScroller;,
        Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getScroller(Landroid/content/Context;)Lme/panpf/sketch/zoom/ScrollerProxy;
    .locals 1

    .line 31
    new-instance v0, Lme/panpf/sketch/zoom/ScrollerProxy$IcsScroller;

    invoke-direct {v0, p0}, Lme/panpf/sketch/zoom/ScrollerProxy$IcsScroller;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public abstract computeScrollOffset()Z
.end method

.method public abstract fling(IIIIIIIIII)V
.end method

.method public abstract forceFinished(Z)V
.end method

.method public abstract getCurrX()I
.end method

.method public abstract getCurrY()I
.end method

.method public abstract isFinished()Z
.end method
