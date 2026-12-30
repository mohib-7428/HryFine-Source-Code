.class public Lme/panpf/sketch/uri/Base64VariantUriModel;
.super Lme/panpf/sketch/uri/Base64UriModel;
.source "Base64VariantUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "data:img/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lme/panpf/sketch/uri/Base64UriModel;-><init>()V

    return-void
.end method


# virtual methods
.method public getUriContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-super {p0, p1}, Lme/panpf/sketch/uri/Base64UriModel;->getUriContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 40
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "data:img/"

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
