.class Lcom/tencent/cos/xml/crypto/SecuredCEK;
.super Ljava/lang/Object;
.source "SecuredCEK.java"


# instance fields
.field private final encrypted:[B

.field private final keyWrapAlgorithm:Ljava/lang/String;

.field private final matdesc:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>([BLjava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->encrypted:[B

    .line 46
    iput-object p2, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->keyWrapAlgorithm:Ljava/lang/String;

    .line 47
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1, p3}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->matdesc:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method getEncrypted()[B
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->encrypted:[B

    return-object v0
.end method

.method getKeyWrapAlgorithm()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->keyWrapAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method getMaterialDescription()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/tencent/cos/xml/crypto/SecuredCEK;->matdesc:Ljava/util/Map;

    return-object v0
.end method
