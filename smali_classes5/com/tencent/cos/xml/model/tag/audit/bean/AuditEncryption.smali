.class public Lcom/tencent/cos/xml/model/tag/audit/bean/AuditEncryption;
.super Ljava/lang/Object;
.source "AuditEncryption.java"


# instance fields
.field public algorithm:Ljava/lang/String;

.field public iV:Ljava/lang/String;

.field public key:Ljava/lang/String;

.field public keyId:Ljava/lang/String;

.field public keyType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const-string v0, "1.0"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/tag/audit/bean/AuditEncryption;->keyId:Ljava/lang/String;

    return-void
.end method
