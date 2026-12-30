.class public Lme/panpf/sketch/state/OldStateImage;
.super Ljava/lang/Object;
.source "OldStateImage.java"

# interfaces
.implements Lme/panpf/sketch/state/StateImage;


# instance fields
.field private whenEmptyImage:Lme/panpf/sketch/state/StateImage;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/state/StateImage;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lme/panpf/sketch/state/OldStateImage;->whenEmptyImage:Lme/panpf/sketch/state/StateImage;

    return-void
.end method


# virtual methods
.method public getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 52
    invoke-interface {p2}, Lme/panpf/sketch/SketchView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    instance-of v1, v0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-eqz v1, :cond_0

    .line 55
    check-cast v0, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchLoadingDrawable;->getWrappedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_3

    .line 59
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v1

    .line 60
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v2

    if-nez v1, :cond_1

    if-eqz v2, :cond_3

    .line 62
    :cond_1
    instance-of v3, v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    if-eqz v3, :cond_2

    .line 63
    new-instance v3, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    check-cast v0, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    invoke-virtual {v0}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;->getBitmapDrawable()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-direct {v3, p1, v0, v1, v2}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    :goto_0
    move-object v0, v3

    goto :goto_1

    .line 64
    :cond_2
    instance-of v3, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v3, :cond_3

    .line 65
    new-instance v3, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, p1, v0, v1, v2}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v0, :cond_4

    .line 70
    iget-object v1, p0, Lme/panpf/sketch/state/OldStateImage;->whenEmptyImage:Lme/panpf/sketch/state/StateImage;

    if-eqz v1, :cond_4

    .line 71
    invoke-interface {v1, p1, p2, p3}, Lme/panpf/sketch/state/StateImage;->getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_4
    return-object v0
.end method
