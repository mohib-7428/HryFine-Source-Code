.class public Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse$AIDetectCarResponsePlateContent;
.super Ljava/lang/Object;
.source "AIDetectCarResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIDetectCarResponsePlateContent"
.end annotation


# instance fields
.field public color:Ljava/lang/String;

.field public plate:Ljava/lang/String;

.field public plateLocation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/AIDetectCarResponse$AIDetectCarResponsePlateLocation;",
            ">;"
        }
    .end annotation
.end field

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
