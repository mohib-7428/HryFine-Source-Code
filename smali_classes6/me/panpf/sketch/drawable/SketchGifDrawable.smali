.class public interface abstract Lme/panpf/sketch/drawable/SketchGifDrawable;
.super Ljava/lang/Object;
.source "SketchGifDrawable.java"

# interfaces
.implements Lme/panpf/sketch/drawable/SketchDrawable;
.implements Landroid/graphics/drawable/Animatable;
.implements Landroid/widget/MediaController$MediaPlayerControl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;
    }
.end annotation


# virtual methods
.method public abstract addAnimationListener(Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)V
.end method

.method public abstract followPageVisible(ZZ)V
.end method

.method public abstract getAllocationByteCount()J
.end method

.method public abstract getComment()Ljava/lang/String;
.end method

.method public abstract getCurrentFrame()Landroid/graphics/Bitmap;
.end method

.method public abstract getCurrentFrameIndex()I
.end method

.method public abstract getCurrentLoop()I
.end method

.method public abstract getFrameByteCount()I
.end method

.method public abstract getFrameDuration(I)I
.end method

.method public abstract getInputSourceByteCount()J
.end method

.method public abstract getLoopCount()I
.end method

.method public abstract getMetadataAllocationByteCount()J
.end method

.method public abstract getNumberOfFrames()I
.end method

.method public abstract getPaint()Landroid/graphics/Paint;
.end method

.method public abstract getPixel(II)I
.end method

.method public abstract getPixels([I)V
.end method

.method public abstract isAnimationCompleted()Z
.end method

.method public abstract isRecycled()Z
.end method

.method public abstract recycle()V
.end method

.method public abstract removeAnimationListener(Lme/panpf/sketch/drawable/SketchGifDrawable$AnimationListener;)Z
.end method

.method public abstract reset()V
.end method

.method public abstract seekToFrame(I)V
.end method

.method public abstract seekToFrameAndGet(I)Landroid/graphics/Bitmap;
.end method

.method public abstract seekToPositionAndGet(I)Landroid/graphics/Bitmap;
.end method

.method public abstract setLoopCount(I)V
.end method

.method public abstract setSpeed(F)V
.end method
