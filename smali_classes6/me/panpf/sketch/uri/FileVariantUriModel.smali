.class public Lme/panpf/sketch/uri/FileVariantUriModel;
.super Lme/panpf/sketch/uri/FileUriModel;
.source "FileVariantUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "file://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lme/panpf/sketch/uri/FileUriModel;-><init>()V

    return-void
.end method

.method public static makeUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 35
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 38
    :cond_0
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .locals 0

    .line 67
    new-instance p1, Lme/panpf/sketch/datasource/FileDataSource;

    new-instance p3, Ljava/io/File;

    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/FileVariantUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p3}, Lme/panpf/sketch/datasource/FileDataSource;-><init>(Ljava/io/File;)V

    return-object p1
.end method

.method public getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 61
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/FileVariantUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/FileVariantUriModel;->match(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "file://"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 43
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "file://"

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
