.class synthetic Lme/panpf/sketch/request/AsyncRequest$1;
.super Ljava/lang/Object;
.source "AsyncRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/AsyncRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$me$panpf$sketch$request$AsyncRequest$RunStatus:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 18
    invoke-static {}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->values()[Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lme/panpf/sketch/request/AsyncRequest$1;->$SwitchMap$me$panpf$sketch$request$AsyncRequest$RunStatus:[I

    :try_start_0
    sget-object v1, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DISPATCH:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v1}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$1;->$SwitchMap$me$panpf$sketch$request$AsyncRequest$RunStatus:[I

    sget-object v1, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->DOWNLOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v1}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lme/panpf/sketch/request/AsyncRequest$1;->$SwitchMap$me$panpf$sketch$request$AsyncRequest$RunStatus:[I

    sget-object v1, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->LOAD:Lme/panpf/sketch/request/AsyncRequest$RunStatus;

    invoke-virtual {v1}, Lme/panpf/sketch/request/AsyncRequest$RunStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
