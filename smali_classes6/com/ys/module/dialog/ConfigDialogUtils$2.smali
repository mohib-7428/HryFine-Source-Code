.class Lcom/ys/module/dialog/ConfigDialogUtils$2;
.super Ljava/lang/Object;
.source "ConfigDialogUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/dialog/ConfigDialogUtils;->initClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/dialog/ConfigDialogUtils;


# direct methods
.method constructor <init>(Lcom/ys/module/dialog/ConfigDialogUtils;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils$2;->this$0:Lcom/ys/module/dialog/ConfigDialogUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 236
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils$2;->this$0:Lcom/ys/module/dialog/ConfigDialogUtils;

    iget-object p1, p1, Lcom/ys/module/dialog/ConfigDialogUtils;->rightBack:Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;

    if-eqz p1, :cond_0

    .line 237
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils$2;->this$0:Lcom/ys/module/dialog/ConfigDialogUtils;

    iget-object p1, p1, Lcom/ys/module/dialog/ConfigDialogUtils;->rightBack:Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;

    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils$2;->this$0:Lcom/ys/module/dialog/ConfigDialogUtils;

    invoke-static {v0}, Lcom/ys/module/dialog/ConfigDialogUtils;->access$000(Lcom/ys/module/dialog/ConfigDialogUtils;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;->rightBtn(I)V

    .line 239
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils$2;->this$0:Lcom/ys/module/dialog/ConfigDialogUtils;

    invoke-static {p1}, Lcom/ys/module/dialog/ConfigDialogUtils;->access$100(Lcom/ys/module/dialog/ConfigDialogUtils;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
