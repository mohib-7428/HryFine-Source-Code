.class public abstract Lme/panpf/sketch/uri/UriModel;
.super Ljava/lang/Object;
.source "UriModel.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static match(Landroid/content/Context;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;
    .locals 0

    .line 54
    invoke-static {p0}, Lme/panpf/sketch/Sketch;->with(Landroid/content/Context;)Lme/panpf/sketch/Sketch;

    move-result-object p0

    invoke-static {p0, p1}, Lme/panpf/sketch/uri/UriModel;->match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object p0

    return-object p0
.end method

.method public static match(Lme/panpf/sketch/Sketch;Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;
    .locals 1

    .line 42
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lme/panpf/sketch/Sketch;->getConfiguration()Lme/panpf/sketch/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Lme/panpf/sketch/Configuration;->getUriModelManager()Lme/panpf/sketch/uri/UriModelManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/UriModelManager;->match(Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public abstract getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation
.end method

.method public getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method

.method public isConvertShortUriForKey()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isFromNet()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abstract match(Ljava/lang/String;)Z
.end method
