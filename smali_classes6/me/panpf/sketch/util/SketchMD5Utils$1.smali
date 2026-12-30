.class final Lme/panpf/sketch/util/SketchMD5Utils$1;
.super Ljava/lang/Object;
.source "SketchMD5Utils.java"

# interfaces
.implements Lme/panpf/sketch/util/ObjectPool$ObjectFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/SketchMD5Utils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lme/panpf/sketch/util/ObjectPool$ObjectFactory<",
        "Ljava/security/MessageDigest;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newObject()Ljava/lang/Object;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lme/panpf/sketch/util/SketchMD5Utils$1;->newObject()Ljava/security/MessageDigest;

    move-result-object v0

    return-object v0
.end method

.method public newObject()Ljava/security/MessageDigest;
    .locals 1

    .line 34
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
