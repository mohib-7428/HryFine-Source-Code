.class Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;
.super Ljava/lang/Object;
.source "SketchGifDrawableImpl.java"

# interfaces
.implements Lpl/droidsonroids/gif/AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/panpf/sketch/drawable/SketchGifDrawableImpl;->addAnimationListener(Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

.field final synthetic val$listener:Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;


# direct methods
.method constructor <init>(Lme/panpf/sketch/drawable/SketchGifDrawableImpl;Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;->this$0:Lme/panpf/sketch/drawable/SketchGifDrawableImpl;

    iput-object p2, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;->val$listener:Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCompleted(I)V
    .locals 1

    .line 240
    iget-object v0, p0, Lme/panpf/sketch/drawable/SketchGifDrawableImpl$1;->val$listener:Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;

    invoke-interface {v0, p1}, Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;->onAnimationCompleted(I)V

    return-void
.end method
