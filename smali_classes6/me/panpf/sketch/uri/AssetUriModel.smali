.class public Lme/panpf/sketch/uri/AssetUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "AssetUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "asset://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method

.method public static makeUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 32
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 35
    :cond_0
    const-string v0, "asset://"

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
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 58
    new-instance p3, Lme/panpf/sketch/datasource/AssetsDataSource;

    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/AssetUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p1, p2}, Lme/panpf/sketch/datasource/AssetsDataSource;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object p3
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 52
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/AssetUriModel;->match(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "asset://"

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

    const-string v0, "asset://"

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
