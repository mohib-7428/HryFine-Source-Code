.class public Lcom/ys/module/toast/ToastTool;
.super Ljava/lang/Object;
.source "ToastTool.java"


# static fields
.field private static mToast:Landroid/widget/Toast;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static showNormalLong(Landroid/content/Context;I)V
    .locals 2

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 60
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    const/16 v0, 0x11

    const/4 v1, 0x0

    .line 61
    invoke-virtual {p0, v0, v1, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 62
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(I)V

    .line 63
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method public static showNormalLong(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 48
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    const/16 v0, 0x11

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v0, v1, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 50
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 51
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method public static showNormalShort(Landroid/content/Context;I)V
    .locals 2

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 36
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    const/16 v1, 0x11

    .line 37
    invoke-virtual {p0, v1, v0, v0}, Landroid/widget/Toast;->setGravity(III)V

    .line 38
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(I)V

    .line 39
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method public static showNormalShort(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 24
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    const/16 v1, 0x11

    .line 25
    invoke-virtual {p0, v1, v0, v0}, Landroid/widget/Toast;->setGravity(III)V

    .line 26
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 27
    sget-object p0, Lcom/ys/module/toast/ToastTool;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
