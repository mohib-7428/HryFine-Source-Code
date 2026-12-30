.class public Lme/panpf/sketch/uri/HttpsUriModel;
.super Lme/panpf/sketch/uri/HttpUriModel;
.source "HttpsUriModel.java"


# static fields
.field public static final SCHEME:Ljava/lang/String; = "https://"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lme/panpf/sketch/uri/HttpUriModel;-><init>()V

    return-void
.end method


# virtual methods
.method protected match(Ljava/lang/String;)Z
    .locals 1

    .line 28
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "https://"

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
