.class public Lorg/minidns/constants/DnsRootServer;
.super Ljava/lang/Object;
.source "DnsRootServer.java"


# static fields
.field protected static final IPV4_ROOT_SERVERS:[Ljava/net/Inet4Address;

.field private static final IPV4_ROOT_SERVER_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/net/Inet4Address;",
            ">;"
        }
    .end annotation
.end field

.field protected static final IPV6_ROOT_SERVERS:[Ljava/net/Inet6Address;

.field private static final IPV6_ROOT_SERVER_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/net/Inet6Address;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/minidns/constants/DnsRootServer;->IPV4_ROOT_SERVER_MAP:Ljava/util/Map;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/minidns/constants/DnsRootServer;->IPV6_ROOT_SERVER_MAP:Ljava/util/Map;

    const/16 v0, 0xd

    .line 27
    new-array v1, v0, [Ljava/net/Inet4Address;

    const/16 v2, 0x61

    const/16 v3, 0xc6

    const/16 v4, 0x29

    const/4 v5, 0x0

    const/4 v6, 0x4

    .line 28
    invoke-static {v2, v3, v4, v5, v6}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v4

    aput-object v4, v1, v5

    const/16 v4, 0x4f

    const/16 v7, 0xc9

    const/16 v8, 0x62

    const/16 v9, 0xc0

    const/16 v10, 0xe4

    .line 29
    invoke-static {v8, v9, v10, v4, v7}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v1, v7

    const/16 v4, 0x63

    const/16 v8, 0x21

    const/16 v10, 0xc

    .line 30
    invoke-static {v4, v9, v8, v6, v10}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v4

    const/4 v11, 0x2

    aput-object v4, v1, v11

    const/16 v4, 0x5b

    const/16 v12, 0x64

    const/16 v13, 0xc7

    const/4 v14, 0x7

    .line 31
    invoke-static {v12, v13, v14, v4, v0}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, v1, v4

    const/16 v0, 0x65

    const/16 v12, 0xcb

    const/16 v15, 0xe6

    const/16 v4, 0xa

    .line 32
    invoke-static {v0, v9, v12, v15, v4}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    aput-object v0, v1, v6

    const/16 v0, 0x66

    const/16 v12, 0xf1

    const/4 v15, 0x5

    .line 33
    invoke-static {v0, v9, v15, v15, v12}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    aput-object v0, v1, v15

    const/16 v0, 0x67

    const/16 v12, 0x70

    const/16 v15, 0x24

    .line 34
    invoke-static {v0, v9, v12, v15, v6}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/4 v12, 0x6

    aput-object v0, v1, v12

    const/16 v0, 0xbe

    const/16 v12, 0x35

    const/16 v6, 0x68

    .line 35
    invoke-static {v6, v3, v2, v0, v12}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    aput-object v0, v1, v14

    const/16 v0, 0x94

    const/16 v2, 0x11

    const/16 v3, 0x69

    .line 36
    invoke-static {v3, v9, v15, v0, v2}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/16 v2, 0x8

    aput-object v0, v1, v2

    const/16 v0, 0x80

    const/16 v3, 0x1e

    const/16 v6, 0x6a

    const/16 v12, 0x3a

    .line 37
    invoke-static {v6, v9, v12, v0, v3}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/16 v3, 0x9

    aput-object v0, v1, v3

    const/16 v0, 0xe

    const/16 v6, 0x81

    const/16 v9, 0x6b

    const/16 v12, 0xc1

    .line 38
    invoke-static {v9, v12, v5, v0, v6}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    aput-object v0, v1, v4

    const/16 v0, 0x53

    const/16 v6, 0x2a

    const/16 v9, 0x6c

    .line 39
    invoke-static {v9, v13, v14, v0, v6}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/16 v6, 0xb

    aput-object v0, v1, v6

    const/16 v0, 0xca

    const/16 v6, 0x1b

    const/16 v9, 0x6d

    .line 40
    invoke-static {v9, v0, v10, v6, v8}, Lorg/minidns/constants/DnsRootServer;->rootServerInet4Address(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    aput-object v0, v1, v10

    sput-object v1, Lorg/minidns/constants/DnsRootServer;->IPV4_ROOT_SERVERS:[Ljava/net/Inet4Address;

    .line 43
    new-array v0, v4, [Ljava/net/Inet6Address;

    const/16 v23, 0x2

    const/16 v24, 0x30

    const/16 v16, 0x61

    const/16 v17, 0x2001

    const/16 v18, 0x503

    const v19, 0xba3e

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    .line 44
    invoke-static/range {v16 .. v24}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v5

    const/16 v23, 0x0

    const/16 v24, 0xb

    const/16 v16, 0x62

    const/16 v18, 0x500

    const/16 v19, 0x84

    .line 45
    invoke-static/range {v16 .. v24}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v7

    const/16 v24, 0xc

    const/16 v16, 0x63

    const/16 v19, 0x2

    .line 46
    invoke-static/range {v16 .. v24}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v11

    const/16 v24, 0xd

    const/16 v16, 0x64

    const/16 v19, 0x2d

    .line 47
    invoke-static/range {v16 .. v24}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const/4 v12, 0x0

    const/16 v13, 0xf

    const/16 v5, 0x66

    const/16 v6, 0x2001

    const/16 v7, 0x500

    const/16 v8, 0x2f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 48
    invoke-static/range {v5 .. v13}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    const/16 v13, 0x53

    const/16 v5, 0x68

    const/4 v8, 0x1

    .line 49
    invoke-static/range {v5 .. v13}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    const/16 v5, 0x69

    const/16 v7, 0x7fe

    const/4 v8, 0x0

    .line 50
    invoke-static/range {v5 .. v13}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v0, v4

    const/4 v12, 0x2

    const/16 v13, 0x30

    const/16 v5, 0x6a

    const/16 v7, 0x503

    const/16 v8, 0xc27

    .line 51
    invoke-static/range {v5 .. v13}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v14

    const/16 v12, 0x42

    const/16 v4, 0x6c

    const/16 v5, 0x2001

    const/16 v6, 0x500

    const/4 v7, 0x3

    const/4 v8, 0x0

    .line 52
    invoke-static/range {v4 .. v12}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v12, 0x35

    const/16 v4, 0x6d

    const/16 v6, 0xdc3

    const/4 v7, 0x0

    .line 53
    invoke-static/range {v4 .. v12}, Lorg/minidns/constants/DnsRootServer;->rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;

    move-result-object v1

    aput-object v1, v0, v3

    sput-object v0, Lorg/minidns/constants/DnsRootServer;->IPV6_ROOT_SERVERS:[Ljava/net/Inet6Address;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getIpv4RootServerById(C)Ljava/net/Inet4Address;
    .locals 1

    .line 100
    sget-object v0, Lorg/minidns/constants/DnsRootServer;->IPV4_ROOT_SERVER_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/net/Inet4Address;

    return-object p0
.end method

.method public static getIpv6RootServerById(C)Ljava/net/Inet6Address;
    .locals 1

    .line 104
    sget-object v0, Lorg/minidns/constants/DnsRootServer;->IPV6_ROOT_SERVER_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/net/Inet6Address;

    return-object p0
.end method

.method public static getRandomIpv4RootServer(Ljava/util/Random;)Ljava/net/Inet4Address;
    .locals 2

    .line 92
    sget-object v0, Lorg/minidns/constants/DnsRootServer;->IPV4_ROOT_SERVERS:[Ljava/net/Inet4Address;

    array-length v1, v0

    invoke-virtual {p0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static getRandomIpv6RootServer(Ljava/util/Random;)Ljava/net/Inet6Address;
    .locals 2

    .line 96
    sget-object v0, Lorg/minidns/constants/DnsRootServer;->IPV6_ROOT_SERVERS:[Ljava/net/Inet6Address;

    array-length v1, v0

    invoke-virtual {p0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method private static rootServerInet4Address(CIIII)Ljava/net/Inet4Address;
    .locals 3

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".root-servers.net"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    int-to-byte p1, p1

    int-to-byte p2, p2

    int-to-byte p3, p3

    int-to-byte p4, p4

    const/4 v1, 0x4

    .line 60
    :try_start_0
    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    const/4 p1, 0x1

    aput-byte p2, v1, p1

    const/4 p1, 0x2

    aput-byte p3, v1, p1

    const/4 p1, 0x3

    aput-byte p4, v1, p1

    invoke-static {v0, v1}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object p1

    check-cast p1, Ljava/net/Inet4Address;

    .line 62
    sget-object p2, Lorg/minidns/constants/DnsRootServer;->IPV4_ROOT_SERVER_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 65
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static rootServerInet6Address(CIIIIIIII)Ljava/net/Inet6Address;
    .locals 18

    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    .line 73
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v9, p0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ".root-servers.net"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    shr-int/lit8 v10, v0, 0x8

    int-to-byte v10, v10

    int-to-byte v0, v0

    shr-int/lit8 v11, v1, 0x8

    int-to-byte v11, v11

    int-to-byte v1, v1

    shr-int/lit8 v12, v2, 0x8

    int-to-byte v12, v12

    int-to-byte v2, v2

    shr-int/lit8 v13, v3, 0x8

    int-to-byte v13, v13

    int-to-byte v3, v3

    shr-int/lit8 v14, v4, 0x8

    int-to-byte v14, v14

    int-to-byte v4, v4

    shr-int/lit8 v15, v5, 0x8

    int-to-byte v15, v15

    int-to-byte v5, v5

    shr-int/lit8 v9, v6, 0x8

    int-to-byte v9, v9

    int-to-byte v6, v6

    move-object/from16 v16, v8

    shr-int/lit8 v8, v7, 0x8

    int-to-byte v8, v8

    int-to-byte v7, v7

    move/from16 p1, v7

    const/16 v7, 0x10

    .line 75
    :try_start_0
    new-array v7, v7, [B

    const/16 v17, 0x0

    aput-byte v10, v7, v17

    const/4 v10, 0x1

    aput-byte v0, v7, v10

    const/4 v0, 0x2

    aput-byte v11, v7, v0

    const/4 v0, 0x3

    aput-byte v1, v7, v0

    const/4 v0, 0x4

    aput-byte v12, v7, v0

    const/4 v0, 0x5

    aput-byte v2, v7, v0

    const/4 v0, 0x6

    aput-byte v13, v7, v0

    const/4 v0, 0x7

    aput-byte v3, v7, v0

    const/16 v0, 0x8

    aput-byte v14, v7, v0

    const/16 v0, 0x9

    aput-byte v4, v7, v0

    const/16 v0, 0xa

    aput-byte v15, v7, v0

    const/16 v0, 0xb

    aput-byte v5, v7, v0

    const/16 v0, 0xc

    aput-byte v9, v7, v0

    const/16 v0, 0xd

    aput-byte v6, v7, v0

    const/16 v0, 0xe

    aput-byte v8, v7, v0

    const/16 v0, 0xf

    aput-byte p1, v7, v0

    move-object/from16 v0, v16

    invoke-static {v0, v7}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    .line 83
    sget-object v1, Lorg/minidns/constants/DnsRootServer;->IPV6_ROOT_SERVER_MAP:Ljava/util/Map;

    invoke-static/range {p0 .. p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 86
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
