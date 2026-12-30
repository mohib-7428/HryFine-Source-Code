.class public Lcom/lhzl/sportmodule/utils/CountDownUtils;
.super Ljava/lang/Object;
.source "CountDownUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;
    }
.end annotation


# static fields
.field private static final DEFAULT_REPEAT_COUNT:I = 0x3

.field private static final LAST_SECOND_TEXT:Ljava/lang/String; = "Go"

.field private static curCountDown:I = 0x3

.field private static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 17
    sget v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    return v0
.end method

.method static synthetic access$006()I
    .locals 1

    .line 17
    sget v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    return v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 17
    sget-object v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static startAnimation(Landroid/widget/TextView;Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/widget/TextView;",
            ">(TT;",
            "Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x3

    .line 29
    sput v0, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    .line 30
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 32
    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 35
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 37
    new-instance v1, Landroid/view/animation/ScaleAnimation;

    const/4 v10, 0x1

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    .line 42
    sget v2, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    invoke-virtual {v1, v2}, Landroid/view/animation/ScaleAnimation;->setRepeatCount(I)V

    .line 43
    sget v2, Lcom/lhzl/sportmodule/utils/CountDownUtils;->curCountDown:I

    invoke-virtual {v0, v2}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    const-wide/16 v2, 0x3e8

    .line 44
    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 45
    invoke-virtual {v1, v2, v3}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 47
    new-instance v2, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;

    invoke-direct {v2, p1, p0}, Lcom/lhzl/sportmodule/utils/CountDownUtils$1;-><init>(Lcom/lhzl/sportmodule/utils/CountDownUtils$AnimationState;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/animation/ScaleAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 74
    new-instance p1, Landroid/view/animation/AnimationSet;

    const/4 v2, 0x1

    invoke-direct {p1, v2}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 75
    invoke-virtual {p1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 76
    invoke-virtual {p1, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 77
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
