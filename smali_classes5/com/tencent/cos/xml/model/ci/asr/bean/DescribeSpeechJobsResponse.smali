.class public Lcom/tencent/cos/xml/model/ci/asr/bean/DescribeSpeechJobsResponse;
.super Ljava/lang/Object;
.source "DescribeSpeechJobsResponse.java"


# instance fields
.field public jobsDetail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/asr/bean/SpeechJobsDetail;",
            ">;"
        }
    .end annotation
.end field

.field public nextToken:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
