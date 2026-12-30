.class public final Lcom/ailiwean/module_grayscale/GrayScaleDispatch;
.super Ljava/lang/Object;
.source "GrayScaleDispatch.kt"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\"\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0010H\u0016J,\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0016J\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0015R\u001e\u0010\u0003\u001a\u0012\u0012\u0004\u0012\u00020\u00010\u0004j\u0008\u0012\u0004\u0012\u00020\u0001`\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/ailiwean/module_grayscale/GrayScaleDispatch;",
        "Lcom/ailiwean/module_grayscale/Dispatch;",
        "()V",
        "grayScaleProcess",
        "Ljava/util/ArrayList;",
        "Lkotlin/collections/ArrayList;",
        "random",
        "Ljava/util/Random;",
        "getRandom",
        "()Ljava/util/Random;",
        "setRandom",
        "(Ljava/util/Random;)V",
        "dispatch",
        "",
        "data",
        "width",
        "",
        "height",
        "rect",
        "Landroid/graphics/Rect;",
        "getScaleList",
        "",
        "module_grayscale_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/ailiwean/module_grayscale/GrayScaleDispatch;

.field private static grayScaleProcess:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ailiwean/module_grayscale/Dispatch;",
            ">;"
        }
    .end annotation
.end field

.field private static random:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;

    invoke-direct {v0}, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;-><init>()V

    sput-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->INSTANCE:Lcom/ailiwean/module_grayscale/GrayScaleDispatch;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    .line 19
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->random:Ljava/util/Random;

    .line 22
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    new-instance v1, Lcom/ailiwean/module_grayscale/LightGreyScale;

    invoke-direct {v1}, Lcom/ailiwean/module_grayscale/LightGreyScale;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    new-instance v1, Lcom/ailiwean/module_grayscale/OverBrightScale;

    invoke-direct {v1}, Lcom/ailiwean/module_grayscale/OverBrightScale;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    new-instance v1, Lcom/ailiwean/module_grayscale/OverDarkScale;

    invoke-direct {v1}, Lcom/ailiwean/module_grayscale/OverDarkScale;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    new-instance v1, Lcom/ailiwean/module_grayscale/RevGrayScale;

    invoke-direct {v1}, Lcom/ailiwean/module_grayscale/RevGrayScale;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    new-instance v1, Lcom/ailiwean/module_grayscale/InterruptGrayScale;

    invoke-direct {v1}, Lcom/ailiwean/module_grayscale/InterruptGrayScale;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 3

    .line 36
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    sget-object v1, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/module_grayscale/Dispatch;

    invoke-interface {v0, p1, p2, p3}, Lcom/ailiwean/module_grayscale/Dispatch;->dispatch([BII)[B

    move-result-object p1

    const-string p2, "grayScaleProcess[random.\u2026     data, width, height)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 3

    if-eqz p4, :cond_2

    .line 43
    iget v0, p4, Landroid/graphics/Rect;->left:I

    if-nez v0, :cond_0

    iget v0, p4, Landroid/graphics/Rect;->right:I

    if-eqz v0, :cond_2

    :cond_0
    iget v0, p4, Landroid/graphics/Rect;->top:I

    if-nez v0, :cond_1

    iget v0, p4, Landroid/graphics/Rect;->bottom:I

    if-nez v0, :cond_1

    goto :goto_0

    .line 46
    :cond_1
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    sget-object v1, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/module_grayscale/Dispatch;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ailiwean/module_grayscale/Dispatch;->dispatch([BIILandroid/graphics/Rect;)[B

    move-result-object p1

    const-string p2, "grayScaleProcess[random.\u2026ata, width, height, rect)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 44
    :cond_2
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->dispatch([BII)[B

    move-result-object p1

    return-object p1
.end method

.method public final getRandom()Ljava/util/Random;
    .locals 1

    .line 19
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->random:Ljava/util/Random;

    return-object v0
.end method

.method public final getScaleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ailiwean/module_grayscale/Dispatch;",
            ">;"
        }
    .end annotation

    .line 32
    sget-object v0, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->grayScaleProcess:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final setRandom(Ljava/util/Random;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sput-object p1, Lcom/ailiwean/module_grayscale/GrayScaleDispatch;->random:Ljava/util/Random;

    return-void
.end method
