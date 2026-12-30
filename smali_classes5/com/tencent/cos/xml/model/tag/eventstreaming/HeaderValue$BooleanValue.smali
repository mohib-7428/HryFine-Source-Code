.class final Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;
.super Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;
.source "HeaderValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BooleanValue"
.end annotation


# instance fields
.field private final value:Z


# direct methods
.method private constructor <init>(Z)V
    .locals 0

    .line 185
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue;-><init>()V

    .line 186
    iput-boolean p1, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    return-void
.end method

.method synthetic constructor <init>(ZLcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$1;)V
    .locals 0

    .line 182
    invoke-direct {p0, p1}, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;-><init>(Z)V

    return-void
.end method


# virtual methods
.method encodeValue(Ljava/io/DataOutputStream;)V
    .locals 0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 209
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 211
    :cond_1
    check-cast p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;

    .line 213
    iget-boolean v2, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    iget-boolean p1, p1, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getBoolean()Z
    .locals 1

    .line 200
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    return v0
.end method

.method public getType()Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderType;
    .locals 1

    .line 191
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    if-eqz v0, :cond_0

    .line 192
    sget-object v0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderType;->TRUE:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderType;

    return-object v0

    .line 194
    :cond_0
    sget-object v0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderType;->FALSE:Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderType;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 218
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 227
    iget-boolean v0, p0, Lcom/tencent/cos/xml/model/tag/eventstreaming/HeaderValue$BooleanValue;->value:Z

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
