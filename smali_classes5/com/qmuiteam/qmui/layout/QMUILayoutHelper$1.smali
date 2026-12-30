.class Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;
.super Landroid/view/ViewOutlineProvider;
.source "QMUILayoutHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->setRadiusAndShadow(IIIIF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 9

    .line 450
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eqz v0, :cond_a

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 454
    :cond_0
    iget-object v2, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$000(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v2

    int-to-float v2, v2

    .line 455
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v5, v2, v4

    int-to-float v3, v3

    cmpl-float v5, v5, v3

    if-lez v5, :cond_1

    div-float v2, v3, v4

    :cond_1
    move v8, v2

    .line 460
    iget-object v2, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$100(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 462
    iget-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$200(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result p1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne p1, v2, :cond_2

    int-to-float p1, v3

    sub-float/2addr p1, v8

    float-to-int p1, p1

    move v4, p1

    move v6, v0

    move v7, v1

    move v5, v3

    goto :goto_1

    .line 464
    :cond_2
    iget-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$200(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    int-to-float p1, v3

    sub-float/2addr p1, v8

    float-to-int p1, p1

    move v5, p1

    move v6, v0

    move v7, v1

    move v4, v3

    goto :goto_1

    .line 466
    :cond_3
    iget-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$200(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result p1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_4

    int-to-float p1, v0

    add-float/2addr p1, v8

    float-to-int v0, p1

    goto :goto_0

    .line 468
    :cond_4
    iget-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$200(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result p1

    const/4 v2, 0x3

    if-ne p1, v2, :cond_5

    int-to-float p1, v1

    add-float/2addr p1, v8

    float-to-int v1, p1

    :cond_5
    :goto_0
    move v6, v0

    move v7, v1

    move v4, v3

    move v5, v4

    :goto_1
    move-object v3, p2

    .line 471
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void

    .line 476
    :cond_6
    iget-object v2, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v2}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$300(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$400(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v4

    sub-int/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 477
    iget-object v3, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v3}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$500(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v3

    iget-object v4, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$600(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v4

    sub-int/2addr v0, v4

    .line 478
    iget-object v4, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v4}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$700(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 479
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    add-int/2addr v3, v4

    .line 480
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    add-int/2addr v2, v4

    add-int/lit8 v4, v3, 0x1

    .line 481
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    sub-int/2addr v0, v5

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v4, v2, 0x1

    .line 482
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result p1

    sub-int/2addr v1, p1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    move v7, p1

    move v6, v0

    goto :goto_2

    :cond_7
    move v6, v0

    move v7, v1

    :goto_2
    move v5, v2

    move v4, v3

    .line 485
    iget-object p1, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$800(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)F

    move-result p1

    .line 486
    iget-object v0, p0, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper$1;->this$0:Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;

    invoke-static {v0}, Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;->access$900(Lcom/qmuiteam/qmui/layout/QMUILayoutHelper;)I

    move-result v0

    if-nez v0, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    .line 491
    :cond_8
    invoke-virtual {p2, p1}, Landroid/graphics/Outline;->setAlpha(F)V

    const/4 p1, 0x0

    cmpg-float p1, v8, p1

    if-gtz p1, :cond_9

    .line 494
    invoke-virtual {p2, v4, v5, v6, v7}, Landroid/graphics/Outline;->setRect(IIII)V

    goto :goto_3

    :cond_9
    move-object v3, p2

    .line 497
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    :cond_a
    :goto_3
    return-void
.end method
