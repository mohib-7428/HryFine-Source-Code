.class public Lcom/tencent/qcloud/network/sonar/SonarRequest;
.super Ljava/lang/Object;
.source "SonarRequest.java"


# instance fields
.field private host:Ljava/lang/String;

.field private ip:Ljava/lang/String;

.field private isNetworkAvailable:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->host:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->host:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->ip:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getHost()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getIp()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->ip:Ljava/lang/String;

    return-object v0
.end method

.method public isNetworkAvailable()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable:Z

    return v0
.end method

.method public setIp(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->ip:Ljava/lang/String;

    return-void
.end method

.method public setNetworkAvailable(Z)V
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable:Z

    return-void
.end method
