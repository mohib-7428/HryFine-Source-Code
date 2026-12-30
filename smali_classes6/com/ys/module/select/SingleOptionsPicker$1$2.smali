.class Lcom/ys/module/select/SingleOptionsPicker$1$2;
.super Ljava/lang/Object;
.source "SingleOptionsPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/SingleOptionsPicker$1;->customLayout(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ys/module/select/SingleOptionsPicker$1;


# direct methods
.method constructor <init>(Lcom/ys/module/select/SingleOptionsPicker$1;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker$1$2;->this$1:Lcom/ys/module/select/SingleOptionsPicker$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 89
    iget-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker$1$2;->this$1:Lcom/ys/module/select/SingleOptionsPicker$1;

    iget-object p1, p1, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {p1}, Lcom/ys/module/select/SingleOptionsPicker;->access$200(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/bigkoo/pickerview/OptionsPickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/OptionsPickerView;->returnData()V

    .line 90
    iget-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker$1$2;->this$1:Lcom/ys/module/select/SingleOptionsPicker$1;

    iget-object p1, p1, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {p1}, Lcom/ys/module/select/SingleOptionsPicker;->access$200(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/bigkoo/pickerview/OptionsPickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/OptionsPickerView;->dismiss()V

    return-void
.end method
