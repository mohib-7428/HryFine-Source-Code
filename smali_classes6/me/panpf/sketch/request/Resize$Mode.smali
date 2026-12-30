.class public final enum Lme/panpf/sketch/request/Resize$Mode;
.super Ljava/lang/Enum;
.source "Resize.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/Resize;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/Resize$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/Resize$Mode;

.field public static final enum ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

.field public static final enum EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 146
    new-instance v0, Lme/panpf/sketch/request/Resize$Mode;

    const-string v1, "ASPECT_RATIO_SAME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/Resize$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    .line 151
    new-instance v1, Lme/panpf/sketch/request/Resize$Mode;

    const-string v2, "EXACTLY_SAME"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/Resize$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    .line 142
    filled-new-array {v0, v1}, [Lme/panpf/sketch/request/Resize$Mode;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/Resize$Mode;->$VALUES:[Lme/panpf/sketch/request/Resize$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 142
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/Resize$Mode;
    .locals 1

    .line 142
    const-class v0, Lme/panpf/sketch/request/Resize$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/Resize$Mode;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/Resize$Mode;
    .locals 1

    .line 142
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->$VALUES:[Lme/panpf/sketch/request/Resize$Mode;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/Resize$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/Resize$Mode;

    return-object v0
.end method
