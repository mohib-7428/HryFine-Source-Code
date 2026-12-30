.class public final enum Lcom/lhzl/skin/SkinType;
.super Ljava/lang/Enum;
.source "SkinType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lhzl/skin/SkinType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lhzl/skin/SkinType;

.field public static final enum SKIN_CARD_DARK:Lcom/lhzl/skin/SkinType;

.field public static final enum SKIN_CARD_LIGHT:Lcom/lhzl/skin/SkinType;

.field public static final enum SKIN_LIST_DARK:Lcom/lhzl/skin/SkinType;

.field public static final enum SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;


# instance fields
.field private skinType:I


# direct methods
.method private static synthetic $values()[Lcom/lhzl/skin/SkinType;
    .locals 4

    .line 7
    sget-object v0, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_LIST_DARK:Lcom/lhzl/skin/SkinType;

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_CARD_LIGHT:Lcom/lhzl/skin/SkinType;

    sget-object v3, Lcom/lhzl/skin/SkinType;->SKIN_CARD_DARK:Lcom/lhzl/skin/SkinType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/lhzl/skin/SkinType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 11
    new-instance v0, Lcom/lhzl/skin/SkinType;

    const-string v1, "SKIN_LIST_LIGHT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/lhzl/skin/SkinType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    .line 15
    new-instance v0, Lcom/lhzl/skin/SkinType;

    const-string v1, "SKIN_LIST_DARK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/lhzl/skin/SkinType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lhzl/skin/SkinType;->SKIN_LIST_DARK:Lcom/lhzl/skin/SkinType;

    .line 19
    new-instance v0, Lcom/lhzl/skin/SkinType;

    const-string v1, "SKIN_CARD_LIGHT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/lhzl/skin/SkinType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lhzl/skin/SkinType;->SKIN_CARD_LIGHT:Lcom/lhzl/skin/SkinType;

    .line 23
    new-instance v0, Lcom/lhzl/skin/SkinType;

    const-string v1, "SKIN_CARD_DARK"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/lhzl/skin/SkinType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lhzl/skin/SkinType;->SKIN_CARD_DARK:Lcom/lhzl/skin/SkinType;

    .line 7
    invoke-static {}, Lcom/lhzl/skin/SkinType;->$values()[Lcom/lhzl/skin/SkinType;

    move-result-object v0

    sput-object v0, Lcom/lhzl/skin/SkinType;->$VALUES:[Lcom/lhzl/skin/SkinType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput p3, p0, Lcom/lhzl/skin/SkinType;->skinType:I

    return-void
.end method

.method public static valueOf(I)Lcom/lhzl/skin/SkinType;
    .locals 3

    .line 36
    sget-object v0, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    invoke-virtual {v0}, Lcom/lhzl/skin/SkinType;->getAttrType()I

    move-result v1

    if-ne p0, v1, :cond_0

    return-object v0

    .line 38
    :cond_0
    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_LIST_DARK:Lcom/lhzl/skin/SkinType;

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinType;->getAttrType()I

    move-result v2

    if-ne p0, v2, :cond_1

    return-object v1

    .line 40
    :cond_1
    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_CARD_LIGHT:Lcom/lhzl/skin/SkinType;

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinType;->getAttrType()I

    move-result v2

    if-ne p0, v2, :cond_2

    return-object v1

    .line 42
    :cond_2
    sget-object v1, Lcom/lhzl/skin/SkinType;->SKIN_CARD_DARK:Lcom/lhzl/skin/SkinType;

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinType;->getAttrType()I

    move-result v2

    if-ne p0, v2, :cond_3

    return-object v1

    :cond_3
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lhzl/skin/SkinType;
    .locals 1

    .line 7
    const-class v0, Lcom/lhzl/skin/SkinType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lhzl/skin/SkinType;

    return-object p0
.end method

.method public static values()[Lcom/lhzl/skin/SkinType;
    .locals 1

    .line 7
    sget-object v0, Lcom/lhzl/skin/SkinType;->$VALUES:[Lcom/lhzl/skin/SkinType;

    invoke-virtual {v0}, [Lcom/lhzl/skin/SkinType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lhzl/skin/SkinType;

    return-object v0
.end method


# virtual methods
.method public getAttrType()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/lhzl/skin/SkinType;->skinType:I

    return v0
.end method
