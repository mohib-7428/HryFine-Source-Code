.class public Lme/panpf/sketch/state/DrawableStateImage;
.super Ljava/lang/Object;
.source "DrawableStateImage.java"

# interfaces
.implements Lme/panpf/sketch/state/StateImage;


# instance fields
.field private originDrawable:Landroid/graphics/drawable/Drawable;

.field private resId:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lme/panpf/sketch/state/DrawableStateImage;->resId:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lme/panpf/sketch/state/DrawableStateImage;->resId:I

    .line 40
    iput-object p1, p0, Lme/panpf/sketch/state/DrawableStateImage;->originDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public getDrawable(Landroid/content/Context;Lme/panpf/sketch/SketchView;Lme/panpf/sketch/request/DisplayOptions;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 50
    iget-object p2, p0, Lme/panpf/sketch/state/DrawableStateImage;->originDrawable:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_0

    .line 51
    iget v0, p0, Lme/panpf/sketch/state/DrawableStateImage;->resId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget v0, p0, Lme/panpf/sketch/state/DrawableStateImage;->resId:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 55
    :cond_0
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShapeSize()Lme/panpf/sketch/request/ShapeSize;

    move-result-object v0

    .line 56
    invoke-virtual {p3}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object p3

    if-nez v0, :cond_1

    if-eqz p3, :cond_2

    :cond_1
    if-eqz p2, :cond_2

    .line 57
    instance-of v1, p2, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_2

    .line 59
    new-instance v1, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, p1, p2, v0, p3}, Lme/panpf/sketch/drawable/SketchShapeBitmapDrawable;-><init>(Landroid/content/Context;Landroid/graphics/drawable/BitmapDrawable;Lme/panpf/sketch/request/ShapeSize;Lme/panpf/sketch/shaper/ImageShaper;)V

    move-object p2, v1

    :cond_2
    return-object p2
.end method

.method public getOriginDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 66
    iget-object v0, p0, Lme/panpf/sketch/state/DrawableStateImage;->originDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getResId()I
    .locals 1

    .line 70
    iget v0, p0, Lme/panpf/sketch/state/DrawableStateImage;->resId:I

    return v0
.end method
