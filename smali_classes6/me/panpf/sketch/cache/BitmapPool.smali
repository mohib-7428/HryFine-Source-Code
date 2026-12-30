.class public interface abstract Lme/panpf/sketch/cache/BitmapPool;
.super Ljava/lang/Object;
.source "BitmapPool.java"


# virtual methods
.method public abstract clear()V
.end method

.method public abstract close()V
.end method

.method public abstract get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
.end method

.method public abstract getDirty(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
.end method

.method public abstract getMaxSize()I
.end method

.method public abstract getOrMake(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
.end method

.method public abstract getSize()I
.end method

.method public abstract isClosed()Z
.end method

.method public abstract isDisabled()Z
.end method

.method public abstract put(Landroid/graphics/Bitmap;)Z
.end method

.method public abstract setDisabled(Z)V
.end method

.method public abstract setSizeMultiplier(F)V
.end method

.method public abstract trimMemory(I)V
.end method
