.class public final Lorg/minidns/dnsname/DnsName;
.super Ljava/lang/Object;
.source "DnsName.java"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/CharSequence;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lorg/minidns/dnsname/DnsName;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final IN_ADDR_ARPA:Lorg/minidns/dnsname/DnsName;

.field public static final IP6_ARPA:Lorg/minidns/dnsname/DnsName;

.field private static final LABEL_SEP_REGEX:Ljava/lang/String; = "[.\u3002\uff0e\uff61]"

.field static final MAX_DNSNAME_LENGTH_IN_OCTETS:I = 0xff

.field public static final MAX_LABELS:I = 0x80

.field public static final ROOT:Lorg/minidns/dnsname/DnsName;

.field public static VALIDATE:Z = false

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final ace:Ljava/lang/String;

.field private transient bytes:[B

.field private transient domainpart:Ljava/lang/String;

.field private transient hashCode:I

.field private transient hostpart:Ljava/lang/String;

.field private transient idn:Ljava/lang/String;

.field private transient labels:[Lorg/minidns/dnslabel/DnsLabel;

.field private final rawAce:Ljava/lang/String;

.field private transient rawBytes:[B

.field private transient rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 68
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    const-string v1, "."

    invoke-direct {v0, v1}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    .line 70
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    const-string v1, "in-addr.arpa"

    invoke-direct {v0, v1}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/minidns/dnsname/DnsName;->IN_ADDR_ARPA:Lorg/minidns/dnsname/DnsName;

    .line 72
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    const-string v1, "ip6.arpa"

    invoke-direct {v0, v1}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/minidns/dnsname/DnsName;->IP6_ARPA:Lorg/minidns/dnsname/DnsName;

    const/4 v0, 0x1

    .line 77
    sput-boolean v0, Lorg/minidns/dnsname/DnsName;->VALIDATE:Z

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 112
    invoke-direct {p0, p1, v0}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Z)V
    .locals 3

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 109
    iput v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    .line 116
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    sget-object p1, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    iget-object p1, p1, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x2

    if-lt v0, v2, :cond_1

    .line 124
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2e

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    if-eqz p2, :cond_2

    .line 130
    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    goto :goto_0

    .line 132
    :cond_2
    invoke-static {p1}, Lorg/minidns/idna/MiniDnsIdna;->toASCII(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    .line 136
    :goto_0
    iget-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    .line 138
    sget-boolean p1, Lorg/minidns/dnsname/DnsName;->VALIDATE:Z

    if-nez p1, :cond_3

    return-void

    .line 143
    :cond_3
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->validateMaxDnsnameLengthInOctets()V

    return-void
.end method

.method private constructor <init>([Lorg/minidns/dnslabel/DnsLabel;Z)V
    .locals 4

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 109
    iput v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    .line 147
    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    .line 148
    array-length v0, p1

    new-array v0, v0, [Lorg/minidns/dnslabel/DnsLabel;

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    const/4 v0, 0x0

    move v1, v0

    .line 151
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_0

    .line 152
    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/minidns/dnslabel/DnsLabel;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    .line 153
    iget-object v2, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    aget-object v3, p1, v0

    invoke-virtual {v3}, Lorg/minidns/dnslabel/DnsLabel;->asLowercaseVariant()Lorg/minidns/dnslabel/DnsLabel;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 156
    :cond_0
    invoke-static {p1, v1}, Lorg/minidns/dnsname/DnsName;->labelsToString([Lorg/minidns/dnslabel/DnsLabel;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    .line 157
    iget-object p1, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    invoke-static {p1, v1}, Lorg/minidns/dnsname/DnsName;->labelsToString([Lorg/minidns/dnslabel/DnsLabel;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 162
    sget-boolean p1, Lorg/minidns/dnsname/DnsName;->VALIDATE:Z

    if-nez p1, :cond_1

    goto :goto_1

    .line 166
    :cond_1
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->validateMaxDnsnameLengthInOctets()V

    :cond_2
    :goto_1
    return-void
.end method

.method public static from(Ljava/lang/CharSequence;)Lorg/minidns/dnsname/DnsName;
    .locals 0

    .line 341
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/minidns/dnsname/DnsName;->from(Ljava/lang/String;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0
.end method

.method public static from(Ljava/lang/CharSequence;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;
    .locals 0

    .line 371
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/minidns/dnslabel/DnsLabel;->from(Ljava/lang/String;)Lorg/minidns/dnslabel/DnsLabel;

    move-result-object p0

    .line 372
    invoke-static {p0, p1}, Lorg/minidns/dnsname/DnsName;->from(Lorg/minidns/dnslabel/DnsLabel;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0
.end method

.method public static from(Ljava/lang/String;)Lorg/minidns/dnsname/DnsName;
    .locals 2

    .line 345
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method

.method public static from(Lorg/minidns/dnslabel/DnsLabel;Lorg/minidns/dnslabel/DnsLabel;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;
    .locals 4

    .line 385
    invoke-direct {p2}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 387
    iget-object v0, p2, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v0

    add-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Lorg/minidns/dnslabel/DnsLabel;

    const/4 v2, 0x0

    .line 388
    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 389
    iget-object p2, p2, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v0, p2

    aput-object p1, v1, v0

    .line 390
    array-length p1, p2

    const/4 p2, 0x1

    add-int/2addr p1, p2

    aput-object p0, v1, p1

    .line 391
    new-instance p0, Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, v1, p2}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object p0
.end method

.method public static from(Lorg/minidns/dnslabel/DnsLabel;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;
    .locals 5

    .line 376
    invoke-direct {p1}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 378
    iget-object v0, p1, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Lorg/minidns/dnslabel/DnsLabel;

    const/4 v3, 0x0

    .line 379
    array-length v4, v0

    invoke-static {v0, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 380
    iget-object p1, p1, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length p1, p1

    aput-object p0, v1, p1

    .line 381
    new-instance p0, Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, v1, v2}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object p0
.end method

.method public static from(Lorg/minidns/dnsname/DnsName;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;
    .locals 4

    .line 361
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 362
    invoke-direct {p1}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 364
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v0, v0

    iget-object v1, p1, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v2, v1

    add-int/2addr v0, v2

    new-array v0, v0, [Lorg/minidns/dnslabel/DnsLabel;

    .line 365
    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 366
    iget-object p0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    iget-object p1, p1, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length p1, p1

    array-length v1, p0

    invoke-static {p0, v3, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 367
    new-instance p0, Lorg/minidns/dnsname/DnsName;

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object p0
.end method

.method public static from([Ljava/lang/String;)Lorg/minidns/dnsname/DnsName;
    .locals 2

    .line 413
    invoke-static {p0}, Lorg/minidns/dnslabel/DnsLabel;->from([Ljava/lang/String;)[Lorg/minidns/dnslabel/DnsLabel;

    move-result-object p0

    .line 415
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object v0
.end method

.method public static varargs from([Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;
    .locals 8

    .line 396
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v4, p0, v2

    .line 397
    invoke-direct {v4}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 398
    iget-object v4, v4, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 401
    :cond_0
    new-array v0, v3, [Lorg/minidns/dnslabel/DnsLabel;

    .line 403
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    move v4, v1

    :goto_1
    if-ltz v2, :cond_1

    .line 404
    aget-object v5, p0, v2

    .line 405
    iget-object v6, v5, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v7, v6

    invoke-static {v6, v1, v0, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 406
    iget-object v5, v5, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 409
    :cond_1
    new-instance p0, Lorg/minidns/dnsname/DnsName;

    invoke-direct {p0, v0, v3}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object p0
.end method

.method private static getLabels(Ljava/lang/String;)[Lorg/minidns/dnslabel/DnsLabel;
    .locals 5

    .line 243
    const-string v0, "[.\u3002\uff0e\uff61]"

    const/16 v1, 0x80

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 246
    :goto_0
    array-length v2, v0

    div-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_0

    .line 247
    aget-object v2, v0, v1

    .line 248
    array-length v3, v0

    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, -0x1

    .line 249
    aget-object v4, v0, v3

    aput-object v4, v0, v1

    .line 250
    aput-object v2, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 254
    :cond_0
    :try_start_0
    invoke-static {v0}, Lorg/minidns/dnslabel/DnsLabel;->from([Ljava/lang/String;)[Lorg/minidns/dnslabel/DnsLabel;

    move-result-object p0
    :try_end_0
    .catch Lorg/minidns/dnslabel/DnsLabel$LabelToLongException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 256
    new-instance v1, Lorg/minidns/dnsname/InvalidDnsNameException$LabelTooLongException;

    iget-object v0, v0, Lorg/minidns/dnslabel/DnsLabel$LabelToLongException;->label:Ljava/lang/String;

    invoke-direct {v1, p0, v0}, Lorg/minidns/dnsname/InvalidDnsNameException$LabelTooLongException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1
.end method

.method private static labelsToString([Lorg/minidns/dnslabel/DnsLabel;I)Ljava/lang/String;
    .locals 3

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 171
    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_0

    .line 172
    aget-object v1, p0, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 175
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/io/DataInputStream;[B)Lorg/minidns/dnsname/DnsName;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    const/16 v2, 0xc0

    if-ne v1, v2, :cond_0

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x8

    .line 431
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result p0

    add-int/2addr v0, p0

    .line 432
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 433
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 434
    invoke-static {p1, v0, p0}, Lorg/minidns/dnsname/DnsName;->parse([BILjava/util/HashSet;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0

    :cond_0
    if-nez v0, :cond_1

    .line 437
    sget-object p0, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    return-object p0

    .line 439
    :cond_1
    new-array v0, v0, [B

    .line 440
    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 442
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 443
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    invoke-direct {v0, v1}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;)V

    .line 445
    invoke-static {p0, p1}, Lorg/minidns/dnsname/DnsName;->parse(Ljava/io/DataInputStream;[B)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    .line 446
    invoke-static {v0, p0}, Lorg/minidns/dnsname/DnsName;->from(Lorg/minidns/dnsname/DnsName;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0
.end method

.method private static parse([BILjava/util/HashSet;)Lorg/minidns/dnsname/DnsName;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lorg/minidns/dnsname/DnsName;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 460
    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0xff

    and-int/lit16 v2, v0, 0xc0

    const/16 v3, 0xc0

    if-ne v2, v3, :cond_1

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    .line 462
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/2addr v0, p1

    .line 463
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 466
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 467
    invoke-static {p0, v0, p2}, Lorg/minidns/dnsname/DnsName;->parse([BILjava/util/HashSet;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0

    .line 464
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cyclic offsets detected."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-nez v1, :cond_2

    .line 470
    sget-object p0, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    return-object p0

    .line 473
    :cond_2
    new-instance v0, Ljava/lang/String;

    add-int/lit8 p1, p1, 0x1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 474
    new-instance v2, Lorg/minidns/dnsname/DnsName;

    invoke-direct {v2, v0}, Lorg/minidns/dnsname/DnsName;-><init>(Ljava/lang/String;)V

    add-int/2addr p1, v1

    .line 476
    invoke-static {p0, p1, p2}, Lorg/minidns/dnsname/DnsName;->parse([BILjava/util/HashSet;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    .line 477
    invoke-static {v2, p0}, Lorg/minidns/dnsname/DnsName;->from(Lorg/minidns/dnsname/DnsName;Lorg/minidns/dnsname/DnsName;)Lorg/minidns/dnsname/DnsName;

    move-result-object p0

    return-object p0
.end method

.method private setBytesIfRequired()V
    .locals 1

    .line 210
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    if-eqz v0, :cond_0

    return-void

    .line 213
    :cond_0
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 214
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    invoke-static {v0}, Lorg/minidns/dnsname/DnsName;->toBytes([Lorg/minidns/dnslabel/DnsLabel;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    return-void
.end method

.method private setHostnameAndDomainpartIfRequired()V
    .locals 3

    .line 298
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->hostpart:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 300
    :cond_0
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    const-string v1, "[.\u3002\uff0e\uff61]"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 301
    aget-object v1, v0, v1

    iput-object v1, p0, Lorg/minidns/dnsname/DnsName;->hostpart:Ljava/lang/String;

    .line 302
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    .line 303
    aget-object v0, v0, v2

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->domainpart:Ljava/lang/String;

    goto :goto_0

    .line 305
    :cond_1
    const-string v0, ""

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->domainpart:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private setLabelsIfRequired()V
    .locals 1

    .line 231
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    if-eqz v0, :cond_0

    return-void

    .line 233
    :cond_0
    invoke-virtual {p0}, Lorg/minidns/dnsname/DnsName;->isRootLabel()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 234
    new-array v0, v0, [Lorg/minidns/dnslabel/DnsLabel;

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    return-void

    .line 238
    :cond_1
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-static {v0}, Lorg/minidns/dnsname/DnsName;->getLabels(Ljava/lang/String;)[Lorg/minidns/dnslabel/DnsLabel;

    move-result-object v0

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    .line 239
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    invoke-static {v0}, Lorg/minidns/dnsname/DnsName;->getLabels(Ljava/lang/String;)[Lorg/minidns/dnslabel/DnsLabel;

    move-result-object v0

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    return-void
.end method

.method private static toBytes([Lorg/minidns/dnslabel/DnsLabel;)[B
    .locals 3

    .line 218
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 219
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_0

    .line 220
    aget-object v2, p0, v1

    invoke-virtual {v2, v0}, Lorg/minidns/dnslabel/DnsLabel;->writeToBoas(Ljava/io/ByteArrayOutputStream;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 223
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 227
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private validateMaxDnsnameLengthInOctets()V
    .locals 3

    .line 179
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 180
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    array-length v0, v0

    const/16 v1, 0xff

    if-gt v0, v1, :cond_0

    return-void

    .line 181
    :cond_0
    new-instance v0, Lorg/minidns/dnsname/InvalidDnsNameException$DNSNameTooLongException;

    iget-object v1, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object v2, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    invoke-direct {v0, v1, v2}, Lorg/minidns/dnsname/InvalidDnsNameException$DNSNameTooLongException;-><init>(Ljava/lang/String;[B)V

    throw v0
.end method


# virtual methods
.method public asIdn()Ljava/lang/String;
    .locals 1

    .line 265
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->idn:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 268
    :cond_0
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-static {v0}, Lorg/minidns/idna/MiniDnsIdna;->toUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->idn:Ljava/lang/String;

    return-object v0
.end method

.method public charAt(I)C
    .locals 1

    .line 327
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 49
    check-cast p1, Lorg/minidns/dnsname/DnsName;

    invoke-virtual {p0, p1}, Lorg/minidns/dnsname/DnsName;->compareTo(Lorg/minidns/dnsname/DnsName;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/minidns/dnsname/DnsName;)I
    .locals 1

    .line 482
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    iget-object p1, p1, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 489
    :cond_0
    instance-of v1, p1, Lorg/minidns/dnsname/DnsName;

    if-eqz v1, :cond_1

    .line 490
    check-cast p1, Lorg/minidns/dnsname/DnsName;

    .line 491
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 492
    invoke-direct {p1}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 493
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    iget-object p1, p1, Lorg/minidns/dnsname/DnsName;->bytes:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1

    :cond_1
    return v0
.end method

.method public getBytes()[B
    .locals 1

    .line 196
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 197
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getDomainpart()Ljava/lang/String;
    .locals 1

    .line 278
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setHostnameAndDomainpartIfRequired()V

    .line 279
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->domainpart:Ljava/lang/String;

    return-object v0
.end method

.method public getHostpart()Ljava/lang/String;
    .locals 1

    .line 288
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setHostnameAndDomainpartIfRequired()V

    .line 289
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->hostpart:Ljava/lang/String;

    return-object v0
.end method

.method public getHostpartLabel()Lorg/minidns/dnslabel/DnsLabel;
    .locals 2

    .line 293
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 294
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getLabel(I)Lorg/minidns/dnslabel/DnsLabel;
    .locals 1

    .line 557
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 558
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getLabelCount()I
    .locals 1

    .line 540
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 541
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v0, v0

    return v0
.end method

.method public getLabels()[Lorg/minidns/dnslabel/DnsLabel;
    .locals 1

    .line 551
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 552
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    invoke-virtual {v0}, [Lorg/minidns/dnslabel/DnsLabel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/minidns/dnslabel/DnsLabel;

    return-object v0
.end method

.method public getParent()Lorg/minidns/dnsname/DnsName;
    .locals 1

    .line 604
    invoke-virtual {p0}, Lorg/minidns/dnsname/DnsName;->isRootLabel()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    return-object v0

    .line 605
    :cond_0
    invoke-virtual {p0}, Lorg/minidns/dnsname/DnsName;->getLabelCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/minidns/dnsname/DnsName;->stripToLabels(I)Lorg/minidns/dnsname/DnsName;

    move-result-object v0

    return-object v0
.end method

.method public getRawAce()Ljava/lang/String;
    .locals 1

    .line 261
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawAce:Ljava/lang/String;

    return-object v0
.end method

.method public getRawBytes()[B
    .locals 1

    .line 201
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawBytes:[B

    if-nez v0, :cond_0

    .line 202
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 203
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    invoke-static {v0}, Lorg/minidns/dnsname/DnsName;->toBytes([Lorg/minidns/dnslabel/DnsLabel;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawBytes:[B

    .line 206
    :cond_0
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawBytes:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getRawLabels()[Lorg/minidns/dnslabel/DnsLabel;
    .locals 1

    .line 568
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 569
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    invoke-virtual {v0}, [Lorg/minidns/dnslabel/DnsLabel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/minidns/dnslabel/DnsLabel;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 501
    iget v0, p0, Lorg/minidns/dnsname/DnsName;->hashCode:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/minidns/dnsname/DnsName;->isRootLabel()Z

    move-result v0

    if-nez v0, :cond_0

    .line 502
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 503
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iput v0, p0, Lorg/minidns/dnsname/DnsName;->hashCode:I

    .line 505
    :cond_0
    iget v0, p0, Lorg/minidns/dnsname/DnsName;->hashCode:I

    return v0
.end method

.method public isChildOf(Lorg/minidns/dnsname/DnsName;)Z
    .locals 4

    .line 525
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 526
    invoke-direct {p1}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 528
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v0, v0

    iget-object v1, p1, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    move v0, v2

    .line 531
    :goto_0
    iget-object v1, p1, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v3, v1

    if-ge v0, v3, :cond_2

    .line 532
    iget-object v3, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    aget-object v3, v3, v0

    aget-object v1, v1, v0

    invoke-virtual {v3, v1}, Lorg/minidns/dnslabel/DnsLabel;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public isDirectChildOf(Lorg/minidns/dnsname/DnsName;)Z
    .locals 5

    .line 509
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 510
    invoke-direct {p1}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 511
    iget-object v0, p1, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v0, v0

    .line 513
    iget-object v1, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    if-eq v1, v0, :cond_0

    return v3

    :cond_0
    move v0, v3

    .line 516
    :goto_0
    iget-object v1, p1, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v4, v1

    if-ge v0, v4, :cond_2

    .line 517
    iget-object v4, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    aget-object v4, v4, v0

    aget-object v1, v1, v0

    invoke-virtual {v4, v1}, Lorg/minidns/dnslabel/DnsLabel;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public isRootLabel()Z
    .locals 2

    .line 609
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public length()I
    .locals 1

    .line 322
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public size()I
    .locals 1

    .line 310
    iget v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    if-gez v0, :cond_1

    .line 311
    invoke-virtual {p0}, Lorg/minidns/dnsname/DnsName;->isRootLabel()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 312
    iput v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    goto :goto_0

    .line 314
    :cond_0
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    .line 317
    :cond_1
    :goto_0
    iget v0, p0, Lorg/minidns/dnsname/DnsName;->size:I

    return v0
.end method

.method public stripToLabels(I)Lorg/minidns/dnsname/DnsName;
    .locals 2

    .line 573
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setLabelsIfRequired()V

    .line 575
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->labels:[Lorg/minidns/dnslabel/DnsLabel;

    array-length v1, v0

    if-gt p1, v1, :cond_2

    .line 579
    array-length v0, v0

    if-ne p1, v0, :cond_0

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    .line 584
    sget-object p1, Lorg/minidns/dnsname/DnsName;->ROOT:Lorg/minidns/dnsname/DnsName;

    return-object p1

    .line 587
    :cond_1
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->rawLabels:[Lorg/minidns/dnslabel/DnsLabel;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/minidns/dnslabel/DnsLabel;

    .line 589
    new-instance v0, Lorg/minidns/dnsname/DnsName;

    invoke-direct {v0, p1, v1}, Lorg/minidns/dnsname/DnsName;-><init>([Lorg/minidns/dnslabel/DnsLabel;Z)V

    return-object v0

    .line 576
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 1

    .line 332
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 337
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->ace:Ljava/lang/String;

    return-object v0
.end method

.method public writeToStream(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-direct {p0}, Lorg/minidns/dnsname/DnsName;->setBytesIfRequired()V

    .line 187
    iget-object v0, p0, Lorg/minidns/dnsname/DnsName;->bytes:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
