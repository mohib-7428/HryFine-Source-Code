.class public final enum Lme/panpf/sketch/request/ErrorCause;
.super Ljava/lang/Enum;
.source "ErrorCause.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/ErrorCause;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/ErrorCause;

.field public static final enum BITMAP_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DATA_LOST_AFTER_DOWNLOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DATA_LOST_AFTER_LOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_BOUND_RESULT_IMAGE_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_CORRECT_ORIENTATION_FAIL:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_FILE_IO_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_NOT_FOUND_GIF_LIBRARY:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_NO_MATCHING_DECODE_HELPER:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_NO_MATCHING_GIF_SO:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_PROCESS_IMAGE_FAIL:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_RESULT_BITMAP_INVALID:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_RESULT_BITMAP_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_UNABLE_CREATE_DATA_SOURCE:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_UNABLE_CREATE_GIF_DRAWABLE:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_UNABLE_READ_BOUND_INFORMATION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DECODE_UNKNOWN_RESULT_TYPE:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_CONTENT_LENGTH_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_DATA_NOT_FULLY_READ:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_DISK_CACHE_COMMIT_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_DISK_CACHE_INVALID:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_EXCEPTION_AND_CANCELED:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_GET_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_NOT_FOUND_DISK_CACHE_AFTER_SUCCESS:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_OPEN_DISK_CACHE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_READ_DATA_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum DOWNLOAD_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum GIF_DRAWABLE_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

.field public static final enum URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;


