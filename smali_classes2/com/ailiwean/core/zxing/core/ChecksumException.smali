.class public final Lcom/ailiwean/core/zxing/core/ChecksumException;
.super Lcom/ailiwean/core/zxing/core/ReaderException;
.source "ChecksumException.java"


# static fields
.field private static final INSTANCE:Lcom/ailiwean/core/zxing/core/ChecksumException;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/ailiwean/core/zxing/core/ChecksumException;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/ChecksumException;-><init>()V

    sput-object v0, Lcom/ailiwean/core/zxing/core/ChecksumException;->INSTANCE:Lcom/ailiwean/core/zxing/core/ChecksumException;

    .line 29
    sget-object v1, Lcom/ailiwean/core/zxing/core/ChecksumException;->NO_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/zxing/core/ChecksumException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/ReaderException;-><init>()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/ReaderException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static getChecksumInstance()Lcom/ailiwean/core/zxing/core/ChecksumException;
    .locals 1

    .line 41
    sget-boolean v0, Lcom/ailiwean/core/zxing/core/ChecksumException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ailiwean/core/zxing/core/ChecksumException;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/ChecksumException;-><init>()V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/ChecksumException;->INSTANCE:Lcom/ailiwean/core/zxing/core/ChecksumException;

    :goto_0
    return-object v0
.end method

.method public static getChecksumInstance(Ljava/lang/Throwable;)Lcom/ailiwean/core/zxing/core/ChecksumException;
    .locals 1

    .line 45
    sget-boolean v0, Lcom/ailiwean/core/zxing/core/ChecksumException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ailiwean/core/zxing/core/ChecksumException;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/zxing/core/ChecksumException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/ChecksumException;->INSTANCE:Lcom/ailiwean/core/zxing/core/ChecksumException;

    :goto_0
    return-object v0
.end method
