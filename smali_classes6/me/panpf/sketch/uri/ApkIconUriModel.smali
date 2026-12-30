.class public Lme/panpf/sketch/uri/ApkIconUriModel;
.super Lme/panpf/sketch/uri/AbsBitmapDiskCacheUriModel;
.source "ApkIconUriModel.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "ApkIconUriModel"

.field public static final SCHEME:Ljava/lang/String; = "apk.icon://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lme/panpf/sketch/uri/AbsBitmapDiskCacheUriModel;-><init>()V

    return-void
.end method

.method public static makeUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "apk.icon://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getContent(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 64
    invoke-static {p1}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/Configuration;->getBitmapPool()Lme/panpf/sketch/cache/BitmapPool;

    move-result-object v0

    .line 65
    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/ApkIconUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "ApkIconUriModel"

    invoke-static {p1, v1, v2, v3, v0}, Lme/panpf/sketch/util/SketchUtils;->readApkIcon(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;Lme/panpf/sketch/cache/BitmapPool;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 67
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 68
    :cond_0
    const-string p1, "Apk icon bitmap invalid. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 69
    invoke-static {v3, p1}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance p2, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method protected bridge synthetic getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/ApkIconUriModel;->getContent(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 58
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/ApkIconUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lme/panpf/sketch/util/SketchUtils;->createFileUriDiskCacheKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 52
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/ApkIconUriModel;->match(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "apk.icon://"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 40
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "apk.icon://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
