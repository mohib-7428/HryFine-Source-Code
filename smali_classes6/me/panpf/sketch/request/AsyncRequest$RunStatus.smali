.class final enum Lme/panpf/sketch/request/AsyncRequest$RunStatus;
.super Ljava/lang/Enum;
.source "AsyncRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/AsyncRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RunStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/AsyncRequest$RunStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/AsyncRequest$RunStatus;

.field public static final enum DISPATCH:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

.field public static final enum DOWNLOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

.field public static final enum LOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 177
    new-instance v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    const-string v1, "DISPATCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DISPATCH:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 182
    new-instance v1, Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    const-string v2, "LOAD"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->LOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 187
    new-instance v2, Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    const-string v3, "DOWNLOAD"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DOWNLOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    .line 173
    filled-new-array {v0, v1, v2}, [Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->$VALUES:[Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/AsyncRequest$RunStatus;
    .locals 1

    .line 173
    const-class v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/AsyncRequest$RunStatus;
    .locals 1

    .line 173
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->$VALUES:[Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/AsyncRequest$RunStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    return-object v0
.end method
