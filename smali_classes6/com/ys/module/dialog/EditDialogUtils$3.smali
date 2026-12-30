.class Lcom/ys/module/dialog/EditDialogUtils$3;
.super Ljava/lang/Object;
.source "EditDialogUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 300
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 303
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    iget-object p1, p1, Lcom/ys/module/dialog/EditDialogUtils;->leftBack:Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;

    if-eqz p1, :cond_0

    .line 304
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    iget-object p1, p1, Lcom/ys/module/dialog/EditDialogUtils;->leftBack:Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;

    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-static {v0}, Lcom/ys/module/dialog/EditDialogUtils;->access$100(Lcom/ys/module/dialog/EditDialogUtils;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;->leftBtn(I)V

    .line 306
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-static {p1}, Lcom/ys/module/dialog/EditDialogUtils;->access$200(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_1

    .line 308
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-static {v0}, Lcom/ys/module/dialog/EditDialogUtils;->access$300(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 309
    :cond_1
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$3;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-static {p1}, Lcom/ys/module/dialog/EditDialogUtils;->access$400(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
