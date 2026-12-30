.class public final Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;
.super Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
.source "ISBNParsedResult.java"


# instance fields
.field private final isbn:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 30
    sget-object v0, Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;->ISBN:Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;-><init>(Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;)V

    .line 31
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;->isbn:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDisplayResult()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;->isbn:Ljava/lang/String;

    return-object v0
.end method

.method public getISBN()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/ISBNParsedResult;->isbn:Ljava/lang/String;

    return-object v0
.end method
