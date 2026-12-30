.class public Lcom/ys/module/dialog/LoadingDialog;
.super Landroid/app/Dialog;
.source "LoadingDialog.java"


# instance fields
.field context:Landroid/content/Context;

.field private mProgressText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    sget v0, Lcom/ys/module/R$style;->MyAlertDialog:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 31
    iput-object p1, p0, Lcom/ys/module/dialog/LoadingDialog;->context:Landroid/content/Context;

    .line 32
    invoke-direct {p0}, Lcom/ys/module/dialog/LoadingDialog;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 25
    iput-object p1, p0, Lcom/ys/module/dialog/LoadingDialog;->context:Landroid/content/Context;

    .line 26
    invoke-direct {p0}, Lcom/ys/module/dialog/LoadingDialog;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 36
    sget v0, Lcom/ys/module/R$layout;->dialog_loading:I

    invoke-virtual {p0, v0}, Lcom/ys/module/dialog/LoadingDialog;->setContentView(I)V

    .line 37
    sget v0, Lcom/ys/module/R$id;->progress_text:I

    invoke-virtual {p0, v0}, Lcom/ys/module/dialog/LoadingDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/ys/module/dialog/LoadingDialog;->mProgressText:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/ys/module/dialog/LoadingDialog;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/ys/module/dialog/LoadingDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/ys/module/dialog/LoadingDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public show(Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-static {p1}, Lcom/ys/module/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 45
    iget-object v0, p0, Lcom/ys/module/dialog/LoadingDialog;->mProgressText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iget-object p1, p0, Lcom/ys/module/dialog/LoadingDialog;->context:Landroid/content/Context;

    if-eqz p1, :cond_0

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/ys/module/dialog/LoadingDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 47
    invoke-virtual {p0}, Lcom/ys/module/dialog/LoadingDialog;->show()V

    :cond_0
    return-void
.end method
