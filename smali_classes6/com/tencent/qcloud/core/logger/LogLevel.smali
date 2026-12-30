.class public final enum Lcom/tencent/qcloud/core/logger/LogLevel;
.super Ljava/lang/Enum;
.source "LogLevel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tencent/qcloud/core/logger/LogLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tencent/qcloud/core/logger/LogLevel;

.field public static final enum DEBUG:Lcom/tencent/qcloud/core/logger/LogLevel;

.field public static final enum ERROR:Lcom/tencent/qcloud/core/logger/LogLevel;

.field public static final enum INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

.field public static final enum VERBOSE:Lcom/tencent/qcloud/core/logger/LogLevel;

.field public static final enum WARN:Lcom/tencent/qcloud/core/logger/LogLevel;


# instance fields
.field private final priority:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 9
    new-instance v0, Lcom/tencent/qcloud/core/logger/LogLevel;

    const-string v1, "VERBOSE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/tencent/qcloud/core/logger/LogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/tencent/qcloud/core/logger/LogLevel;->VERBOSE:Lcom/tencent/qcloud/core/logger/LogLevel;

    new-instance v1, Lcom/tencent/qcloud/core/logger/LogLevel;

    const-string v2, "DEBUG"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Lcom/tencent/qcloud/core/logger/LogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->DEBUG:Lcom/tencent/qcloud/core/logger/LogLevel;

    new-instance v2, Lcom/tencent/qcloud/core/logger/LogLevel;

    const-string v3, "INFO"

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5}, Lcom/tencent/qcloud/core/logger/LogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    new-instance v3, Lcom/tencent/qcloud/core/logger/LogLevel;

    const-string v4, "WARN"

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lcom/tencent/qcloud/core/logger/LogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/tencent/qcloud/core/logger/LogLevel;->WARN:Lcom/tencent/qcloud/core/logger/LogLevel;

    new-instance v4, Lcom/tencent/qcloud/core/logger/LogLevel;

    const-string v5, "ERROR"

    const/4 v7, 0x5

    invoke-direct {v4, v5, v6, v7}, Lcom/tencent/qcloud/core/logger/LogLevel;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/tencent/qcloud/core/logger/LogLevel;->ERROR:Lcom/tencent/qcloud/core/logger/LogLevel;

    .line 8
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object v0

    sput-object v0, Lcom/tencent/qcloud/core/logger/LogLevel;->$VALUES:[Lcom/tencent/qcloud/core/logger/LogLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/tencent/qcloud/core/logger/LogLevel;->priority:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/qcloud/core/logger/LogLevel;
    .locals 1

    .line 8
    const-class v0, Lcom/tencent/qcloud/core/logger/LogLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tencent/qcloud/core/logger/LogLevel;

    return-object p0
.end method

.method public static values()[Lcom/tencent/qcloud/core/logger/LogLevel;
    .locals 1

    .line 8
    sget-object v0, Lcom/tencent/qcloud/core/logger/LogLevel;->$VALUES:[Lcom/tencent/qcloud/core/logger/LogLevel;

    invoke-virtual {v0}, [Lcom/tencent/qcloud/core/logger/LogLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tencent/qcloud/core/logger/LogLevel;

    return-object v0
.end method


# virtual methods
.method public getPriority()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/tencent/qcloud/core/logger/LogLevel;->priority:I

    return v0
.end method

.method public isLoggable(Lcom/tencent/qcloud/core/logger/LogLevel;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 22
    :cond_0
    iget v1, p0, Lcom/tencent/qcloud/core/logger/LogLevel;->priority:I

    iget p1, p1, Lcom/tencent/qcloud/core/logger/LogLevel;->priority:I

    if-lt v1, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
