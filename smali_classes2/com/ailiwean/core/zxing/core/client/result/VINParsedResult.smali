.class public final Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;
.super Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
.source "VINParsedResult.java"


# instance fields
.field private final countryCode:Ljava/lang/String;

.field private final modelYear:I

.field private final plantCode:C

.field private final sequentialNumber:Ljava/lang/String;

.field private final vehicleAttributes:Ljava/lang/String;

.field private final vehicleDescriptorSection:Ljava/lang/String;

.field private final vehicleIdentifierSection:Ljava/lang/String;

.field private final vin:Ljava/lang/String;

.field private final worldManufacturerID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/String;)V
    .locals 1

    .line 45
    sget-object v0, Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;->VIN:Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;-><init>(Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;)V

    .line 46
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vin:Ljava/lang/String;

    .line 47
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->worldManufacturerID:Ljava/lang/String;

    .line 48
    iput-object p3, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleDescriptorSection:Ljava/lang/String;

    .line 49
    iput-object p4, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleIdentifierSection:Ljava/lang/String;

    .line 50
    iput-object p5, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->countryCode:Ljava/lang/String;

    .line 51
    iput-object p6, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleAttributes:Ljava/lang/String;

    .line 52
    iput p7, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->modelYear:I

    .line 53
    iput-char p8, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->plantCode:C

    .line 54
    iput-object p9, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->sequentialNumber:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCountryCode()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->countryCode:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayResult()Ljava/lang/String;
    .locals 4

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 96
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->worldManufacturerID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 97
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleDescriptorSection:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleIdentifierSection:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 99
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->countryCode:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 102
    :cond_0
    iget v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->modelYear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    iget-char v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->plantCode:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 104
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->sequentialNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModelYear()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->modelYear:I

    return v0
.end method

.method public getPlantCode()C
    .locals 1

    .line 86
    iget-char v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->plantCode:C

    return v0
.end method

.method public getSequentialNumber()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->sequentialNumber:Ljava/lang/String;

    return-object v0
.end method

.method public getVIN()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vin:Ljava/lang/String;

    return-object v0
.end method

.method public getVehicleAttributes()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleAttributes:Ljava/lang/String;

    return-object v0
.end method

.method public getVehicleDescriptorSection()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleDescriptorSection:Ljava/lang/String;

    return-object v0
.end method

.method public getVehicleIdentifierSection()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->vehicleIdentifierSection:Ljava/lang/String;

    return-object v0
.end method

.method public getWorldManufacturerID()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/VINParsedResult;->worldManufacturerID:Ljava/lang/String;

    return-object v0
.end method
