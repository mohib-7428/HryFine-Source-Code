.class public Lcom/tencent/cos/xml/model/ci/audit/GetStrategyDetailResponse$Strategy;
.super Ljava/lang/Object;
.source "GetStrategyDetailResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/audit/GetStrategyDetailResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Strategy"
.end annotation


# instance fields
.field public bizType:Ljava/lang/String;

.field public labels:Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy$Labels;

.field public name:Ljava/lang/String;

.field public service:Ljava/lang/String;

.field public textLibs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
