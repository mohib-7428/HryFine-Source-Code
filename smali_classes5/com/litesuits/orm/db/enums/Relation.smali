.class public final enum Lcom/litesuits/orm/db/enums/Relation;
.super Ljava/lang/Enum;
.source "Relation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/litesuits/orm/db/enums/Relation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/litesuits/orm/db/enums/Relation;

.field public static final enum ManyToMany:Lcom/litesuits/orm/db/enums/Relation;

.field public static final enum ManyToOne:Lcom/litesuits/orm/db/enums/Relation;

.field public static final enum OneToMany:Lcom/litesuits/orm/db/enums/Relation;

.field public static final enum OneToOne:Lcom/litesuits/orm/db/enums/Relation;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 4
    new-instance v0, Lcom/litesuits/orm/db/enums/Relation;

    const-string v1, "ManyToMany"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/litesuits/orm/db/enums/Relation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/litesuits/orm/db/enums/Relation;->ManyToMany:Lcom/litesuits/orm/db/enums/Relation;

    .line 5
    new-instance v1, Lcom/litesuits/orm/db/enums/Relation;

    const-string v2, "OneToMany"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/litesuits/orm/db/enums/Relation;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/litesuits/orm/db/enums/Relation;->OneToMany:Lcom/litesuits/orm/db/enums/Relation;

    .line 6
    new-instance v2, Lcom/litesuits/orm/db/enums/Relation;

    const-string v3, "ManyToOne"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/litesuits/orm/db/enums/Relation;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/litesuits/orm/db/enums/Relation;->ManyToOne:Lcom/litesuits/orm/db/enums/Relation;

    .line 7
    new-instance v3, Lcom/litesuits/orm/db/enums/Relation;

    const-string v4, "OneToOne"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/litesuits/orm/db/enums/Relation;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/litesuits/orm/db/enums/Relation;->OneToOne:Lcom/litesuits/orm/db/enums/Relation;

    .line 3
    filled-new-array {v0, v1, v2, v3}, [Lcom/litesuits/orm/db/enums/Relation;

    move-result-object v0

    sput-object v0, Lcom/litesuits/orm/db/enums/Relation;->$VALUES:[Lcom/litesuits/orm/db/enums/Relation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/litesuits/orm/db/enums/Relation;
    .locals 1

    .line 3
    const-class v0, Lcom/litesuits/orm/db/enums/Relation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/litesuits/orm/db/enums/Relation;

    return-object p0
.end method

.method public static values()[Lcom/litesuits/orm/db/enums/Relation;
    .locals 1

    .line 3
    sget-object v0, Lcom/litesuits/orm/db/enums/Relation;->$VALUES:[Lcom/litesuits/orm/db/enums/Relation;

    invoke-virtual {v0}, [Lcom/litesuits/orm/db/enums/Relation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/litesuits/orm/db/enums/Relation;

    return-object v0
.end method
