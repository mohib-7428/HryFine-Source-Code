.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;
.super Landroidx/appcompat/app/AppCompatDialog;
.source "QMUIBaseDialog.java"


# instance fields
.field cancelable:Z

.field private canceledOnTouchOutside:Z

.field private canceledOnTouchOutsideSet:Z

.field private mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x1

    .line 35
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 36
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    const/4 p2, 0x0

    .line 38
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    .line 42
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->supportRequestWindowFeature(I)Z

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 121
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_0

    .line 122
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    .line 124
    :cond_0
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_3

    .line 125
    check-cast v0, Landroid/app/Activity;

    .line 126
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 129
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    .line 132
    :cond_3
    :try_start_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method public getLayoutInflater()Landroid/view/LayoutInflater;
    .locals 3

    .line 66
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory2()Landroid/view/LayoutInflater$Factory2;

    move-result-object v1

    .line 68
    instance-of v2, v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;

    if-eqz v2, :cond_0

    .line 69
    check-cast v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;

    .line 70
    invoke-virtual {v1, v0}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->cloneForLayoutInflaterIfNeeded(Landroid/view/LayoutInflater;)Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;

    move-result-object v1

    .line 69
    invoke-static {v0, v1}, Landroidx/core/view/LayoutInflaterCompat;->setFactory2(Landroid/view/LayoutInflater;Landroid/view/LayoutInflater$Factory2;)V

    :cond_0
    return-object v0
.end method

.method protected onSetCancelable(Z)V
    .locals 0

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 57
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->onStart()V

    .line 58
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Dialog;)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 77
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->onStop()V

    .line 78
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Dialog;)V

    :cond_0
    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 85
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->setCancelable(Z)V

    .line 86
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    if-eq v0, p1, :cond_0

    .line 87
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 88
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->onSetCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
    .locals 2

    .line 98
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->setCanceledOnTouchOutside(Z)V

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 99
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    if-nez v1, :cond_0

    .line 100
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 102
    :cond_0
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    .line 103
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    return-void
.end method

.method public setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Dialog;)V

    .line 49
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    .line 50
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 51
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    invoke-virtual {p1, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Dialog;)V

    :cond_1
    return-void
.end method

.method protected shouldWindowCloseOnTouchOutside()Z
    .locals 3

    .line 107
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    if-nez v0, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x101035b

    filled-new-array {v1}, [I

    move-result-object v1

    .line 110
    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 111
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    .line 112
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 113
    iput-boolean v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    .line 115
    :cond_0
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    return v0
.end method
