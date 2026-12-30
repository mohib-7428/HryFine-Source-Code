.class public final Lcom/ailiwean/core/zxing/core/NotFoundException;
.super Lcom/ailiwean/core/zxing/core/ReaderException;
.source "NotFoundException.java"


# static fields
.field private static final INSTANCE:Lcom/ailiwean/core/zxing/core/NotFoundException;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Lcom/ailiwean/core/zxing/core/NotFoundException;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/NotFoundException;-><init>()V

    sput-object v0, Lcom/ailiwean/core/zxing/core/NotFoundException;->INSTANCE:Lcom/ailiwean/core/zxing/core/NotFoundException;

    .line 30
    sget-object v1, Lcom/ailiwean/core/zxing/core/NotFoundException;->NO_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/zxing/core/NotFoundException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/ReaderException;-><init>()V

    return-void
.end method

.method public static getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;
    .locals 1

    .line 38
    sget-object v0, Lcom/ailiwean/core/zxing/core/NotFoundException;->INSTANCE:Lcom/ailiwean/core/zxing/core/NotFoundException;

    return-object v0
.end method
