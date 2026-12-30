.class Lcom/ys/module/dialog/EditDialogUtils$2;
.super Ljava/lang/Object;
.source "EditDialogUtils.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/dialog/EditDialogUtils;->initClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/dialog/EditDialogUtils;


# direct methods
.method constructor <init>(Lcom/ys/module/dialog/EditDialogUtils;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$2;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 293
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$2;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-static {p1}, Lcom/ys/module/dialog/EditDialogUtils;->access$000(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/widget/TextView;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
