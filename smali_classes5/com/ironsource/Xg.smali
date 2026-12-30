.class public final enum Lcom/ironsource/Xg;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ironsource/Xg;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/ironsource/Xg;

.field public static final enum b:Lcom/ironsource/Xg;

.field private static final synthetic c:[Lcom/ironsource/Xg;

.field private static final synthetic d:Lkotlin/enums/EnumEntries;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/ironsource/Xg;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ironsource/Xg;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ironsource/Xg;->a:Lcom/ironsource/Xg;

    .line 2
    new-instance v0, Lcom/ironsource/Xg;

    const-string v1, "BIDDER_SENSITIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ironsource/Xg;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ironsource/Xg;->b:Lcom/ironsource/Xg;

    invoke-static {}, Lcom/ironsource/Xg;->a()[Lcom/ironsource/Xg;

    move-result-object v0

    sput-object v0, Lcom/ironsource/Xg;->c:[Lcom/ironsource/Xg;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/ironsource/Xg;->d:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static final synthetic a()[Lcom/ironsource/Xg;
    .locals 2

    .line 1
    sget-object v0, Lcom/ironsource/Xg;->a:Lcom/ironsource/Xg;

    sget-object v1, Lcom/ironsource/Xg;->b:Lcom/ironsource/Xg;

    filled-new-array {v0, v1}, [Lcom/ironsource/Xg;

    move-result-object v0

    return-object v0
.end method

.method public static b()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/ironsource/Xg;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ironsource/Xg;->d:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ironsource/Xg;
    .locals 1

    const-class v0, Lcom/ironsource/Xg;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 1
    check-cast p0, Lcom/ironsource/Xg;

    return-object p0
.end method

.method public static values()[Lcom/ironsource/Xg;
    .locals 1

    sget-object v0, Lcom/ironsource/Xg;->c:[Lcom/ironsource/Xg;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 1
    check-cast v0, [Lcom/ironsource/Xg;

    return-object v0
.end method
