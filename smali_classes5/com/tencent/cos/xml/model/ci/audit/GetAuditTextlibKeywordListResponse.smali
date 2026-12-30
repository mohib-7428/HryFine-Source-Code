.class public Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListResponse;
.super Ljava/lang/Object;
.source "GetAuditTextlibKeywordListResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListResponse$Keywords;
    }
.end annotation


# instance fields
.field public keywords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibKeywordListResponse$Keywords;",
            ">;"
        }
    .end annotation
.end field

.field public requestId:Ljava/lang/String;

.field public totalCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
