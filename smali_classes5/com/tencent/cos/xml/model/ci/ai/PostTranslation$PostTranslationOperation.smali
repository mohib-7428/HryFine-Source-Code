.class public Lcom/tencent/cos/xml/model/ci/ai/PostTranslation$PostTranslationOperation;
.super Ljava/lang/Object;
.source "PostTranslation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/PostTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PostTranslationOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public noNeedOutput:Ljava/lang/String;

.field public output:Lcom/tencent/cos/xml/model/ci/ai/PostTranslation$PostTranslationOutput;

.field public translation:Lcom/tencent/cos/xml/model/ci/ai/PostTranslation$PostTranslationTranslation;

.field public userData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
