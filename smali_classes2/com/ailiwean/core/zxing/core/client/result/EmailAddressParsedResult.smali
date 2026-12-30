.class public final Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;
.super Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;
.source "EmailAddressParsedResult.java"


# instance fields
.field private final bccs:[Ljava/lang/String;

.field private final body:Ljava/lang/String;

.field private final ccs:[Ljava/lang/String;

.field private final subject:Ljava/lang/String;

.field private final tos:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x1

    .line 35
    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, v2, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 43
    sget-object v0, Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;->EMAIL_ADDRESS:Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/ailiwean/core/zxing/core/client/result/ParsedResult;-><init>(Lcom/ailiwean/core/zxing/core/client/result/ParsedResultType;)V

    .line 44
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->tos:[Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->ccs:[Ljava/lang/String;

    .line 46
    iput-object p3, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->bccs:[Ljava/lang/String;

    .line 47
    iput-object p4, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->subject:Ljava/lang/String;

    .line 48
    iput-object p5, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->body:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBCCs()[Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->bccs:[Ljava/lang/String;

    return-object v0
.end method

.method public getBody()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->body:Ljava/lang/String;

    return-object v0
.end method

.method public getCCs()[Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->ccs:[Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayResult()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 92
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->tos:[Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 93
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->ccs:[Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 94
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->bccs:[Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 95
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->subject:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 96
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->body:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 97
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEmailAddress()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->tos:[Ljava/lang/String;

    if-eqz v0, :cond_1

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method

.method public getMailtoURI()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 86
    const-string v0, "mailto:"

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->subject:Ljava/lang/String;

    return-object v0
.end method

.method public getTos()[Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/client/result/EmailAddressParsedResult;->tos:[Ljava/lang/String;

    return-object v0
.end method
