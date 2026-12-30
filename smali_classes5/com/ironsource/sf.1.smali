.class public final enum Lcom/ironsource/sf;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ironsource/sf;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/ironsource/sf;

.field public static final enum c:Lcom/ironsource/sf;

.field public static final enum d:Lcom/ironsource/sf;

.field public static final enum e:Lcom/ironsource/sf;

.field public static final enum f:Lcom/ironsource/sf;

.field private static final synthetic g:[Lcom/ironsource/sf;

.field private static final synthetic h:Lkotlin/enums/EnumEntries;


# instance fields
.field private final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/ironsource/sf;

    const-string v1, "LoadSuccess"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ironsource/sf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ironsource/sf;->b:Lcom/ironsource/sf;

    .line 2
    new-instance v0, Lcom/ironsource/sf;

    const-string v1, "ShowSuccess"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/ironsource/sf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ironsource/sf;->c:Lcom/ironsource/sf;

    .line 3
    new-instance v0, Lcom/ironsource/sf;

    const-string v1, "ShowFailed"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/ironsource/sf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ironsource/sf;->d:Lcom/ironsource/sf;

    .line 4
    new-instance v0, Lcom/ironsource/sf;

    const-string v1, "Destroyed"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/ironsource/sf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ironsource/sf;->e:Lcom/ironsource/sf;

    .line 5
    new-instance v0, Lcom/ironsource/sf;

    const/4 v1, 0x4

    const/4 v2, -0x1

    const-string v3, "LoadRequest"

    invoke-direct {v0, v3, v1, v2}, Lcom/ironsource/sf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ironsource/sf;->f:Lcom/ironsource/sf;

    invoke-static {}, Lcom/ironsource/sf;->a()[Lcom/ironsource/sf;

    move-result-object v0

    sput-object v0, Lcom/ironsource/sf;->g:[Lcom/ironsource/sf;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/ironsource/sf;->h:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ironsource/sf;->a:I

    return-void
.end method

.method private static final synthetic a()[Lcom/ironsource/sf;
    .locals 5

    .line 1
    sget-object v0, Lcom/ironsource/sf;->b:Lcom/ironsource/sf;

    sget-object v1, Lcom/ironsource/sf;->c:Lcom/ironsource/sf;

    sget-object v2, Lcom/ironsource/sf;->d:Lcom/ironsource/sf;

    sget-object v3, Lcom/ironsource/sf;->e:Lcom/ironsource/sf;

    sget-object v4, Lcom/ironsource/sf;->f:Lcom/ironsource/sf;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/ironsource/sf;

    move-result-object v0

    return-object v0
.end method

.method public static c()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/ironsource/sf;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ironsource/sf;->h:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ironsource/sf;
    .locals 1

    const-class v0, Lcom/ironsource/sf;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 1
    check-cast p0, Lcom/ironsource/sf;

    return-object p0
.end method

.method public static values()[Lcom/ironsource/sf;
    .locals 1

    sget-object v0, Lcom/ironsource/sf;->g:[Lcom/ironsource/sf;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 1
    check-cast v0, [Lcom/ironsource/sf;

    return-object v0
.end method


# virtual methods
.method public final b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/ironsource/sf;->a:I

    return v0
.end method
