.class public Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf$Freeze;
.super Ljava/lang/Object;
.source "AuditConf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/audit/bean/AuditConf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Freeze"
.end annotation


# instance fields
.field public abuseScore:I

.field public adsScore:I

.field public illegalScore:I

.field public pornScore:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
