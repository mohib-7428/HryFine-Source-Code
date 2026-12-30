.class public Lme/panpf/sketch/uri/FileUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "FileUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .locals 0

    .line 41
    new-instance p1, Lme/panpf/sketch/datasource/FileDataSource;

    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p3}, Lme/panpf/sketch/datasource/FileDataSource;-><init>(Ljava/io/File;)V

    return-object p1
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 35
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/"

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
