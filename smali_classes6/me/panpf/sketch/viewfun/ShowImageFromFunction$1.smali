.class synthetic Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;
.super Ljava/lang/Object;
.source "ShowImageFromFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/viewfun/ShowImageFromFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$me$panpf$sketch$request$ImageFrom:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 84
    invoke-static {}, Lme/panpf/sketch/request/ImageFrom;->values()[Lme/panpf/sketch/request/ImageFrom;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    :try_start_0
    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->MEMORY_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->DISK_CACHE:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->NETWORK:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->LOCAL:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lme/panpf/sketch/viewfun/ShowImageFromFunction$1;->$SwitchMap$me$panpf$sketch$request$ImageFrom:[I

    sget-object v1, Lme/panpf/sketch/request/ImageFrom;->MEMORY:Lme/panpf/sketch/request/ImageFrom;

    invoke-virtual {v1}, Lme/panpf/sketch/request/ImageFrom;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return-void
.end method
