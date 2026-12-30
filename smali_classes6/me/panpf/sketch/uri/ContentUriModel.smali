.class public Lme/panpf/sketch/uri/ContentUriModel;
.super Lme/panpf/sketch/uri/UriModel;
.source "ContentUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "content://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lme/panpf/sketch/uri/UriModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataSource(Landroid/content/Context;Ljava/lang/String;Lme/panpf/sketch/request/DownloadResult;)Lme/panpf/sketch/datasource/DataSource;
    .locals 0

    .line 40
    new-instance p3, Lme/panpf/sketch/datasource/ContentDataSource;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p3, p1, p2}, Lme/panpf/sketch/datasource/ContentDataSource;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    return-object p3
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 34
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "content://"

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
