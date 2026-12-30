.class public Lcom/tencent/cos/xml/CosTrackService$SonarHost;
.super Ljava/lang/Object;
.source "CosTrackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/CosTrackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SonarHost"
.end annotation


# instance fields
.field private final bucket:Ljava/lang/String;

.field private final host:Ljava/lang/String;

.field private final region:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 886
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 887
    iput-object p1, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->host:Ljava/lang/String;

    .line 888
    iput-object p2, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->region:Ljava/lang/String;

    .line 889
    iput-object p3, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->bucket:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBucket()Ljava/lang/String;
    .locals 1

    .line 901
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->bucket:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 893
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 897
    iget-object v0, p0, Lcom/tencent/cos/xml/CosTrackService$SonarHost;->region:Ljava/lang/String;

    return-object v0
.end method
