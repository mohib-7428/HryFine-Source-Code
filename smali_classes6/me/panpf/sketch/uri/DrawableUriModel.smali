.class public Lme/panpf/sketch/uri/DrawableUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "DrawableUriModel.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "DrawableUriModel"

.field public static final SCHEME:Ljava/lang/String; = "drawable://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method

.method public static makeUri(I)Ljava/lang/String;
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "drawable://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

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

    .line 60
    :try_start_0
    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/DrawableUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    new-instance p3, Lme/panpf/sketch/datasource/DrawableDataSource;

    invoke-direct {p3, p1, p2}, Lme/panpf/sketch/datasource/DrawableDataSource;-><init>(Landroid/content/Context;I)V

    return-object p3

    :catch_0
    move-exception p1

    .line 62
    const-string p3, "Conversion resId failed. %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 63
    const-string p3, "DrawableUriModel"

    invoke-static {p3, p1, p2}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)I

    .line 64
    new-instance p3, Lme/panpf/sketch/uri/GetDataSourceException;

    invoke-direct {p3, p2, p1}, Lme/panpf/sketch/uri/GetDataSourceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method

.method public getResId(Ljava/lang/String;)I
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/DrawableUriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 52
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/DrawableUriModel;->match(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "drawable://"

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

    const-string v0, "drawable://"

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
