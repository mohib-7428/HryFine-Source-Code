.class public interface abstract Lme/panpf/sketch/zoom/block/BlockExecutor$Callback;
.super Ljava/lang/Object;
.source "BlockExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/zoom/block/BlockExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract getContext()Landroid/content/Context;
.end method

.method public abstract onDecodeCompleted(Lme/panpf/sketch/zoom/block/Block;Landroid/graphics/Bitmap;I)V
.end method

.method public abstract onDecodeError(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/DecodeHandler$DecodeErrorException;)V
.end method

.method public abstract onInitCompleted(Ljava/lang/String;Lme/panpf/sketch/zoom/block/ImageRegionDecoder;)V
.end method

.method public abstract onInitError(Ljava/lang/String;Ljava/lang/Exception;)V
.end method
