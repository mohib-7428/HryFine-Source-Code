.class public Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordResponse;
.super Ljava/lang/Object;
.source "DeleteAuditTextlibKeywordResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordResponse$Results;
    }
.end annotation


# instance fields
.field public requestId:Ljava/lang/String;

.field public results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/audit/DeleteAuditTextlibKeywordResponse$Results;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
