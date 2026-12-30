.class public Lcom/lhzl/feedback/dialog/FBMessageDialog;
.super Lcom/lhzl/feedback/dialog/FBBaseDialog;
.source "FBMessageDialog.java"


# instance fields
.field private cancel:Landroid/widget/TextView;

.field private cancelText:Ljava/lang/CharSequence;

.field private confirm:Landroid/widget/TextView;

.field private confirmText:Ljava/lang/CharSequence;

.field private messageText:Ljava/lang/CharSequence;

.field private messageTv:Landroid/widget/TextView;

.field private onCancelClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private onConfirmClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private titleText:Ljava/lang/CharSequence;

.field private titleTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/dialog/FBBaseDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-lhzl-feedback-dialog-FBMessageDialog(Landroid/view/View;)V
    .locals 1

    .line 55
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->onCancelClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    const/4 v0, -0x2

    .line 56
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->dismiss()V

    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$1$com-lhzl-feedback-dialog-FBMessageDialog(Landroid/view/View;)V
    .locals 1

    .line 62
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->onConfirmClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    .line 63
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 33
    invoke-super {p0, p1}, Lcom/lhzl/feedback/dialog/FBBaseDialog;->onCreate(Landroid/os/Bundle;)V

    .line 34
    sget p1, Lcom/lhzl/feedback/R$layout;->dialog_fb_message:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->setContentView(I)V

    .line 35
    sget p1, Lcom/lhzl/feedback/R$id;->fb_msg_title:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleTv:Landroid/widget/TextView;

    .line 36
    sget p1, Lcom/lhzl/feedback/R$id;->fb_message_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageTv:Landroid/widget/TextView;

    .line 37
    sget p1, Lcom/lhzl/feedback/R$id;->fb_dialog_cancel:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->cancel:Landroid/widget/TextView;

    .line 38
    sget p1, Lcom/lhzl/feedback/R$id;->fb_dialog_confirm:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirm:Landroid/widget/TextView;

    .line 40
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleText:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageText:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleText:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 43
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleText:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    :cond_2
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageText:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 46
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageText:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    :cond_3
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->cancelText:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 49
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->cancel:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleText:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    :cond_4
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirmText:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 52
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirm:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirmText:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    :cond_5
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->cancel:Landroid/widget/TextView;

    new-instance v0, Lcom/lhzl/feedback/dialog/FBMessageDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/dialog/FBMessageDialog$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/feedback/dialog/FBMessageDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    iget-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirm:Landroid/widget/TextView;

    new-instance v0, Lcom/lhzl/feedback/dialog/FBMessageDialog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/dialog/FBMessageDialog$$ExternalSyntheticLambda1;-><init>(Lcom/lhzl/feedback/dialog/FBMessageDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 105
    invoke-super {p0}, Lcom/lhzl/feedback/dialog/FBBaseDialog;->onStart()V

    .line 106
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->setWindowSize()V

    return-void
.end method

.method public setCancelOnTouchOutside(Z)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBMessageDialog;->setCanceledOnTouchOutside(Z)V

    return-object p0
.end method

.method public setCancelText(Ljava/lang/CharSequence;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->cancelText:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setConfirmText(Ljava/lang/CharSequence;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->confirmText:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setMessageText(Ljava/lang/CharSequence;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->messageText:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setOnCancelClickListener(Landroid/content/DialogInterface$OnClickListener;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->onCancelClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setOnConfirmClickListener(Landroid/content/DialogInterface$OnClickListener;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->onConfirmClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public setTitleText(Ljava/lang/CharSequence;)Lcom/lhzl/feedback/dialog/FBMessageDialog;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/lhzl/feedback/dialog/FBMessageDialog;->titleText:Ljava/lang/CharSequence;

    return-object p0
.end method
