.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;
.super Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;
.source "QMUIDialogView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;
    }
.end annotation


# instance fields
.field private mOnDecorationListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 47
    sget p1, Lcom/qmuiteam/qmui/R$id;->qmui_dialog_layout:I

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;->setId(I)V

    return-void
.end method


# virtual methods
.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 64
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 65
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;->mOnDecorationListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;

    if-eqz v0, :cond_0

    .line 66
    invoke-interface {v0, p1, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;->onDrawOver(Landroid/graphics/Canvas;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 57
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;->mOnDecorationListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;

    if-eqz v0, :cond_0

    .line 58
    invoke-interface {v0, p1, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;->onDraw(Landroid/graphics/Canvas;Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;)V

    :cond_0
    return-void
.end method

.method public setOnDecorationListener(Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView;->mOnDecorationListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIDialogView$OnDecorationListener;

    return-void
.end method
