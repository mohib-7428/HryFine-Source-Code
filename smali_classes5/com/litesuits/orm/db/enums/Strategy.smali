.class public final enum Lcom/litesuits/orm/db/enums/Strategy;
.super Ljava/lang/Enum;
.source "Strategy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/litesuits/orm/db/enums/Strategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/litesuits/orm/db/enums/Strategy;

.field public static final enum ABORT:Lcom/litesuits/orm/db/enums/Strategy;

.field public static final enum FAIL:Lcom/litesuits/orm/db/enums/Strategy;

.field public static final enum IGNORE:Lcom/litesuits/orm/db/enums/Strategy;

.field public static final enum REPLACE:Lcom/litesuits/orm/db/enums/Strategy;

.field public static final enum ROLLBACK:Lcom/litesuits/orm/db/enums/Strategy;


# instance fields
.field public sql:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 4
    new-instance v0, Lcom/litesuits/orm/db/enums/Strategy;

    const/4 v1, 0x0

    const-string v2, " ROLLBACK "

    const-string v3, "ROLLBACK"

    invoke-direct {v0, v3, v1, v2}, Lcom/litesuits/orm/db/enums/Strategy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/litesuits/orm/db/enums/Strategy;->ROLLBACK:Lcom/litesuits/orm/db/enums/Strategy;

    .line 5
    new-instance v1, Lcom/litesuits/orm/db/enums/Strategy;

    const/4 v2, 0x1

    const-string v3, " ABORT "

    const-string v4, "ABORT"

    invoke-direct {v1, v4, v2, v3}, Lcom/litesuits/orm/db/enums/Strategy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/litesuits/orm/db/enums/Strategy;->ABORT:Lcom/litesuits/orm/db/enums/Strategy;

    .line 6
    new-instance v2, Lcom/litesuits/orm/db/enums/Strategy;

    const/4 v3, 0x2

    const-string v4, " FAIL "

    const-string v5, "FAIL"

    invoke-direct {v2, v5, v3, v4}, Lcom/litesuits/orm/db/enums/Strategy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/litesuits/orm/db/enums/Strategy;->FAIL:Lcom/litesuits/orm/db/enums/Strategy;

    .line 7
    new-instance v3, Lcom/litesuits/orm/db/enums/Strategy;

    const/4 v4, 0x3

    const-string v5, " IGNORE "

    const-string v6, "IGNORE"

    invoke-direct {v3, v6, v4, v5}, Lcom/litesuits/orm/db/enums/Strategy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/litesuits/orm/db/enums/Strategy;->IGNORE:Lcom/litesuits/orm/db/enums/Strategy;

    .line 8
    new-instance v4, Lcom/litesuits/orm/db/enums/Strategy;

    const/4 v5, 0x4

    const-string v6, " REPLACE "

    const-string v7, "REPLACE"

    invoke-direct {v4, v7, v5, v6}, Lcom/litesuits/orm/db/enums/Strategy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/litesuits/orm/db/enums/Strategy;->REPLACE:Lcom/litesuits/orm/db/enums/Strategy;

    .line 3
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/litesuits/orm/db/enums/Strategy;

    move-result-object v0

    sput-object v0, Lcom/litesuits/orm/db/enums/Strategy;->$VALUES:[Lcom/litesuits/orm/db/enums/Strategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 11
    iput-object p3, p0, Lcom/litesuits/orm/db/enums/Strategy;->sql:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/litesuits/orm/db/enums/Strategy;
    .locals 1

    .line 3
    const-class v0, Lcom/litesuits/orm/db/enums/Strategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/litesuits/orm/db/enums/Strategy;

    return-object p0
.end method

.method public static values()[Lcom/litesuits/orm/db/enums/Strategy;
    .locals 1

    .line 3
    sget-object v0, Lcom/litesuits/orm/db/enums/Strategy;->$VALUES:[Lcom/litesuits/orm/db/enums/Strategy;

    invoke-virtual {v0}, [Lcom/litesuits/orm/db/enums/Strategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/litesuits/orm/db/enums/Strategy;

    return-object v0
.end method


# virtual methods
.method public getSql()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/litesuits/orm/db/enums/Strategy;->sql:Ljava/lang/String;

    return-object v0
.end method
