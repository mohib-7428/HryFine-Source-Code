.class public final enum Lcom/tencent/beacon/event/open/SensitiveField;
.super Ljava/lang/Enum;
.source "SensitiveField.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/beacon/event/open/SensitiveField;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum ANDROID_ID:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum BRAND:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum IMEI:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum IMSI:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum MAC:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum OAID:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum PROCESS_NAME:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum WIFI_MAC:Lcom/tencent/beacon/event/open/SensitiveField;

.field public static final enum WIFI_SSID:Lcom/tencent/beacon/event/open/SensitiveField;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 1
    new-instance v0, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v1, "MAC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tencent/beacon/event/open/SensitiveField;->MAC:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 2
    new-instance v1, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v2, "ANDROID_ID"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tencent/beacon/event/open/SensitiveField;->ANDROID_ID:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 3
    new-instance v2, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v3, "OAID"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tencent/beacon/event/open/SensitiveField;->OAID:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 4
    new-instance v3, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v4, "PROCESS_NAME"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tencent/beacon/event/open/SensitiveField;->PROCESS_NAME:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 5
    new-instance v4, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v5, "BRAND"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/tencent/beacon/event/open/SensitiveField;->BRAND:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 6
    new-instance v5, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v6, "IMEI"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/tencent/beacon/event/open/SensitiveField;->IMEI:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 7
    new-instance v6, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v7, "IMSI"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/tencent/beacon/event/open/SensitiveField;->IMSI:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 8
    new-instance v7, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v8, "WIFI_MAC"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/tencent/beacon/event/open/SensitiveField;->WIFI_MAC:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 9
    new-instance v8, Lcom/tencent/beacon/event/open/SensitiveField;

    const-string v9, "WIFI_SSID"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/tencent/beacon/event/open/SensitiveField;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/tencent/beacon/event/open/SensitiveField;->WIFI_SSID:Lcom/tencent/beacon/event/open/SensitiveField;

    .line 10
    filled-new-array/range {v0 .. v8}, [Lcom/tencent/beacon/event/open/SensitiveField;

    move-result-object v0

    sput-object v0, Lcom/tencent/beacon/event/open/SensitiveField;->$VALUES:[Lcom/tencent/beacon/event/open/SensitiveField;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/beacon/event/open/SensitiveField;
    .locals 1

    .line 1
    const-class v0, Lcom/tencent/beacon/event/open/SensitiveField;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/beacon/event/open/SensitiveField;

    return-object p0
.end method

.method public static values()[Lcom/tencent/beacon/event/open/SensitiveField;
    .locals 1

    .line 1
    sget-object v0, Lcom/tencent/beacon/event/open/SensitiveField;->$VALUES:[Lcom/tencent/beacon/event/open/SensitiveField;

    invoke-virtual {v0}, [Lcom/tencent/beacon/event/open/SensitiveField;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/beacon/event/open/SensitiveField;

    return-object v0
.end method


# virtual methods
.method public toStringValue()Ljava/lang/String;
    .locals 2

    .line 1
    sget-object v0, Lcom/tencent/beacon/event/open/c;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    return-object v0

    :pswitch_0
    const-string v0, "A69"

    return-object v0

    :pswitch_1
    const-string v0, "A20"

    return-object v0

    :pswitch_2
    const-string v0, "A4"

    return-object v0

    :pswitch_3
    const-string v0, "A2"

    return-object v0

    :pswitch_4
    const-string v0, "A9"

    return-object v0

    :pswitch_5
    const-string v0, "A67"

    return-object v0

    :pswitch_6
    const-string v0, "A7"

    return-object v0

    :pswitch_7
    const-string v0, "A144"

    return-object v0

    :pswitch_8
    const-string v0, "A6"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
