.class public final Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;
.super Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
.source "URIParsedResult.java"


# instance fields
.field private final title:Ljava/lang/String;

.field private final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 31
    sget-object v0, Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;->URI:Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;-><init>(Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;)V

    .line 32
    invoke-static {p1}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->massageURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->uri:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->title:Ljava/lang/String;

    return-void
.end method

.method private static isColonFollowedByPortNumber(Ljava/lang/String;I)Z
    .locals 1

    add-int/lit8 p1, p1, 0x1

    const/16 v0, 0x2f

    .line 79
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_0

    .line 81
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :cond_0
    sub-int/2addr v0, p1

    .line 83
    invoke-static {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/client/result/ResultParser;->isSubstringOfDigits(Ljava/lang/CharSequence;II)Z

    move-result p0

    return p0
.end method

.method private static massageURI(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 67
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3a

    .line 68
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    .line 69
    invoke-static {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->isColonFollowedByPortNumber(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public getDisplayResult()Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 57
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->title:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 58
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->uri:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getURI()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public isPossiblyMaliciousURI()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/URIParsedResult;->uri:Ljava/lang/String;

    invoke-static {v0}, Lcom/ailiwean/core/zxing/core/client/result/URIResultParser;->isPossiblyMaliciousURI(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
