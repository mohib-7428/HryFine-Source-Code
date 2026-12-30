.class public Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;
.super Ljava/lang/Object;
.source "LruDiskCache.java"

# interfaces
.implements Lme/panpf/sketch/cache/DiskCache$Editor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/cache/LruDiskCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LruDiskCacheEditor"
.end annotation


# instance fields
.field private diskEditor:Lme/panpf/sketch/util/DiskLruCache$Editor;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/util/DiskLruCache$Editor;)V
    .locals 0

    .line 406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 407
    iput-object p1, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;->diskEditor:Lme/panpf/sketch/util/DiskLruCache$Editor;

    return-void
.end method


# virtual methods
.method public abort()V
    .locals 1

    .line 423
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;->diskEditor:Lme/panpf/sketch/util/DiskLruCache$Editor;

    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache$Editor;->abort()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    .line 425
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public commit()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;->diskEditor:Lme/panpf/sketch/util/DiskLruCache$Editor;

    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache$Editor;->commit()V

    return-void
.end method

.method public newOutputStream()Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    iget-object v0, p0, Lme/panpf/sketch/cache/LruDiskCache$LruDiskCacheEditor;->diskEditor:Lme/panpf/sketch/util/DiskLruCache$Editor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->newOutputStream(I)Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method
