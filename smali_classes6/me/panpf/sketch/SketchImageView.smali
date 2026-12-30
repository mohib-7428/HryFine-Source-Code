.class public Lme/panpf/sketch/SketchImageView;
.super Lme/panpf/sketch/viewfun/FunctionPropertyView;
.source "SketchImageView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lme/panpf/sketch/viewfun/FunctionPropertyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public displayAssetImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lme/panpf/sketch/Sketch;->displayFromAsset(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->commit()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object p1

    return-object p1
.end method

.method public displayContentImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lme/panpf/sketch/Sketch;->displayFromContent(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->commit()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object p1

    return-object p1
.end method

.method public displayImage(Ljava/lang/String;)Lme/panpf/sketch/request/DisplayRequest;
    .locals 1

    .line 51
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lme/panpf/sketch/Sketch;->display(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->commit()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object p1

    return-object p1
.end method

.method public displayResourceImage(I)Lme/panpf/sketch/request/DisplayRequest;
    .locals 1

    .line 57
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lme/panpf/sketch/Sketch;->displayFromResource(ILme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->commit()Lme/panpf/sketch/request/DisplayRequest;

    move-result-object p1

    return-object p1
.end method

.method public getOptionsKey()Ljava/lang/String;
    .locals 1

    .line 96
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->makeKey()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 100
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->makeKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public redisplay(Lme/panpf/sketch/request/RedisplayListener;)Z
    .locals 3

    .line 74
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-eqz p1, :cond_1

    .line 80
    iget-object v1, v0, Lme/panpf/sketch/request/DisplayCache;->uri:Ljava/lang/String;

    iget-object v2, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    invoke-interface {p1, v1, v2}, Lme/panpf/sketch/request/RedisplayListener;->onPreCommit(Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;)V

    .line 82
    :cond_1
    invoke-virtual {p0}, Lme/panpf/sketch/SketchImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p1

    iget-object v1, v0, Lme/panpf/sketch/request/DisplayCache;->uri:Ljava/lang/String;

    .line 83
    invoke-virtual {p1, v1, p0}, Lme/panpf/sketch/Sketch;->display(Ljava/lang/String;Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    iget-object v0, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    .line 84
    invoke-virtual {p1, v0}, Lme/panpf/sketch/request/DisplayHelper;->options(Lme/panpf/sketch/request/DisplayOptions;)Lme/panpf/sketch/request/DisplayHelper;

    move-result-object p1

    .line 85
    invoke-virtual {p1}, Lme/panpf/sketch/request/DisplayHelper;->commit()Lme/panpf/sketch/request/DisplayRequest;

    const/4 p1, 0x1

    return p1
.end method
