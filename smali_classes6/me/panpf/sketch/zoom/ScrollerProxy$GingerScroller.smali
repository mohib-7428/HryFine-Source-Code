.class public Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;
.super Lme/panpf/sketch/zoom/ScrollerProxy;
.source "ScrollerProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/ScrollerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GingerScroller"
.end annotation


# instance fields
.field private mFirstScroll:Z

.field protected final mScroller:Landroid/widget/OverScroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScrollerProxy;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mFirstScroll:Z

    .line 59
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    return-void
.end method


# virtual methods
.method public computeScrollOffset()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mFirstScroll:Z

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mFirstScroll:Z

    .line 70
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    return v0
.end method

.method public fling(IIIIIIIIII)V
    .locals 12

    move-object v0, p0

    .line 76
    iget-object v1, v0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    return-void
.end method

.method public forceFinished(Z)V
    .locals 1

    .line 81
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0, p1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    return-void
.end method

.method public getCurrX()I
    .locals 1

    .line 91
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v0

    return v0
.end method

.method public getCurrY()I
    .locals 1

    .line 96
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .locals 1

    .line 86
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollerProxy$GingerScroller;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    return v0
.end method
