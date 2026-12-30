.class public Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibListResponse;
.super Ljava/lang/Object;
.source "GetAuditTextlibListResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibListResponse$Strategies;,
        Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibListResponse$Libs;
    }
.end annotation


# instance fields
.field public libs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/audit/GetAuditTextlibListResponse$Libs;",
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
