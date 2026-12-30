.class public final enum Lme/panpf/sketch/request/ImageFrom;
.super Ljava/lang/Enum;
.source "ImageFrom.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/ImageFrom;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/ImageFrom;

.field public static final enum DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

.field public static final enum LOCAL:Lme/panpf/sketch/request/ImageFrom;

.field public static final enum MEMORY:Lme/panpf/sketch/request/ImageFrom;

.field public static final enum MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

.field public static final enum NETWORK:Lme/panpf/sketch/request/ImageFrom;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 26
    new-instance v0, Lme/panpf/sketch/request/ImageFrom;

    const-string v1, "NETWORK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/ImageFrom;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/ImageFrom;->NETWORK:Lme/panpf/sketch/request/ImageFrom;

    .line 31
    new-instance v1, Lme/panpf/sketch/request/ImageFrom;

    const-string v2, "DISK_CACHE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/ImageFrom;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    .line 36
    new-instance v2, Lme/panpf/sketch/request/ImageFrom;

    const-string v3, "LOCAL"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lme/panpf/sketch/request/ImageFrom;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    .line 41
    new-instance v3, Lme/panpf/sketch/request/ImageFrom;

    const-string v4, "MEMORY_CACHE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lme/panpf/sketch/request/ImageFrom;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    .line 46
    new-instance v4, Lme/panpf/sketch/request/ImageFrom;

    const-string v5, "MEMORY"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lme/panpf/sketch/request/ImageFrom;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lme/panpf/sketch/request/ImageFrom;->MEMORY:Lme/panpf/sketch/request/ImageFrom;

    .line 22
    filled-new-array {v0, v1, v2, v3, v4}, [Lme/panpf/sketch/request/ImageFrom;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/ImageFrom;->$VALUES:[Lme/panpf/sketch/request/ImageFrom;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 22
    const-class v0, Lme/panpf/sketch/request/ImageFrom;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/ImageFrom;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/ImageFrom;
    .locals 1

    .line 22
    sget-object v0, Lme/panpf/sketch/request/ImageFrom;->$VALUES:[Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/ImageFrom;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/ImageFrom;

    return-object v0
.end method