# direct methods
.method static constructor <clinit>()V
    .locals 34

    .line 23
    new-instance v1, Lme/panpf/sketch/request/ErrorCause;

    move-object v0, v1

    const-string v2, "URI_INVALID"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/ErrorCause;->URI_INVALID:Lme/panpf/sketch/request/ErrorCause;

    .line 25
    new-instance v2, Lme/panpf/sketch/request/ErrorCause;

    move-object v1, v2

    const-string v3, "URI_NO_SUPPORT"

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lme/panpf/sketch/request/ErrorCause;->URI_NO_SUPPORT:Lme/panpf/sketch/request/ErrorCause;

    .line 28
    new-instance v3, Lme/panpf/sketch/request/ErrorCause;

    move-object v2, v3

    const-string v4, "DOWNLOAD_GET_RESPONSE_CODE_EXCEPTION"

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_GET_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 30
    new-instance v4, Lme/panpf/sketch/request/ErrorCause;

    move-object v3, v4

    const-string v5, "DOWNLOAD_RESPONSE_CODE_EXCEPTION"

    const/4 v6, 0x3

    invoke-direct {v4, v5, v6}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_RESPONSE_CODE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 32
    new-instance v5, Lme/panpf/sketch/request/ErrorCause;

    move-object v4, v5

    const-string v6, "DOWNLOAD_CONTENT_LENGTH_EXCEPTION"

    const/4 v7, 0x4

    invoke-direct {v5, v6, v7}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_CONTENT_LENGTH_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 34
    new-instance v6, Lme/panpf/sketch/request/ErrorCause;

    move-object v5, v6

    const-string v7, "DOWNLOAD_EXCEPTION_AND_CANCELED"

    const/4 v8, 0x5

    invoke-direct {v6, v7, v8}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_EXCEPTION_AND_CANCELED:Lme/panpf/sketch/request/ErrorCause;

    .line 36
    new-instance v7, Lme/panpf/sketch/request/ErrorCause;

    move-object v6, v7

    const-string v8, "DOWNLOAD_DISK_CACHE_INVALID"

    const/4 v9, 0x6

    invoke-direct {v7, v8, v9}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_DISK_CACHE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    .line 38
    new-instance v8, Lme/panpf/sketch/request/ErrorCause;

    move-object v7, v8

    const-string v9, "DOWNLOAD_DISK_CACHE_COMMIT_EXCEPTION"

    const/4 v10, 0x7

    invoke-direct {v8, v9, v10}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_DISK_CACHE_COMMIT_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 40
    new-instance v9, Lme/panpf/sketch/request/ErrorCause;

    move-object v8, v9

    const-string v10, "DOWNLOAD_DATA_NOT_FULLY_READ"

    const/16 v11, 0x8

    invoke-direct {v9, v10, v11}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_DATA_NOT_FULLY_READ:Lme/panpf/sketch/request/ErrorCause;

    .line 42
    new-instance v10, Lme/panpf/sketch/request/ErrorCause;

    move-object v9, v10

    const-string v11, "DOWNLOAD_READ_DATA_EXCEPTION"

    const/16 v12, 0x9

    invoke-direct {v10, v11, v12}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_READ_DATA_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 44
    new-instance v11, Lme/panpf/sketch/request/ErrorCause;

    move-object v10, v11

    const-string v12, "DOWNLOAD_OPEN_DISK_CACHE_EXCEPTION"

    const/16 v13, 0xa

    invoke-direct {v11, v12, v13}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_OPEN_DISK_CACHE_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 46
    new-instance v12, Lme/panpf/sketch/request/ErrorCause;

    move-object v11, v12

    const-string v13, "DOWNLOAD_NOT_FOUND_DISK_CACHE_AFTER_SUCCESS"

    const/16 v14, 0xb

    invoke-direct {v12, v13, v14}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_NOT_FOUND_DISK_CACHE_AFTER_SUCCESS:Lme/panpf/sketch/request/ErrorCause;

    .line 48
    new-instance v13, Lme/panpf/sketch/request/ErrorCause;

    move-object v12, v13

    const-string v14, "DOWNLOAD_UNKNOWN_EXCEPTION"

    const/16 v15, 0xc

    invoke-direct {v13, v14, v15}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lme/panpf/sketch/request/ErrorCause;->DOWNLOAD_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 51
    new-instance v14, Lme/panpf/sketch/request/ErrorCause;

    move-object v13, v14

    const-string v15, "DECODE_UNKNOWN_RESULT_TYPE"

    move-object/from16 v31, v0

    const/16 v0, 0xd

    invoke-direct {v14, v15, v0}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_RESULT_TYPE:Lme/panpf/sketch/request/ErrorCause;

    .line 53
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object v14, v0

    const-string v15, "DECODE_UNABLE_CREATE_DATA_SOURCE"

    move-object/from16 v32, v1

    const/16 v1, 0xe

    invoke-direct {v0, v15, v1}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_CREATE_DATA_SOURCE:Lme/panpf/sketch/request/ErrorCause;

    .line 55
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object v15, v0

    const-string v1, "DECODE_UNABLE_READ_BOUND_INFORMATION"

    move-object/from16 v33, v2

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_READ_BOUND_INFORMATION:Lme/panpf/sketch/request/ErrorCause;

    .line 57
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v16, v0

    const-string v1, "DECODE_BOUND_RESULT_IMAGE_SIZE_INVALID"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_BOUND_RESULT_IMAGE_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    .line 59
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v17, v0

    const-string v1, "DECODE_NO_MATCHING_DECODE_HELPER"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_NO_MATCHING_DECODE_HELPER:Lme/panpf/sketch/request/ErrorCause;

    .line 61
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v18, v0

    const-string v1, "DECODE_UNABLE_CREATE_GIF_DRAWABLE"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNABLE_CREATE_GIF_DRAWABLE:Lme/panpf/sketch/request/ErrorCause;

    .line 63
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v19, v0

    const-string v1, "DECODE_NOT_FOUND_GIF_LIBRARY"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_NOT_FOUND_GIF_LIBRARY:Lme/panpf/sketch/request/ErrorCause;

    .line 65
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v20, v0

    const-string v1, "DECODE_NO_MATCHING_GIF_SO"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_NO_MATCHING_GIF_SO:Lme/panpf/sketch/request/ErrorCause;

    .line 67
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v21, v0

    const-string v1, "DECODE_FILE_IO_EXCEPTION"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_FILE_IO_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 69
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v22, v0

    const-string v1, "DECODE_RESULT_BITMAP_INVALID"

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_INVALID:Lme/panpf/sketch/request/ErrorCause;

    .line 71
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v23, v0

    const-string v1, "DECODE_RESULT_BITMAP_SIZE_INVALID"

    const/16 v2, 0x17

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_RESULT_BITMAP_SIZE_INVALID:Lme/panpf/sketch/request/ErrorCause;

    .line 73
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v24, v0

    const-string v1, "DECODE_UNKNOWN_EXCEPTION"

    const/16 v2, 0x18

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_UNKNOWN_EXCEPTION:Lme/panpf/sketch/request/ErrorCause;

    .line 75
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v25, v0

    const-string v1, "DECODE_PROCESS_IMAGE_FAIL"

    const/16 v2, 0x19

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_PROCESS_IMAGE_FAIL:Lme/panpf/sketch/request/ErrorCause;

    .line 77
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v26, v0

    const-string v1, "DECODE_CORRECT_ORIENTATION_FAIL"

    const/16 v2, 0x1a

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DECODE_CORRECT_ORIENTATION_FAIL:Lme/panpf/sketch/request/ErrorCause;

    .line 80
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v27, v0

    const-string v1, "BITMAP_RECYCLED"

    const/16 v2, 0x1b

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->BITMAP_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

    .line 82
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v28, v0

    const-string v1, "GIF_DRAWABLE_RECYCLED"

    const/16 v2, 0x1c

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->GIF_DRAWABLE_RECYCLED:Lme/panpf/sketch/request/ErrorCause;

    .line 84
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v29, v0

    const-string v1, "DATA_LOST_AFTER_LOAD_COMPLETED"

    const/16 v2, 0x1d

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DATA_LOST_AFTER_LOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

    .line 86
    new-instance v0, Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v30, v0

    const-string v1, "DATA_LOST_AFTER_DOWNLOAD_COMPLETED"

    const/16 v2, 0x1e

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ErrorCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->DATA_LOST_AFTER_DOWNLOAD_COMPLETED:Lme/panpf/sketch/request/ErrorCause;

    move-object/from16 v0, v31

    move-object/from16 v1, v32

    move-object/from16 v2, v33

    .line 22
    filled-new-array/range {v0 .. v30}, [Lme/panpf/sketch/request/ErrorCause;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/ErrorCause;->$VALUES:[Lme/panpf/sketch/request/ErrorCause;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/ErrorCause;
    .locals 1

    .line 22
    const-class v0, Lme/panpf/sketch/request/ErrorCause;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/ErrorCause;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/ErrorCause;
    .locals 1

    .line 22
    sget-object v0, Lme/panpf/sketch/request/ErrorCause;->$VALUES:[Lme/panpf/sketch/request/ErrorCause;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/ErrorCause;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/ErrorCause;

    return-object v0
.end method
