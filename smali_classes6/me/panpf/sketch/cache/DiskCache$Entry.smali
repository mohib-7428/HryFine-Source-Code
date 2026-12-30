.class public interface abstract Lme/panpf/sketch/cache/DiskCache$Entry;
.super Ljava/lang/Object;
.source "DiskCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/DiskCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Entry"
.end annotation


# virtual methods
.method public abstract delete()Z
.end method

.method public abstract getFile()Ljava/io/File;
.end method

.method public abstract getKey()Ljava/lang/String;
.end method

.method public abstract newInputStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
