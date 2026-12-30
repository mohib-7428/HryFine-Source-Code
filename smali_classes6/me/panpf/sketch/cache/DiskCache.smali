.class public interface abstract Lme/panpf/sketch/cache/DiskCache;
.super Ljava/lang/Object;
.source "DiskCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/cache/DiskCache$Editor;,
        Lme/panpf/sketch/cache/DiskCache$Entry;
    }
.end annotation


# static fields
.field public static final DISK_CACHE_DIR_NAME:Ljava/lang/String; = "sketch"

.field public static final DISK_CACHE_MAX_SIZE:I = 0x6400000

.field public static final DISK_CACHE_RESERVED_SPACE_SIZE:I = 0xc800000


# virtual methods
.method public abstract clear()V
.end method

.method public abstract close()V
.end method

.method public abstract edit(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Editor;
.end method

.method public abstract exist(Ljava/lang/String;)Z
.end method

.method public abstract get(Ljava/lang/String;)Lme/panpf/sketch/cache/DiskCache$Entry;
.end method

.method public abstract getCacheDir()Ljava/io/File;
.end method

.method public abstract getEditLock(Ljava/lang/String;)Ljava/util/concurrent/locks/ReentrantLock;
.end method

.method public abstract getMaxSize()J
.end method

.method public abstract getSize()J
.end method

.method public abstract isClosed()Z
.end method

.method public abstract isDisabled()Z
.end method

.method public abstract keyEncode(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract setDisabled(Z)V
.end method
