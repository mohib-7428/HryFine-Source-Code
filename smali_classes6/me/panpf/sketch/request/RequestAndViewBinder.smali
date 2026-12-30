.class public Lme/panpf/sketch/request/RequestAndViewBinder;
.super Ljava/lang/Object;
.source "RequestAndViewBinder.java"


# instance fields
.field private displayRequest:Lme/panpf/sketch/request/DisplayRequest;

.field private imageViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lme/panpf/sketch/SketchView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lme/panpf/sketch/SketchView;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lme/panpf/sketch/request/RequestAndViewBinder;->imageViewReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public getView()Lme/panpf/sketch/SketchView;
    .locals 3

    .line 40
    iget-object v0, p0, Lme/panpf/sketch/request/RequestAndViewBinder;->imageViewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/SketchView;

    .line 41
    iget-object v1, p0, Lme/panpf/sketch/request/RequestAndViewBinder;->displayRequest:Lme/panpf/sketch/request/DisplayRequest;

    if-eqz v1, :cond_1

    .line 42
    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->findDisplayRequest(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayRequest;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 43
    iget-object v2, p0, Lme/panpf/sketch/request/RequestAndViewBinder;->displayRequest:Lme/panpf/sketch/request/DisplayRequest;

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method

.method public isBroken()Z
    .locals 1

    .line 54
    invoke-virtual {p0}, Lme/panpf/sketch/request/RequestAndViewBinder;->getView()Lme/panpf/sketch/SketchView;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setDisplayRequest(Lme/panpf/sketch/request/DisplayRequest;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lme/panpf/sketch/request/RequestAndViewBinder;->displayRequest:Lme/panpf/sketch/request/DisplayRequest;

    return-void
.end method
