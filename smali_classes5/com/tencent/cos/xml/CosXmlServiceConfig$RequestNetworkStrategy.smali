.class public final enum Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
.super Ljava/lang/Enum;
.source "CosXmlServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/CosXmlServiceConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestNetworkStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

.field public static final enum Aggressive:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

.field public static final enum Conservative:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1164
    new-instance v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    const-string v1, "Aggressive"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Aggressive:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    .line 1168
    new-instance v1, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    const-string v2, "Conservative"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->Conservative:Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    .line 1160
    filled-new-array {v0, v1}, [Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    move-result-object v0

    sput-object v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->$VALUES:[Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1160
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
    .locals 1

    .line 1160
    const-class v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object p0
.end method

.method public static values()[Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;
    .locals 1

    .line 1160
    sget-object v0, Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->$VALUES:[Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    invoke-virtual {v0}, [Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/cos/xml/CosXmlServiceConfig$RequestNetworkStrategy;

    return-object v0
.end method
