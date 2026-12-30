.class public Lme/panpf/sketch/request/ViewInfo;
.super Ljava/lang/Object;
.source "ViewInfo.java"


# instance fields
.field private fixedSize:Lme/panpf/sketch/request/FixedSize;

.field private scaleType:Landroid/widget/ImageView$ScaleType;

.field private useSmallerThumbnails:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/request/ViewInfo;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/ViewInfo;->copy(Lme/panpf/sketch/request/ViewInfo;)V

    return-void
.end method


# virtual methods
.method public copy(Lme/panpf/sketch/request/ViewInfo;)V
    .locals 1

    .line 38
    iget-object v0, p1, Lme/panpf/sketch/request/ViewInfo;->scaleType:Landroid/widget/ImageView$ScaleType;

    iput-object v0, p0, Lme/panpf/sketch/request/ViewInfo;->scaleType:Landroid/widget/ImageView$ScaleType;

    .line 39
    iget-object v0, p1, Lme/panpf/sketch/request/ViewInfo;->fixedSize:Lme/panpf/sketch/request/FixedSize;

    iput-object v0, p0, Lme/panpf/sketch/request/ViewInfo;->fixedSize:Lme/panpf/sketch/request/FixedSize;

    .line 40
    iget-boolean p1, p1, Lme/panpf/sketch/request/ViewInfo;->useSmallerThumbnails:Z

    iput-boolean p1, p0, Lme/panpf/sketch/request/ViewInfo;->useSmallerThumbnails:Z

    return-void
.end method

.method public getFixedSize()Lme/panpf/sketch/request/FixedSize;
    .locals 1

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/request/ViewInfo;->fixedSize:Lme/panpf/sketch/request/FixedSize;

    return-object v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/request/ViewInfo;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public isUseSmallerThumbnails()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lme/panpf/sketch/request/ViewInfo;->useSmallerThumbnails:Z

    return v0
.end method

.method public reset(Lme/panpf/sketch/SketchView;Lme/panpf/sketch/Sketch;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 45
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    iput-object v0, p0, Lme/panpf/sketch/request/ViewInfo;->scaleType:Landroid/widget/ImageView$ScaleType;

    .line 46
    invoke-virtual {p2}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p2

    invoke-virtual {p2}, Lme/panpf/sketch/Configuration;->getSizeCalculator()Lme/panpf/sketch/decode/ImageSizeCalculator;

    move-result-object p2

    invoke-virtual {p2, p1}, Lme/panpf/sketch/decode/ImageSizeCalculator;->calculateImageFixedSize(Lme/panpf/sketch/SketchView;)Lme/panpf/sketch/request/FixedSize;

    move-result-object p2

    iput-object p2, p0, Lme/panpf/sketch/request/ViewInfo;->fixedSize:Lme/panpf/sketch/request/FixedSize;

    .line 47
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->isUseSmallerThumbnails()Z

    move-result p1

    iput-boolean p1, p0, Lme/panpf/sketch/request/ViewInfo;->useSmallerThumbnails:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lme/panpf/sketch/request/ViewInfo;->scaleType:Landroid/widget/ImageView$ScaleType;

    .line 50
    iput-object p1, p0, Lme/panpf/sketch/request/ViewInfo;->fixedSize:Lme/panpf/sketch/request/FixedSize;

    const/4 p1, 0x0

    .line 51
    iput-boolean p1, p0, Lme/panpf/sketch/request/ViewInfo;->useSmallerThumbnails:Z

    :goto_0
    return-void
.end method
