.class public Lcom/tencent/cos/xml/model/ci/ai/AILicenseRecResponse;
.super Ljava/lang/Object;
.source "AILicenseRecResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/AILicenseRecResponse$AILicenseRecResponseLocation;,
        Lcom/tencent/cos/xml/model/ci/ai/AILicenseRecResponse$AILicenseRecResponseIdInfo;
    }
.end annotation


# instance fields
.field public idInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/AILicenseRecResponse$AILicenseRecResponseIdInfo;",
            ">;"
        }
    .end annotation
.end field

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
