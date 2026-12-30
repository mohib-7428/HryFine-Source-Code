.class public Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;
.super Ljava/lang/Object;
.source "CreateBucketConfiguration.java"


# instance fields
.field public bucketAzConfig:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "MAZ"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/tag/CreateBucketConfiguration;->bucketAzConfig:Ljava/lang/String;

    return-void
.end method
