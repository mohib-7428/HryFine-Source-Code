.class public Lme/panpf/sketch/display/DefaultImageDisplayer;
.super Ljava/lang/Object;
.source "DefaultImageDisplayer.java"

# interfaces
.implements Lme/panpf/sketch/display/ImageDisplayer;


# static fields
.field private static final KEY:Ljava/lang/String; = "DefaultImageDisplayer"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public display(Lme/panpf/sketch/SketchView;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    if-nez p2, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-interface {p1}, Lme/panpf/sketch/SketchView;->clearAnimation()V

    .line 39
    invoke-interface {p1, p2}, Lme/panpf/sketch/SketchView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public getDuration()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isAlwaysUse()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 55
    const-string v0, "DefaultImageDisplayer"

    return-object v0
.end method
