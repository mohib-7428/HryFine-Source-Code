.class public Lcom/tencent/cos/xml/utils/CRC64Calculator;
.super Ljava/lang/Object;
.source "CRC64Calculator.java"


# static fields
.field private static final GF2_DIM:I = 0x40

.field private static final INIT:J = -0x1L

.field private static final POLY:J = -0x3693a86a2878f0beL


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static combine(JJJ)J
    .locals 16

    move-wide/from16 v0, p0

    const-wide/16 v2, 0x0

    cmp-long v4, p4, v2

    if-nez v4, :cond_0

    return-wide v0

    :cond_0
    not-long v0, v0

    not-long v0, v0

    move-wide/from16 v4, p2

    not-long v4, v4

    const/16 v6, 0x40

    .line 61
    new-array v7, v6, [J

    .line 62
    new-array v8, v6, [J

    .line 63
    new-array v9, v6, [J

    const/4 v10, 0x0

    const-wide v11, -0x3693a86a2878f0beL    # -5.0564049839430436E45

    .line 66
    aput-wide v11, v7, v10

    const-wide/16 v10, 0x1

    const/4 v12, 0x1

    move-wide v14, v10

    move v13, v12

    :goto_0
    if-ge v13, v6, :cond_1

    .line 69
    aput-wide v14, v7, v13

    shl-long/2addr v14, v12

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 74
    :cond_1
    invoke-static {v8, v7}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixSquare([J[J)V

    .line 75
    invoke-static {v9, v8}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixSquare([J[J)V

    move-wide v6, v0

    move-wide/from16 v0, p4

    .line 80
    :cond_2
    invoke-static {v8, v9}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixSquare([J[J)V

    and-long v13, v0, v10

    cmp-long v13, v13, v2

    if-eqz v13, :cond_3

    .line 82
    invoke-static {v8, v6, v7}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixTimes([JJ)J

    move-result-wide v6

    :cond_3
    ushr-long v13, v0, v12

    cmp-long v15, v13, v2

    if-nez v15, :cond_4

    goto :goto_1

    .line 87
    :cond_4
    invoke-static {v9, v8}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixSquare([J[J)V

    and-long/2addr v13, v10

    cmp-long v13, v13, v2

    if-eqz v13, :cond_5

    .line 89
    invoke-static {v9, v6, v7}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixTimes([JJ)J

    move-result-wide v6

    :cond_5
    const/4 v13, 0x2

    ushr-long/2addr v0, v13

    cmp-long v13, v0, v2

    if-nez v13, :cond_2

    :goto_1
    xor-long v0, v6, v4

    not-long v0, v0

    return-wide v0
.end method

.method public static getCRC64(Ljava/io/InputStream;JJ)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide v0, p1

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 16
    invoke-virtual {p0, v0, v1}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long v2, v4, v2

    if-lez v2, :cond_0

    sub-long/2addr v0, v4

    goto :goto_0

    .line 18
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to skip "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_1
    new-instance p1, Lcom/tencent/cos/xml/utils/CRC64;

    invoke-direct {p1}, Lcom/tencent/cos/xml/utils/CRC64;-><init>()V

    const/16 p2, 0x2000

    .line 24
    new-array v0, p2, [B

    :goto_1
    cmp-long v1, v2, p3

    if-gez v1, :cond_3

    sub-long v4, p3, v2

    int-to-long v6, p2

    .line 28
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x0

    .line 29
    invoke-virtual {p0, v0, v5, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_2

    goto :goto_2

    .line 32
    :cond_2
    invoke-virtual {p1, v0, v5, v4}, Lcom/tencent/cos/xml/utils/CRC64;->update([BII)V

    int-to-long v4, v4

    add-long/2addr v2, v4

    goto :goto_1

    :cond_3
    :goto_2
    if-nez v1, :cond_4

    .line 40
    invoke-virtual {p1}, Lcom/tencent/cos/xml/utils/CRC64;->getValue()J

    move-result-wide p0

    return-wide p0

    .line 37
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected to read "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes but got "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static gf2MatrixSquare([J[J)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x40

    if-ge v0, v1, :cond_0

    .line 115
    aget-wide v1, p1, v0

    invoke-static {p1, v1, v2}, Lcom/tencent/cos/xml/utils/CRC64Calculator;->gf2MatrixTimes([JJ)J

    move-result-wide v1

    aput-wide v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static gf2MatrixTimes([JJ)J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v3, v0

    :goto_0
    cmp-long v5, p1, v0

    if-eqz v5, :cond_1

    const-wide/16 v5, 0x1

    and-long/2addr v5, p1

    cmp-long v5, v5, v0

    if-eqz v5, :cond_0

    .line 104
    aget-wide v5, p0, v2

    xor-long/2addr v3, v5

    :cond_0
    const/4 v5, 0x1

    ushr-long/2addr p1, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-wide v3
.end method
