.class public final enum Lme/panpf/sketch/request/BaseRequest$Status;
.super Ljava/lang/Enum;
.source "BaseRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/BaseRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/BaseRequest$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum CANCELED:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum CHECK_DISK_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum CHECK_MEMORY_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum CONNECTING:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum DECODING:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum FAILED:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum INTERCEPT_LOCAL_TASK:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum PROCESSING:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum READ_DATA:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum START_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum START_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum START_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum WAIT_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum WAIT_DISPLAY:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum WAIT_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

.field public static final enum WAIT_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 158
    new-instance v1, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v0, v1

    const-string v2, "WAIT_DISPATCH"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 160
    new-instance v2, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v1, v2

    const-string v3, "START_DISPATCH"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lme/panpf/sketch/request/BaseRequest$Status;->START_DISPATCH:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 162
    new-instance v3, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v2, v3

    const-string v4, "INTERCEPT_LOCAL_TASK"

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lme/panpf/sketch/request/BaseRequest$Status;->INTERCEPT_LOCAL_TASK:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 165
    new-instance v4, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v3, v4

    const-string v5, "WAIT_DOWNLOAD"

    const/4 v6, 0x3

    invoke-direct {v4, v5, v6}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 167
    new-instance v5, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v4, v5

    const-string v6, "START_DOWNLOAD"

    const/4 v7, 0x4

    invoke-direct {v5, v6, v7}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lme/panpf/sketch/request/BaseRequest$Status;->START_DOWNLOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 169
    new-instance v6, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v5, v6

    const-string v7, "CHECK_DISK_CACHE"

    const/4 v8, 0x5

    invoke-direct {v6, v7, v8}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lme/panpf/sketch/request/BaseRequest$Status;->CHECK_DISK_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 171
    new-instance v7, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v6, v7

    const-string v8, "CONNECTING"

    const/4 v9, 0x6

    invoke-direct {v7, v8, v9}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lme/panpf/sketch/request/BaseRequest$Status;->CONNECTING:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 173
    new-instance v8, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v7, v8

    const-string v9, "READ_DATA"

    const/4 v10, 0x7

    invoke-direct {v8, v9, v10}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lme/panpf/sketch/request/BaseRequest$Status;->READ_DATA:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 176
    new-instance v9, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v8, v9

    const-string v10, "WAIT_LOAD"

    const/16 v11, 0x8

    invoke-direct {v9, v10, v11}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 178
    new-instance v10, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v9, v10

    const-string v11, "START_LOAD"

    const/16 v12, 0x9

    invoke-direct {v10, v11, v12}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lme/panpf/sketch/request/BaseRequest$Status;->START_LOAD:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 180
    new-instance v11, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v10, v11

    const-string v12, "CHECK_MEMORY_CACHE"

    const/16 v13, 0xa

    invoke-direct {v11, v12, v13}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lme/panpf/sketch/request/BaseRequest$Status;->CHECK_MEMORY_CACHE:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 182
    new-instance v12, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v11, v12

    const-string v13, "DECODING"

    const/16 v14, 0xb

    invoke-direct {v12, v13, v14}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lme/panpf/sketch/request/BaseRequest$Status;->DECODING:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 184
    new-instance v13, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v12, v13

    const-string v14, "PROCESSING"

    const/16 v15, 0xc

    invoke-direct {v13, v14, v15}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lme/panpf/sketch/request/BaseRequest$Status;->PROCESSING:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 186
    new-instance v14, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v13, v14

    const-string v15, "WAIT_DISPLAY"

    move-object/from16 v17, v0

    const/16 v0, 0xd

    invoke-direct {v14, v15, v0}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lme/panpf/sketch/request/BaseRequest$Status;->WAIT_DISPLAY:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 189
    new-instance v0, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v14, v0

    const-string v15, "COMPLETED"

    move-object/from16 v18, v1

    const/16 v1, 0xe

    invoke-direct {v0, v15, v1}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->COMPLETED:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 191
    new-instance v0, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object v15, v0

    const-string v1, "FAILED"

    move-object/from16 v19, v2

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->FAILED:Lme/panpf/sketch/request/BaseRequest$Status;

    .line 193
    new-instance v0, Lme/panpf/sketch/request/BaseRequest$Status;

    move-object/from16 v16, v0

    const-string v1, "CANCELED"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/BaseRequest$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->CANCELED:Lme/panpf/sketch/request/BaseRequest$Status;

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    .line 157
    filled-new-array/range {v0 .. v16}, [Lme/panpf/sketch/request/BaseRequest$Status;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->$VALUES:[Lme/panpf/sketch/request/BaseRequest$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 157
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/BaseRequest$Status;
    .locals 1

    .line 157
    const-class v0, Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/BaseRequest$Status;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/BaseRequest$Status;
    .locals 1

    .line 157
    sget-object v0, Lme/panpf/sketch/request/BaseRequest$Status;->$VALUES:[Lme/panpf/sketch/request/BaseRequest$Status;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/BaseRequest$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/BaseRequest$Status;

    return-object v0
.end method
