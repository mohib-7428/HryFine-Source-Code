.class public final Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;
.super Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
.source "TextParsedResult.java"


# instance fields
.field private final language:Ljava/lang/String;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 32
    sget-object v0, Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;->TEXT:Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;-><init>(Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;)V

    .line 33
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;->text:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;->language:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDisplayResult()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/TextParsedResult;->text:Ljava/lang/String;

    return-object v0
.end method
