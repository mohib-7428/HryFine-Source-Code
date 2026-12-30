.class public Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;
.super Ljava/lang/Object;
.source "InventoryConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Frequency;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$IncludedObjectVersions;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Field;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Encryption;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$COSBucketDestination;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Destination;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Schedule;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$OptionalFields;,
        Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Filter;
    }
.end annotation


# static fields
.field public static final SCHEDULE_FREQUENCY_DAILY:Ljava/lang/String; = "Daily"

.field public static final SCHEDULE_FREQUENCY_WEEKLY:Ljava/lang/String; = "Weekly"


# instance fields
.field public destination:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Destination;

.field public filter:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Filter;

.field public id:Ljava/lang/String;

.field public includedObjectVersions:Ljava/lang/String;

.field public isEnabled:Z

.field public optionalFields:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$OptionalFields;

.field public schedule:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Schedule;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{InventoryConfiguration:\nId"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nIsEnabled:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget-boolean v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->isEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->destination:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Destination;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Destination;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    :cond_0
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->schedule:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Schedule;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Schedule;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    :cond_1
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->filter:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Filter;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$Filter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    :cond_2
    const-string v1, "IncludedObjectVersions:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->includedObjectVersions:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration;->optionalFields:Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$OptionalFields;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/tencent/cos/xml/model/tag/InventoryConfiguration$OptionalFields;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    :cond_3
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
