.class Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;
.super Lme/panpf/sketch/request/Resize;
.source "Resize.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/request/Resize;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ByViewFixedSizeResize"
.end annotation


# static fields
.field static INSTANCE:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

.field static INSTANCE_EXACTLY_SAME:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 158
    new-instance v0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    invoke-direct {v0}, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;-><init>()V

    sput-object v0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;->INSTANCE:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    .line 159
    new-instance v0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    sget-object v1, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    invoke-direct {v0, v1}, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;-><init>(Lme/panpf/sketch/request/Resize$Mode;)V

    sput-object v0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;->INSTANCE_EXACTLY_SAME:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 165
    invoke-direct {p0, v0}, Lme/panpf/sketch/request/Resize;-><init>(Lme/panpf/sketch/request/Resize$1;)V

    return-void
.end method

.method private constructor <init>(Lme/panpf/sketch/request/Resize$Mode;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 162
    invoke-direct {p0, v0, v0, v1, p1}, Lme/panpf/sketch/request/Resize;-><init>(IILandroid/widget/ImageView$ScaleType;Lme/panpf/sketch/request/Resize$Mode;)V

    return-void
.end method
