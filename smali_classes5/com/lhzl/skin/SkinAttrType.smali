.class public abstract enum Lcom/lhzl/skin/SkinAttrType;
.super Ljava/lang/Enum;
.source "SkinAttrType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lhzl/skin/SkinAttrType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lhzl/skin/SkinAttrType;

.field public static final enum BACKGROUND:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum COLOR:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum DIVIDER:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum DRAWABLEEND:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum DRAWABLESTART:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum DRAWABLETOP:Lcom/lhzl/skin/SkinAttrType;

.field public static final enum SRC:Lcom/lhzl/skin/SkinAttrType;


# instance fields
.field attrType:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/lhzl/skin/SkinAttrType;
    .locals 7

    .line 13
    sget-object v0, Lcom/lhzl/skin/SkinAttrType;->BACKGROUND:Lcom/lhzl/skin/SkinAttrType;

    sget-object v1, Lcom/lhzl/skin/SkinAttrType;->COLOR:Lcom/lhzl/skin/SkinAttrType;

    sget-object v2, Lcom/lhzl/skin/SkinAttrType;->SRC:Lcom/lhzl/skin/SkinAttrType;

    sget-object v3, Lcom/lhzl/skin/SkinAttrType;->DIVIDER:Lcom/lhzl/skin/SkinAttrType;

    sget-object v4, Lcom/lhzl/skin/SkinAttrType;->DRAWABLETOP:Lcom/lhzl/skin/SkinAttrType;

    sget-object v5, Lcom/lhzl/skin/SkinAttrType;->DRAWABLESTART:Lcom/lhzl/skin/SkinAttrType;

    sget-object v6, Lcom/lhzl/skin/SkinAttrType;->DRAWABLEEND:Lcom/lhzl/skin/SkinAttrType;

    filled-new-array/range {v0 .. v6}, [Lcom/lhzl/skin/SkinAttrType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$1;

    const/4 v1, 0x0

    const-string v2, "background"

    const-string v3, "BACKGROUND"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$1;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->BACKGROUND:Lcom/lhzl/skin/SkinAttrType;

    .line 30
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$2;

    const/4 v1, 0x1

    const-string/jumbo v2, "textColor"

    const-string v3, "COLOR"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$2;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->COLOR:Lcom/lhzl/skin/SkinAttrType;

    .line 39
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$3;

    const/4 v1, 0x2

    const-string/jumbo v2, "src"

    const-string v3, "SRC"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$3;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->SRC:Lcom/lhzl/skin/SkinAttrType;

    .line 50
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$4;

    const/4 v1, 0x3

    const-string v2, "divider"

    const-string v3, "DIVIDER"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$4;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->DIVIDER:Lcom/lhzl/skin/SkinAttrType;

    .line 61
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$5;

    const/4 v1, 0x4

    const-string v2, "drawableTop"

    const-string v3, "DRAWABLETOP"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$5;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->DRAWABLETOP:Lcom/lhzl/skin/SkinAttrType;

    .line 75
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$6;

    const/4 v1, 0x5

    const-string v2, "drawableStart"

    const-string v3, "DRAWABLESTART"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$6;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->DRAWABLESTART:Lcom/lhzl/skin/SkinAttrType;

    .line 84
    new-instance v0, Lcom/lhzl/skin/SkinAttrType$7;

    const/4 v1, 0x6

    const-string v2, "drawableEnd"

    const-string v3, "DRAWABLEEND"

    invoke-direct {v0, v3, v1, v2}, Lcom/lhzl/skin/SkinAttrType$7;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->DRAWABLEEND:Lcom/lhzl/skin/SkinAttrType;

    .line 13
    invoke-static {}, Lcom/lhzl/skin/SkinAttrType;->$values()[Lcom/lhzl/skin/SkinAttrType;

    move-result-object v0

    sput-object v0, Lcom/lhzl/skin/SkinAttrType;->$VALUES:[Lcom/lhzl/skin/SkinAttrType;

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

    .line 98
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 99
    iput-object p3, p0, Lcom/lhzl/skin/SkinAttrType;->attrType:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcom/lhzl/skin/SkinAttrType$1;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3}, Lcom/lhzl/skin/SkinAttrType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lhzl/skin/SkinAttrType;
    .locals 1

    .line 13
    const-class v0, Lcom/lhzl/skin/SkinAttrType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lhzl/skin/SkinAttrType;

    return-object p0
.end method

.method public static values()[Lcom/lhzl/skin/SkinAttrType;
    .locals 1

    .line 13
    sget-object v0, Lcom/lhzl/skin/SkinAttrType;->$VALUES:[Lcom/lhzl/skin/SkinAttrType;

    invoke-virtual {v0}, [Lcom/lhzl/skin/SkinAttrType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lhzl/skin/SkinAttrType;

    return-object v0
.end method


# virtual methods
.method public abstract apply(Landroid/view/View;Ljava/lang/String;)V
.end method

.method public getAttrType()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/lhzl/skin/SkinAttrType;->attrType:Ljava/lang/String;

    return-object v0
.end method

.method public getResourceManager()Lcom/lhzl/skin/ResourceManager;
    .locals 1

    .line 109
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lhzl/skin/SkinManager;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    return-object v0
.end method
