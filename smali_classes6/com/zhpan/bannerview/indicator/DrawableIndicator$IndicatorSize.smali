.class public final Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;
.super Ljava/lang/Object;
.source "DrawableIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zhpan/bannerview/indicator/DrawableIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IndicatorSize"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\u0008\u0000\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\n\"\u0004\u0008\u000e\u0010\u000cR\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\n\"\u0004\u0008\u0010\u0010\u000cR\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\n\"\u0004\u0008\u0012\u0010\u000c\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;",
        "",
        "normalWidth",
        "",
        "normalHeight",
        "checkedWidth",
        "checkedHeight",
        "<init>",
        "(IIII)V",
        "getNormalWidth",
        "()I",
        "setNormalWidth",
        "(I)V",
        "getNormalHeight",
        "setNormalHeight",
        "getCheckedWidth",
        "setCheckedWidth",
        "getCheckedHeight",
        "setCheckedHeight",
        "bannerview_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private checkedHeight:I

.field private checkedWidth:I

.field private normalHeight:I

.field private normalWidth:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput p1, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalWidth:I

    .line 190
    iput p2, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalHeight:I

    .line 191
    iput p3, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedWidth:I

    .line 192
    iput p4, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedHeight:I

    return-void
.end method


# virtual methods
.method public final getCheckedHeight()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedHeight:I

    return v0
.end method

.method public final getCheckedWidth()I
    .locals 1

    .line 191
    iget v0, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedWidth:I

    return v0
.end method

.method public final getNormalHeight()I
    .locals 1

    .line 190
    iget v0, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalHeight:I

    return v0
.end method

.method public final getNormalWidth()I
    .locals 1

    .line 189
    iget v0, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalWidth:I

    return v0
.end method

.method public final setCheckedHeight(I)V
    .locals 0

    .line 192
    iput p1, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedHeight:I

    return-void
.end method

.method public final setCheckedWidth(I)V
    .locals 0

    .line 191
    iput p1, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->checkedWidth:I

    return-void
.end method

.method public final setNormalHeight(I)V
    .locals 0

    .line 190
    iput p1, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalHeight:I

    return-void
.end method

.method public final setNormalWidth(I)V
    .locals 0

    .line 189
    iput p1, p0, Lcom/zhpan/bannerview/indicator/DrawableIndicator$IndicatorSize;->normalWidth:I

    return-void
.end method
