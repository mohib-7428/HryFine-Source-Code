.class public Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse$AIDetectCarResponseCarTags;
.super Ljava/lang/Object;
.source "AIDetectCarResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIDetectCarResponseCarTags"
.end annotation


# instance fields
.field public brand:Ljava/lang/String;

.field public carLocation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse$AIDetectCarResponseCarLocation;",
            ">;"
        }
    .end annotation
.end field

.field public color:Ljava/lang/String;

.field public confidence:I

.field public plateContent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse$AIDetectCarResponsePlateContent;",
            ">;"
        }
    .end annotation
.end field

.field public serial:Ljava/lang/String;

.field public type:Ljava/lang/String;

.field public year:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
