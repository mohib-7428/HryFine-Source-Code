.class public interface abstract Lme/panpf/sketch/cache/DiskCache$Editor;
.super Ljava/lang/Object;
.source "DiskCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/DiskCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Editor"
.end annotation


# virtual methods
.method public abstract abort()V
.end method

.method public abstract commit()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation
.end method

.method public abstract newOutputStream()Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
