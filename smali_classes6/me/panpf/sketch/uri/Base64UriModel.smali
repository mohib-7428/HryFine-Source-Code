.class public Lme/panpf/sketch/uri/Base64UriModel;
.super Lme/panpf/sketch/uri/AbsStreamDiskCacheUriModel;
.source "Base64UriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "data:image/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lme/panpf/sketch/uri/AbsStreamDiskCacheUriModel;-><init>()V

    return-void
.end method


# virtual methods
.method protected getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 62
    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0, p2}, Lme/panpf/sketch/uri/Base64UriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p1
.end method

.method protected bridge synthetic getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/uri/GetDataSourceException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/uri/Base64UriModel;->getContent(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getDiskCacheKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Lme/panpf/sketch/uri/Base64UriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 45
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const-string v1, ";base64,"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public isConvertShortUriForKey()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 33
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "data:image/"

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
