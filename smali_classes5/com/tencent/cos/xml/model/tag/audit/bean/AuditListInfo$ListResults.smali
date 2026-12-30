.class public Lcom/tencent/cos/xml/model/tag/audit/bean/AuditListInfo$ListResults;
.super Ljava/lang/Object;
.source "AuditListInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/bean/AuditListInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ListResults"
.end annotation


# instance fields
.field public entity:Ljava/lang/String;

.field public listName:Ljava/lang/String;

.field public listType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
