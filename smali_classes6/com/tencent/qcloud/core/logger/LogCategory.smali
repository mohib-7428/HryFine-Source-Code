.class public final enum Lcom/tencent/qcloud/core/logger/LogCategory;
.super Ljava/lang/Enum;
.source "LogCategory.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/qcloud/core/logger/LogCategory;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/qcloud/core/logger/LogCategory;

.field public static final enum ERROR:Lcom/tencent/qcloud/core/logger/LogCategory;

.field public static final enum NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

.field public static final enum PROBE:Lcom/tencent/qcloud/core/logger/LogCategory;

.field public static final enum PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

.field public static final enum RESULT:Lcom/tencent/qcloud/core/logger/LogCategory;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 9
    new-instance v0, Lcom/tencent/qcloud/core/logger/LogCategory;

    const-string v1, "PROCESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tencent/qcloud/core/logger/LogCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    new-instance v1, Lcom/tencent/qcloud/core/logger/LogCategory;

    const-string v2, "RESULT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tencent/qcloud/core/logger/LogCategory;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tencent/qcloud/core/logger/LogCategory;->RESULT:Lcom/tencent/qcloud/core/logger/LogCategory;

    new-instance v2, Lcom/tencent/qcloud/core/logger/LogCategory;

    const-string v3, "NETWORK"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tencent/qcloud/core/logger/LogCategory;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

    new-instance v3, Lcom/tencent/qcloud/core/logger/LogCategory;

    const-string v4, "PROBE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tencent/qcloud/core/logger/LogCategory;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tencent/qcloud/core/logger/LogCategory;->PROBE:Lcom/tencent/qcloud/core/logger/LogCategory;

    new-instance v4, Lcom/tencent/qcloud/core/logger/LogCategory;

    const-string v5, "ERROR"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/tencent/qcloud/core/logger/LogCategory;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/tencent/qcloud/core/logger/LogCategory;->ERROR:Lcom/tencent/qcloud/core/logger/LogCategory;

    .line 8
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/tencent/qcloud/core/logger/LogCategory;

    move-result-object v0

    sput-object v0, Lcom/tencent/qcloud/core/logger/LogCategory;->$VALUES:[Lcom/tencent/qcloud/core/logger/LogCategory;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/qcloud/core/logger/LogCategory;
    .locals 1

    .line 8
    const-class v0, Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/core/logger/LogCategory;

    return-object p0
.end method

.method public static values()[Lcom/tencent/qcloud/core/logger/LogCategory;
    .locals 1

    .line 8
    sget-object v0, Lcom/tencent/qcloud/core/logger/LogCategory;->$VALUES:[Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-virtual {v0}, [Lcom/tencent/qcloud/core/logger/LogCategory;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/qcloud/core/logger/LogCategory;

    return-object v0
.end method
