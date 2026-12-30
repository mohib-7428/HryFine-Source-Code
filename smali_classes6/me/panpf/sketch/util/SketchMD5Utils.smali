.class public Lme/panpf/sketch/util/SketchMD5Utils;
.super Ljava/lang/Object;
.source "SketchMD5Utils.java"


# static fields
.field private static digestObjectPool:Lme/panpf/sketch/util/ObjectPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lme/panpf/sketch/util/ObjectPool<",
            "Ljava/security/MessageDigest;",
            ">;"
        }
    .end annotation
.end field

.field private static final hexDigits:[C


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x10

    .line 29
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lme/panpf/sketch/util/SketchMD5Utils;->hexDigits:[C

    .line 30
    new-instance v0, Lme/panpf/sketch/util/ObjectPool;

    new-instance v1, Lme/panpf/sketch/util/SketchMD5Utils$1;

    invoke-direct {v1}, Lme/panpf/sketch/util/SketchMD5Utils$1;-><init>()V

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/util/ObjectPool;-><init>(Lme/panpf/sketch/util/ObjectPool$ObjectFactory;I)V

    sput-object v0, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendHexPair(BLjava/lang/StringBuffer;)V
    .locals 2

    .line 97
    sget-object v0, Lme/panpf/sketch/util/SketchMD5Utils;->hexDigits:[C

    and-int/lit16 v1, p0, 0xf0

    shr-int/lit8 v1, v1, 0x4

    aget-char v1, v0, v1

    and-int/lit8 p0, p0, 0xf

    .line 100
    aget-char p0, v0, p0

    .line 101
    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 102
    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void
.end method

.method private static bufferToHex([BII)Ljava/lang/String;
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/StringBuffer;

    mul-int/lit8 v1, p2, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 90
    aget-byte v1, p0, p1

    invoke-static {v1, v0}, Lme/panpf/sketch/util/SketchMD5Utils;->appendHexPair(BLjava/lang/StringBuffer;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static md5(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    sget-object v0, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/MessageDigest;

    const/4 v1, 0x0

    .line 47
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p0, 0x2000

    .line 49
    :try_start_1
    new-array p0, p0, [B

    .line 51
    :goto_0
    invoke-virtual {v2, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v1, v3, :cond_0

    .line 52
    invoke-virtual {v0, p0, v4, v1}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 56
    array-length v1, p0

    invoke-static {p0, v4, v1}, Lme/panpf/sketch/util/SketchMD5Utils;->bufferToHex([BII)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    invoke-static {v2}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 60
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 61
    sget-object v1, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1, v0}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    return-object p0

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 58
    :goto_1
    invoke-static {v1}, Lme/panpf/sketch/util/SketchUtils;->close(Ljava/io/Closeable;)V

    .line 60
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 61
    sget-object v1, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1, v0}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    throw p0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 66
    sget-object v0, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v0}, Lme/panpf/sketch/util/ObjectPool;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/MessageDigest;

    .line 68
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 69
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 71
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 72
    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    .line 73
    new-array v1, v1, [C

    .line 75
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v5, p0, v3

    add-int/lit8 v6, v4, 0x1

    .line 76
    sget-object v7, Lme/panpf/sketch/util/SketchMD5Utils;->hexDigits:[C

    ushr-int/lit8 v8, v5, 0x4

    and-int/lit8 v8, v8, 0xf

    aget-char v8, v7, v8

    aput-char v8, v1, v4

    add-int/lit8 v4, v4, 0x2

    and-int/lit8 v5, v5, 0xf

    .line 77
    aget-char v5, v7, v5

    aput-char v5, v1, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    .line 81
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 82
    sget-object v1, Lme/panpf/sketch/util/SketchMD5Utils;->digestObjectPool:Lme/panpf/sketch/util/ObjectPool;

    invoke-virtual {v1, v0}, Lme/panpf/sketch/util/ObjectPool;->put(Ljava/lang/Object;)V

    return-object p0
.end method
