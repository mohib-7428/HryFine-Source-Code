.class public final enum Lcom/tencent/qcloud/network/sonar/command/CommandStatus;
.super Ljava/lang/Enum;
.source "CommandStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/qcloud/network/sonar/command/CommandStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_ERROR:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_ERROR_UNKNOW_HOST:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_FAILED:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_NETWORK_ERROR:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

.field public static final enum CMD_STATUS_USER_STOP:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;


# instance fields
.field name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 4
    new-instance v0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v1, 0x0

    const-string v2, "success"

    const-string v3, "CMD_STATUS_SUCCESSFUL"

    invoke-direct {v0, v3, v1, v2}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_SUCCESSFUL:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 5
    new-instance v1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v2, 0x1

    const-string v3, "failed"

    const-string v4, "CMD_STATUS_FAILED"

    invoke-direct {v1, v4, v2, v3}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_FAILED:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 6
    new-instance v2, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v3, 0x2

    const-string v4, "user_stop"

    const-string v5, "CMD_STATUS_USER_STOP"

    invoke-direct {v2, v5, v3, v4}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_USER_STOP:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 7
    new-instance v3, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v4, 0x3

    const-string v5, "error"

    const-string v6, "CMD_STATUS_ERROR"

    invoke-direct {v3, v6, v4, v5}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_ERROR:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 8
    new-instance v4, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v5, 0x4

    const-string v6, "network_error"

    const-string v7, "CMD_STATUS_NETWORK_ERROR"

    invoke-direct {v4, v7, v5, v6}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_NETWORK_ERROR:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 9
    new-instance v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    const/4 v6, 0x5

    const-string v7, "unkonown_host"

    const-string v8, "CMD_STATUS_ERROR_UNKNOW_HOST"

    invoke-direct {v5, v8, v6, v7}, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->CMD_STATUS_ERROR_UNKNOW_HOST:Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    .line 3
    filled-new-array/range {v0 .. v5}, [Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    move-result-object v0

    sput-object v0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->$VALUES:[Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput-object p3, p0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/qcloud/network/sonar/command/CommandStatus;
    .locals 1

    .line 3
    const-class v0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-object p0
.end method

.method public static values()[Lcom/tencent/qcloud/network/sonar/command/CommandStatus;
    .locals 1

    .line 3
    sget-object v0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->$VALUES:[Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    invoke-virtual {v0}, [Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/qcloud/network/sonar/command/CommandStatus;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandStatus;->name:Ljava/lang/String;

    return-object v0
.end method
