.class public final enum Lcom/five_corp/ad/t;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum a:Lcom/five_corp/ad/t;

.field public static final enum b:Lcom/five_corp/ad/t;

.field public static final enum c:Lcom/five_corp/ad/t;

.field public static final enum d:Lcom/five_corp/ad/t;

.field public static final enum e:Lcom/five_corp/ad/t;

.field public static final synthetic f:[Lcom/five_corp/ad/t;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/five_corp/ad/t;

    const/4 v1, 0x0

    const-string v2, "NOT_LOADED"

    invoke-direct {v0, v1, v2}, Lcom/five_corp/ad/t;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/five_corp/ad/t;->a:Lcom/five_corp/ad/t;

    new-instance v1, Lcom/five_corp/ad/t;

    const/4 v2, 0x1

    const-string v3, "LOADING"

    invoke-direct {v1, v2, v3}, Lcom/five_corp/ad/t;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/five_corp/ad/t;->b:Lcom/five_corp/ad/t;

    new-instance v2, Lcom/five_corp/ad/t;

    const/4 v3, 0x2

    const-string v4, "LOADED"

    invoke-direct {v2, v3, v4}, Lcom/five_corp/ad/t;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/five_corp/ad/t;->c:Lcom/five_corp/ad/t;

    new-instance v3, Lcom/five_corp/ad/t;

    const/4 v4, 0x3

    const-string v5, "CLOSED"

    invoke-direct {v3, v4, v5}, Lcom/five_corp/ad/t;-><init>(ILjava/lang/String;)V

    sput-object v3, Lcom/five_corp/ad/t;->d:Lcom/five_corp/ad/t;

    new-instance v4, Lcom/five_corp/ad/t;

    const/4 v5, 0x4

    const-string v6, "ERROR"

    invoke-direct {v4, v5, v6}, Lcom/five_corp/ad/t;-><init>(ILjava/lang/String;)V

    sput-object v4, Lcom/five_corp/ad/t;->e:Lcom/five_corp/ad/t;

    .line 1
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/five_corp/ad/t;

    move-result-object v0

    .line 2
    sput-object v0, Lcom/five_corp/ad/t;->f:[Lcom/five_corp/ad/t;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/five_corp/ad/t;
    .locals 1

    const-class v0, Lcom/five_corp/ad/t;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/five_corp/ad/t;

    return-object p0
.end method

.method public static values()[Lcom/five_corp/ad/t;
    .locals 1

    sget-object v0, Lcom/five_corp/ad/t;->f:[Lcom/five_corp/ad/t;

    invoke-virtual {v0}, [Lcom/five_corp/ad/t;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/five_corp/ad/t;

    return-object v0
.end method
