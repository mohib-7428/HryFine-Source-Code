.class public final Lcom/ailiwean/core/zxing/core/FormatException;
.super Lcom/ailiwean/core/zxing/core/ReaderException;
.source "FormatException.java"


# static fields
.field private static final INSTANCE:Lcom/ailiwean/core/zxing/core/FormatException;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Lcom/ailiwean/core/zxing/core/FormatException;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/FormatException;-><init>()V

    sput-object v0, Lcom/ailiwean/core/zxing/core/FormatException;->INSTANCE:Lcom/ailiwean/core/zxing/core/FormatException;

    .line 31
    sget-object v1, Lcom/ailiwean/core/zxing/core/FormatException;->NO_TRACE:[Ljava/lang/StackTraceElement;

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/zxing/core/FormatException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/ReaderException;-><init>()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/ReaderException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static getFormatInstance()Lcom/ailiwean/core/zxing/core/FormatException;
    .locals 1

    .line 42
    sget-boolean v0, Lcom/ailiwean/core/zxing/core/FormatException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ailiwean/core/zxing/core/FormatException;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/FormatException;-><init>()V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/FormatException;->INSTANCE:Lcom/ailiwean/core/zxing/core/FormatException;

    :goto_0
    return-object v0
.end method

.method public static getFormatInstance(Ljava/lang/Throwable;)Lcom/ailiwean/core/zxing/core/FormatException;
    .locals 1

    .line 46
    sget-boolean v0, Lcom/ailiwean/core/zxing/core/FormatException;->isStackTrace:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ailiwean/core/zxing/core/FormatException;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/zxing/core/FormatException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/FormatException;->INSTANCE:Lcom/ailiwean/core/zxing/core/FormatException;

    :goto_0
    return-object v0
.end method
