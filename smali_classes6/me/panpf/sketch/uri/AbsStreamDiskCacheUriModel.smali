.class public abstract Lme/panpf/sketch/uri/AbsStreamDiskCacheUriModel;
.super Lme/panpf/sketch/uri/AbsDiskCacheUriModel;
.source "AbsStreamDiskCacheUriModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lme/panpf/sketch/uri/AbsDiskCacheUriModel<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lme/panpf/sketch/uri/AbsDiskCacheUriModel;-><init>()V

    return-void
.end method


# virtual methods
.method protected final closeContent(Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    return-void
.end method

.method protected bridge synthetic closeContent(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 27
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/AbsStreamDiskCacheUriModel;->closeContent(Ljava/io/InputStream;Landroid/content/Context;)V

    return-void
.end method

.method protected final outContent(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 31
    new-array v0, v0, [B

    .line 34
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 38
    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0
.end method

.method protected bridge synthetic outContent(Ljava/lang/Object;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/AbsStreamDiskCacheUriModel;->outContent(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method
