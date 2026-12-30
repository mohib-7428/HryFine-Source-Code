.class public Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy;
.super Ljava/lang/Object;
.source "CreateStrategy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy$LabelInfo;,
        Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy$Labels;
    }
.end annotation


# instance fields
.field public labels:Lcom/tencent/cos/xml/model/ci/audit/CreateStrategy$Labels;

.field public name:Ljava/lang/String;

.field public textLibs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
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
