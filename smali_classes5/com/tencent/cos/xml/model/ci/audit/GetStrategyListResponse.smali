.class public Lcom/tencent/cos/xml/model/ci/audit/GetStrategyListResponse;
.super Ljava/lang/Object;
.source "GetStrategyListResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/audit/GetStrategyListResponse$Strategies;
    }
.end annotation


# instance fields
.field public requestId:Ljava/lang/String;

.field public strategies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/audit/GetStrategyListResponse$Strategies;",
            ">;"
        }
    .end annotation
.end field

.field public totalCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
