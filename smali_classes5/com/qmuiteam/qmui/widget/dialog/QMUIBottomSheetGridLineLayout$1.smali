.class final Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$1;
.super Ljava/lang/Object;
.source "QMUIBottomSheetGridLineLayout.java"

# interfaces
.implements Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout$ItemWidthCalculator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public calculate(Landroid/content/Context;IIIII)I
    .locals 0

    sub-int/2addr p2, p5

    sub-int p1, p2, p6

    const/4 p5, 0x3

    if-lt p4, p5, :cond_0

    mul-int p5, p4, p3

    sub-int p5, p1, p5

    if-lez p5, :cond_0

    if-ge p5, p3, :cond_0

    .line 46
    div-int p3, p1, p3

    .line 47
    div-int p3, p1, p3

    :cond_0
    mul-int/2addr p4, p3

    if-le p4, p1, :cond_1

    .line 52
    div-int p1, p2, p3

    int-to-float p2, p2

    int-to-float p1, p1

    const/high16 p3, 0x3f000000    # 0.5f

    add-float/2addr p1, p3

    div-float/2addr p2, p1

    float-to-int p3, p2

    :cond_1
    return p3
.end method
