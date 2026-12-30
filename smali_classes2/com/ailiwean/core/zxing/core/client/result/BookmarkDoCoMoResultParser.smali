.class public final Lcom/ailiwean/core/zxing/core/client/result/BookmarkDoCoMoResultParser;
.super Lcom/ailiwean/core/zxing/core/client/result/AbstractDoCoMoResultParser;
.source "BookmarkDoCoMoResultParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/client/result/AbstractDoCoMoResultParser;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lcom/ailiwean/core/zxing/core/client/result/BookmarkDoCoMoResultParser;->parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lcom/ailiwean/core/zxing/core/Result;)Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;
    .locals 3

    .line 27
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getText()Ljava/lang/String;

    move-result-object p1

    .line 28
    const-string v0, "MEBKM:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 31
    :cond_0
    const-string v0, "TITLE:"

    const/4 v2, 0x1

    invoke-static {v0, p1, v2}, Lcom/ailiwean/core/zxing/core/client/result/BookmarkDoCoMoResultParser;->matchSingleDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 32
    const-string v2, "URL:"

    invoke-static {v2, p1}, Lcom/ailiwean/core/zxing/core/client/result/BookmarkDoCoMoResultParser;->matchDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x0

    .line 36
    aget-object p1, p1, v2

    .line 37
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/client/result/URIResultParser;->isBasicallyValidURI(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v1, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;

    invoke-direct {v1, p1, v0}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v1
.end method
