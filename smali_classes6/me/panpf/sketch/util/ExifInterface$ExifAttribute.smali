.class Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
.super Ljava/lang/Object;
.source "ExifInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/ExifInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExifAttribute"
.end annotation


# instance fields
.field public final bytes:[B

.field public final format:I

.field public final numberOfComponents:I


# direct methods
.method private constructor <init>(II[B)V
    .locals 0

    .line 800
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 801
    iput p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->format:I

    .line 802
    iput p2, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    .line 803
    iput-object p3, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    return-void
.end method

.method synthetic constructor <init>(II[BLme/panpf/sketch/util/ExifInterface$1;)V
    .locals 0

    .line 795
    invoke-direct {p0, p1, p2, p3}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-void
.end method

.method static synthetic access$700(Lme/panpf/sketch/util/ExifInterface$ExifAttribute;Ljava/nio/ByteOrder;)Ljava/lang/Object;
    .locals 0

    .line 795
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->getValue(Ljava/nio/ByteOrder;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static createByte(Ljava/lang/String;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 5

    .line 850
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x31

    if-gt v2, v4, :cond_0

    .line 851
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    sub-int/2addr p0, v3

    int-to-byte p0, p0

    new-array v2, v1, [B

    aput-byte p0, v2, v0

    .line 852
    new-instance p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    invoke-direct {p0, v1, v1, v2}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p0

    .line 854
    :cond_0
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$100()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 855
    new-instance v0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length v2, p0

    invoke-direct {v0, v1, v2, p0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object v0
.end method

.method public static createDouble(DLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 2

    const/4 v0, 0x1

    .line 904
    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide p0, v0, v1

    invoke-static {v0, p2}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createDouble([DLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createDouble([DLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 5

    .line 895
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/16 v1, 0xc

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 894
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 896
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 897
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-wide v3, p0, v2

    .line 898
    invoke-virtual {v0, v3, v4}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 900
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method public static createSLong(ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 0

    .line 845
    filled-new-array {p0}, [I

    move-result-object p0

    invoke-static {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createSLong([ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createSLong([ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 4

    .line 836
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/16 v1, 0x9

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 835
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 837
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 838
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget v3, p0, v2

    .line 839
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 841
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method public static createSRational(Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 2

    const/4 v0, 0x1

    .line 890
    new-array v0, v0, [Lme/panpf/sketch/util/ExifInterface$Rational;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createSRational([Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createSRational([Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 6

    .line 880
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/16 v1, 0xa

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 879
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 881
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 882
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-object v3, p0, v2

    .line 883
    iget-wide v4, v3, Lme/panpf/sketch/util/ExifInterface$Rational;->numerator:J

    long-to-int v4, v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 884
    iget-wide v3, v3, Lme/panpf/sketch/util/ExifInterface$Rational;->denominator:J

    long-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 886
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method public static createString(Ljava/lang/String;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 3

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$100()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 860
    new-instance v0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    const/4 v1, 0x2

    array-length v2, p0

    invoke-direct {v0, v1, v2, p0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object v0
.end method

.method public static createULong(JLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 2

    const/4 v0, 0x1

    .line 831
    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide p0, v0, v1

    invoke-static {v0, p2}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createULong([JLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createULong([JLjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 5

    .line 822
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/4 v1, 0x4

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 821
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 823
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 824
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-wide v3, p0, v2

    long-to-int v3, v3

    .line 825
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 827
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method public static createURational(Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 2

    const/4 v0, 0x1

    .line 875
    new-array v0, v0, [Lme/panpf/sketch/util/ExifInterface$Rational;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createURational([Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createURational([Lme/panpf/sketch/util/ExifInterface$Rational;Ljava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 6

    .line 865
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/4 v1, 0x5

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 864
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 866
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 867
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-object v3, p0, v2

    .line 868
    iget-wide v4, v3, Lme/panpf/sketch/util/ExifInterface$Rational;->numerator:J

    long-to-int v4, v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 869
    iget-wide v3, v3, Lme/panpf/sketch/util/ExifInterface$Rational;->denominator:J

    long-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 871
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method public static createUShort(ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 0

    .line 817
    filled-new-array {p0}, [I

    move-result-object p0

    invoke-static {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->createUShort([ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    move-result-object p0

    return-object p0
.end method

.method public static createUShort([ILjava/nio/ByteOrder;)Lme/panpf/sketch/util/ExifInterface$ExifAttribute;
    .locals 4

    .line 808
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    const/4 v1, 0x3

    aget v0, v0, v1

    array-length v2, p0

    mul-int/2addr v0, v2

    new-array v0, v0, [B

    .line 807
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 809
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 810
    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget v3, p0, v2

    int-to-short v3, v3

    .line 811
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 813
    :cond_0
    new-instance p1, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;

    array-length p0, p0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;-><init>(II[B)V

    return-object p1
.end method

.method private getValue(Ljava/nio/ByteOrder;)Ljava/lang/Object;
    .locals 12

    .line 913
    const-string v0, "IOException occurred while closing InputStream"

    const-string v1, "ExifInterface"

    const/4 v2, 0x0

    .line 915
    :try_start_0
    new-instance v3, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;

    iget-object v4, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    invoke-direct {v3, v4}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_d
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 916
    :try_start_1
    invoke-virtual {v3, p1}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 917
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->format:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_c
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    .line 1026
    :try_start_2
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_b

    goto/16 :goto_18

    .line 1011
    :pswitch_0
    :try_start_3
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [D

    .line 1012
    :goto_0
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_0

    .line 1013
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readDouble()D

    move-result-wide v5

    aput-wide v5, p1, v4
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_c
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1026
    :cond_0
    :try_start_4
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-object p1

    .line 1004
    :pswitch_1
    :try_start_5
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [D

    .line 1005
    :goto_2
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_1

    .line 1006
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readFloat()F

    move-result v5

    float-to-double v5, v5

    aput-wide v5, p1, v4
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_c
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1026
    :cond_1
    :try_start_6
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    :catch_1
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    return-object p1

    .line 995
    :pswitch_2
    :try_start_7
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    .line 996
    :goto_4
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_2

    .line 997
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readInt()I

    move-result v5

    int-to-long v7, v5

    .line 998
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readInt()I

    move-result v5

    int-to-long v9, v5

    .line 999
    new-instance v5, Lme/panpf/sketch/util/ExifInterface$Rational;

    const/4 v11, 0x0

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Lme/panpf/sketch/util/ExifInterface$Rational;-><init>(JJLme/panpf/sketch/util/ExifInterface$1;)V

    aput-object v5, p1, v4
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_c
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 1026
    :cond_2
    :try_start_8
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_5

    :catch_2
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5
    return-object p1

    .line 988
    :pswitch_3
    :try_start_9
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [I

    .line 989
    :goto_6
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_3

    .line 990
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readInt()I

    move-result v5

    aput v5, p1, v4
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_c
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 1026
    :cond_3
    :try_start_a
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    goto :goto_7

    :catch_3
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_7
    return-object p1

    .line 981
    :pswitch_4
    :try_start_b
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [I

    .line 982
    :goto_8
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_4

    .line 983
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readShort()S

    move-result v5

    aput v5, p1, v4
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_c
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 1026
    :cond_4
    :try_start_c
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_4

    goto :goto_9

    :catch_4
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_9
    return-object p1

    .line 972
    :pswitch_5
    :try_start_d
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    .line 973
    :goto_a
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_5

    .line 974
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readUnsignedInt()J

    move-result-wide v7

    .line 975
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readUnsignedInt()J

    move-result-wide v9

    .line 976
    new-instance v5, Lme/panpf/sketch/util/ExifInterface$Rational;

    const/4 v11, 0x0

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Lme/panpf/sketch/util/ExifInterface$Rational;-><init>(JJLme/panpf/sketch/util/ExifInterface$1;)V

    aput-object v5, p1, v4
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_c
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 1026
    :cond_5
    :try_start_e
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_5

    goto :goto_b

    :catch_5
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_b
    return-object p1

    .line 965
    :pswitch_6
    :try_start_f
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [J

    .line 966
    :goto_c
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_6

    .line 967
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readUnsignedInt()J

    move-result-wide v5

    aput-wide v5, p1, v4
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_c
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 1026
    :cond_6
    :try_start_10
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_6

    goto :goto_d

    :catch_6
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_d
    return-object p1

    .line 958
    :pswitch_7
    :try_start_11
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    new-array p1, p1, [I

    .line 959
    :goto_e
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_7

    .line 960
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->readUnsignedShort()I

    move-result v5

    aput v5, p1, v4
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_c
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 1026
    :cond_7
    :try_start_12
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_7

    goto :goto_f

    :catch_7
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_f
    return-object p1

    .line 929
    :pswitch_8
    :try_start_13
    iget p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$300()[B

    move-result-object v5

    array-length v5, v5

    if-lt p1, v5, :cond_a

    move p1, v4

    .line 931
    :goto_10
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$300()[B

    move-result-object v5

    array-length v5, v5

    if-ge p1, v5, :cond_9

    .line 932
    iget-object v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    aget-byte v5, v5, p1

    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$300()[B

    move-result-object v6

    aget-byte v6, v6, p1

    if-eq v5, v6, :cond_8

    goto :goto_11

    :cond_8
    add-int/lit8 p1, p1, 0x1

    goto :goto_10

    .line 938
    :cond_9
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$300()[B

    move-result-object p1

    array-length v4, p1

    .line 942
    :cond_a
    :goto_11
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 943
    :goto_12
    iget v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    if-ge v4, v5, :cond_d

    .line 944
    iget-object v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    aget-byte v5, v5, v4

    if-nez v5, :cond_b

    goto :goto_14

    :cond_b
    const/16 v6, 0x20

    if-lt v5, v6, :cond_c

    int-to-char v5, v5

    .line 949
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13

    :cond_c
    const/16 v5, 0x3f

    .line 951
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_13
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 955
    :cond_d
    :goto_14
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_c
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    .line 1026
    :try_start_14
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_8

    goto :goto_15

    :catch_8
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_15
    return-object p1

    .line 921
    :pswitch_9
    :try_start_15
    iget-object p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    array-length v5, p1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_e

    aget-byte p1, p1, v4

    if-ltz p1, :cond_e

    if-gt p1, v6, :cond_e

    .line 922
    new-instance p1, Ljava/lang/String;

    iget-object v5, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    aget-byte v5, v5, v4

    add-int/lit8 v5, v5, 0x30

    int-to-char v5, v5

    new-array v6, v6, [C

    aput-char v5, v6, v4

    invoke-direct {p1, v6}, Ljava/lang/String;-><init>([C)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_c
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    .line 1026
    :try_start_16
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_9

    goto :goto_16

    :catch_9
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_16
    return-object p1

    .line 924
    :cond_e
    :try_start_17
    new-instance p1, Ljava/lang/String;

    iget-object v4, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$100()Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {p1, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_c
    .catchall {:try_start_17 .. :try_end_17} :catchall_1

    .line 1026
    :try_start_18
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_a

    goto :goto_17

    :catch_a
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_17
    return-object p1

    :catch_b
    move-exception p1

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_18
    return-object v2

    :catch_c
    move-exception p1

    goto :goto_19

    :catchall_0
    move-exception p1

    goto :goto_1b

    :catch_d
    move-exception p1

    move-object v3, v2

    .line 1021
    :goto_19
    :try_start_19
    const-string v4, "IOException occurred during reading a value"

    invoke-static {v1, v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_1

    if-eqz v3, :cond_f

    .line 1026
    :try_start_1a
    invoke-virtual {v3}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_e

    goto :goto_1a

    :catch_e
    move-exception p1

    .line 1028
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    :goto_1a
    return-object v2

    :catchall_1
    move-exception p1

    move-object v2, v3

    :goto_1b
    if-eqz v2, :cond_10

    .line 1026
    :try_start_1b
    invoke-virtual {v2}, Lme/panpf/sketch/util/ExifInterface$ByteOrderedDataInputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_f

    goto :goto_1c

    :catch_f
    move-exception v2

    .line 1028
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1029
    :cond_10
    :goto_1c
    throw p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_9
        :pswitch_8
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getDoubleValue(Ljava/nio/ByteOrder;)D
    .locals 4

    .line 1035
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->getValue(Ljava/nio/ByteOrder;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 1039
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1040
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    .line 1042
    :cond_0
    instance-of v0, p1, [J

    const/4 v1, 0x0

    const-string v2, "There are more than one component"

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 1043
    check-cast p1, [J

    check-cast p1, [J

    .line 1044
    array-length v0, p1

    if-ne v0, v3, :cond_1

    .line 1045
    aget-wide v0, p1, v1

    long-to-double v0, v0

    return-wide v0

    .line 1047
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1049
    :cond_2
    instance-of v0, p1, [I

    if-eqz v0, :cond_4

    .line 1050
    check-cast p1, [I

    check-cast p1, [I

    .line 1051
    array-length v0, p1

    if-ne v0, v3, :cond_3

    .line 1052
    aget p1, p1, v1

    int-to-double v0, p1

    return-wide v0

    .line 1054
    :cond_3
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1056
    :cond_4
    instance-of v0, p1, [D

    if-eqz v0, :cond_6

    .line 1057
    check-cast p1, [D

    check-cast p1, [D

    .line 1058
    array-length v0, p1

    if-ne v0, v3, :cond_5

    .line 1059
    aget-wide v0, p1, v1

    return-wide v0

    .line 1061
    :cond_5
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1063
    :cond_6
    instance-of v0, p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    if-eqz v0, :cond_8

    .line 1064
    check-cast p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    check-cast p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    .line 1065
    array-length v0, p1

    if-ne v0, v3, :cond_7

    .line 1066
    aget-object p1, p1, v1

    invoke-virtual {p1}, Lme/panpf/sketch/util/ExifInterface$Rational;->calculate()D

    move-result-wide v0

    return-wide v0

    .line 1068
    :cond_7
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1070
    :cond_8
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Couldn\'t find a double value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1037
    :cond_9
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "NULL can\'t be converted to a double value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getIntValue(Ljava/nio/ByteOrder;)I
    .locals 4

    .line 1074
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->getValue(Ljava/nio/ByteOrder;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1078
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1079
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 1081
    :cond_0
    instance-of v0, p1, [J

    const/4 v1, 0x0

    const-string v2, "There are more than one component"

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 1082
    check-cast p1, [J

    check-cast p1, [J

    .line 1083
    array-length v0, p1

    if-ne v0, v3, :cond_1

    .line 1084
    aget-wide v0, p1, v1

    long-to-int p1, v0

    return p1

    .line 1086
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1088
    :cond_2
    instance-of v0, p1, [I

    if-eqz v0, :cond_4

    .line 1089
    check-cast p1, [I

    check-cast p1, [I

    .line 1090
    array-length v0, p1

    if-ne v0, v3, :cond_3

    .line 1091
    aget p1, p1, v1

    return p1

    .line 1093
    :cond_3
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1095
    :cond_4
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Couldn\'t find a integer value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1076
    :cond_5
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "NULL can\'t be converted to a integer value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getStringValue(Ljava/nio/ByteOrder;)Ljava/lang/String;
    .locals 7

    .line 1099
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->getValue(Ljava/nio/ByteOrder;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1103
    :cond_0
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 1104
    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 1107
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1108
    instance-of v2, p1, [J

    const-string v3, ","

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    .line 1109
    check-cast p1, [J

    check-cast p1, [J

    .line 1110
    :cond_2
    :goto_0
    array-length v0, p1

    if-ge v4, v0, :cond_3

    .line 1111
    aget-wide v5, p1, v4

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    .line 1112
    array-length v0, p1

    if-eq v4, v0, :cond_2

    .line 1113
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1116
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1118
    :cond_4
    instance-of v2, p1, [I

    if-eqz v2, :cond_7

    .line 1119
    check-cast p1, [I

    check-cast p1, [I

    .line 1120
    :cond_5
    :goto_1
    array-length v0, p1

    if-ge v4, v0, :cond_6

    .line 1121
    aget v0, p1, v4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    .line 1122
    array-length v0, p1

    if-eq v4, v0, :cond_5

    .line 1123
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1126
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1128
    :cond_7
    instance-of v2, p1, [D

    if-eqz v2, :cond_a

    .line 1129
    check-cast p1, [D

    check-cast p1, [D

    .line 1130
    :cond_8
    :goto_2
    array-length v0, p1

    if-ge v4, v0, :cond_9

    .line 1131
    aget-wide v5, p1, v4

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    .line 1132
    array-length v0, p1

    if-eq v4, v0, :cond_8

    .line 1133
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1136
    :cond_9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1138
    :cond_a
    instance-of v2, p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    if-eqz v2, :cond_d

    .line 1139
    check-cast p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    check-cast p1, [Lme/panpf/sketch/util/ExifInterface$Rational;

    .line 1140
    :cond_b
    :goto_3
    array-length v0, p1

    if-ge v4, v0, :cond_c

    .line 1141
    aget-object v0, p1, v4

    iget-wide v5, v0, Lme/panpf/sketch/util/ExifInterface$Rational;->numerator:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v0, 0x2f

    .line 1142
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1143
    aget-object v0, p1, v4

    iget-wide v5, v0, Lme/panpf/sketch/util/ExifInterface$Rational;->denominator:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    .line 1144
    array-length v0, p1

    if-eq v4, v0, :cond_b

    .line 1145
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1148
    :cond_c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    return-object v0
.end method

.method public size()I
    .locals 2

    .line 1154
    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$000()[I

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->format:I

    aget v0, v0, v1

    iget v1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->numberOfComponents:I

    mul-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lme/panpf/sketch/util/ExifInterface;->access$200()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->format:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data length:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lme/panpf/sketch/util/ExifInterface$ExifAttribute;->bytes:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
