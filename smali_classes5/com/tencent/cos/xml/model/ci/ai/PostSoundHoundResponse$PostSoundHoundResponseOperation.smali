.class public Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseOperation;
.super Ljava/lang/Object;
.source "PostSoundHoundResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PostSoundHoundResponseOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public soundHoundResult:Lcom/tencent/cos/xml/model/ci/ai/PostSoundHoundResponse$PostSoundHoundResponseSoundHoundResult;

.field public userData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
