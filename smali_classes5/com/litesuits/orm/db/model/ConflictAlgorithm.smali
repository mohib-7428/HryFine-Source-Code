.class public final enum Lcom/litesuits/orm/db/model/ConflictAlgorithm;
.super Ljava/lang/Enum;
.source "ConflictAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/litesuits/orm/db/model/ConflictAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum Abort:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum Fail:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum Ignore:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum None:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum Replace:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

.field public static final enum Rollback:Lcom/litesuits/orm/db/model/ConflictAlgorithm;


# instance fields
.field private algorithm:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 13
    new-instance v0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v1, 0x0

    const-string v2, " "

    const-string v3, "None"

    invoke-direct {v0, v3, v1, v2}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->None:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 21
    new-instance v1, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v2, 0x1

    const-string v3, " OR ROLLBACK "

    const-string v4, "Rollback"

    invoke-direct {v1, v4, v2, v3}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->Rollback:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 30
    new-instance v2, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v3, 0x2

    const-string v4, " OR ABORT "

    const-string v5, "Abort"

    invoke-direct {v2, v5, v3, v4}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->Abort:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 39
    new-instance v3, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v4, 0x3

    const-string v5, " OR FAIL "

    const-string v6, "Fail"

    invoke-direct {v3, v6, v4, v5}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->Fail:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 48
    new-instance v4, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v5, 0x4

    const-string v6, " OR IGNORE "

    const-string v7, "Ignore"

    invoke-direct {v4, v7, v5, v6}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->Ignore:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 58
    new-instance v5, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    const/4 v6, 0x5

    const-string v7, " OR REPLACE "

    const-string v8, "Replace"

    invoke-direct {v5, v8, v6, v7}, Lcom/litesuits/orm/db/model/ConflictAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->Replace:Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    .line 7
    filled-new-array/range {v0 .. v5}, [Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->$VALUES:[Lcom/litesuits/orm/db/model/ConflictAlgorithm;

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

    .line 62
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 63
    iput-object p3, p0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->algorithm:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/litesuits/orm/db/model/ConflictAlgorithm;
    .locals 1

    .line 7
    const-class v0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    return-object p0
.end method

.method public static values()[Lcom/litesuits/orm/db/model/ConflictAlgorithm;
    .locals 1

    .line 7
    sget-object v0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->$VALUES:[Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    invoke-virtual {v0}, [Lcom/litesuits/orm/db/model/ConflictAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/litesuits/orm/db/model/ConflictAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/litesuits/orm/db/model/ConflictAlgorithm;->algorithm:Ljava/lang/String;

    return-object v0
.end method
