.class public final enum Lme/panpf/sketch/request/RequestLevel;
.super Ljava/lang/Enum;
.source "RequestLevel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/RequestLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/RequestLevel;

.field public static final enum LOCAL:Lme/panpf/sketch/request/RequestLevel;

.field public static final enum MEMORY:Lme/panpf/sketch/request/RequestLevel;

.field public static final enum NET:Lme/panpf/sketch/request/RequestLevel;


# instance fields
.field private level:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 26
    new-instance v0, Lme/panpf/sketch/request/RequestLevel;

    const-string v1, "NET"

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lme/panpf/sketch/request/RequestLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lme/panpf/sketch/request/RequestLevel;->NET:Lme/panpf/sketch/request/RequestLevel;

    .line 31
    new-instance v1, Lme/panpf/sketch/request/RequestLevel;

    const-string v4, "LOCAL"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v5}, Lme/panpf/sketch/request/RequestLevel;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lme/panpf/sketch/request/RequestLevel;->LOCAL:Lme/panpf/sketch/request/RequestLevel;

    .line 36
    new-instance v4, Lme/panpf/sketch/request/RequestLevel;

    const-string v5, "MEMORY"

    invoke-direct {v4, v5, v3, v2}, Lme/panpf/sketch/request/RequestLevel;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lme/panpf/sketch/request/RequestLevel;->MEMORY:Lme/panpf/sketch/request/RequestLevel;

    .line 22
    filled-new-array {v0, v1, v4}, [Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/RequestLevel;->$VALUES:[Lme/panpf/sketch/request/RequestLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 41
    iput p3, p0, Lme/panpf/sketch/request/RequestLevel;->level:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/RequestLevel;
    .locals 1

    .line 22
    const-class v0, Lme/panpf/sketch/request/RequestLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/RequestLevel;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/RequestLevel;
    .locals 1

    .line 22
    sget-object v0, Lme/panpf/sketch/request/RequestLevel;->$VALUES:[Lme/panpf/sketch/request/RequestLevel;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/RequestLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/RequestLevel;

    return-object v0
.end method


# virtual methods
.method public getLevel()I
    .locals 1

    .line 45
    iget v0, p0, Lme/panpf/sketch/request/RequestLevel;->level:I

    return v0
.end method
