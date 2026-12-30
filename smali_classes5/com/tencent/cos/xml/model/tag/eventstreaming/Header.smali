.class Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;
.super Ljava/lang/Object;
.source "Header.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static {p2}, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;->fromString(Ljava/lang/String;)Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;-><init>(Ljava/lang/String;Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;)V

    return-void
.end method

.method static decode(Ljava/nio/ByteBuffer;)Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;
    .locals 3

    .line 60
    :try_start_0
    invoke-static {p0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Utils;->readShortString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 62
    const-string v1, "Header"

    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    .line 64
    :goto_0
    new-instance v1, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;

    invoke-static {p0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;->decode(Ljava/nio/ByteBuffer;)Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;-><init>(Ljava/lang/String;Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;)V

    return-object v1
.end method

.method static encode(Ljava/util/Map$Entry;Ljava/io/DataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;",
            ">;",
            "Ljava/io/DataOutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    new-instance v0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    invoke-direct {v0, v1, p0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;-><init>(Ljava/lang/String;Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;)V

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->encode(Ljava/io/DataOutputStream;)V

    return-void
.end method


# virtual methods
.method encode(Ljava/io/DataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/Utils;->writeShortString(Ljava/io/DataOutputStream;Ljava/lang/String;)V

    .line 73
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    invoke-virtual {v0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;->encode(Ljava/io/DataOutputStream;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 81
    :cond_1
    check-cast p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;

    .line 83
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 84
    :cond_2
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    iget-object p1, p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_3
    :goto_0
    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 90
    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Header{name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/Header;->value:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
