.class public interface abstract Lme/panpf/sketch/cache/recycle/LruPoolStrategy;
.super Ljava/lang/Object;
.source "LruPoolStrategy.java"

# interfaces
.implements Lme/panpf/sketch/Key;


# virtual methods
.method public abstract get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
.end method

.method public abstract getSize(Landroid/graphics/Bitmap;)I
.end method

.method public abstract logBitmap(IILandroid/graphics/Bitmap$Config;)Ljava/lang/String;
.end method

.method public abstract logBitmap(Landroid/graphics/Bitmap;)Ljava/lang/String;
.end method

.method public abstract put(Landroid/graphics/Bitmap;)V
.end method

.method public abstract removeLast()Landroid/graphics/Bitmap;
.end method
