.class Lcom/ys/module/select/SingleOptionsPicker$2;
.super Ljava/lang/Object;
.source "SingleOptionsPicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/OptionsPickerView$OnOptionsSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/SingleOptionsPicker;->getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/select/SingleOptionsPicker;


# direct methods
.method constructor <init>(Lcom/ys/module/select/SingleOptionsPicker;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker$2;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsSelect(IIILandroid/view/View;)V
    .locals 0

    .line 55
    iget-object p2, p0, Lcom/ys/module/select/SingleOptionsPicker$2;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {p2}, Lcom/ys/module/select/SingleOptionsPicker;->access$300(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/ys/module/select/OnPickerOptionsClickListener;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 56
    iget-object p2, p0, Lcom/ys/module/select/SingleOptionsPicker$2;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {p2}, Lcom/ys/module/select/SingleOptionsPicker;->access$300(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/ys/module/select/OnPickerOptionsClickListener;

    move-result-object p2

    invoke-interface {p2, p1, p4}, Lcom/ys/module/select/OnPickerOptionsClickListener;->onSelect(ILandroid/view/View;)V

    :cond_0
    return-void
.end method
