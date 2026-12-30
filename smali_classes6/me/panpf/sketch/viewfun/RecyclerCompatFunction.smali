.class public Lme/panpf/sketch/viewfun/RecyclerCompatFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "RecyclerCompatFunction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/viewfun/RecyclerCompatFunction$RecyclerRedisplayListener;
    }
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "RecyclerCompatFunction"


# instance fields
.field private isSetImage:Z

.field private redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

.field private sketchView:Lme/panpf/sketch/SketchView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/SketchView;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    .line 41
    iput-object p1, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->sketchView:Lme/panpf/sketch/SketchView;

    return-void
.end method


# virtual methods
.method public onAttachedToWindow()V
    .locals 2

    .line 46
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->isSetImage:Z

    if-eqz v0, :cond_0

    return-void

    .line 50
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    if-nez v0, :cond_1

    .line 51
    new-instance v0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction$RecyclerRedisplayListener;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lme/panpf/sketch/viewfun/RecyclerCompatFunction$RecyclerRedisplayListener;-><init>(Lme/panpf/sketch/viewfun/RecyclerCompatFunction$1;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    .line 53
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->sketchView:Lme/panpf/sketch/SketchView;

    iget-object v1, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->redisplayListener:Lme/panpf/sketch/request/RedisplayListener;

    invoke-interface {v0, v1}, Lme/panpf/sketch/SketchView;->redisplay(Lme/panpf/sketch/request/RedisplayListener;)Z

    return-void
.end method

.method public onDetachedFromWindow()Z
    .locals 1

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->isSetImage:Z

    return v0
.end method

.method public onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 0

    const/4 p1, 0x1

    .line 58
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/RecyclerCompatFunction;->isSetImage:Z

    const/4 p1, 0x0

    return p1
.end method
