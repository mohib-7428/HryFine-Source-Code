.class Lcom/ys/module/select/ThreeOptionsPicker$2;
.super Ljava/lang/Object;
.source "ThreeOptionsPicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/OptionsPickerView$OnOptionsSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/ThreeOptionsPicker;->getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/select/ThreeOptionsPicker;


# direct methods
.method constructor <init>(Lcom/ys/module/select/ThreeOptionsPicker;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/ys/module/select/ThreeOptionsPicker$2;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsSelect(IIILandroid/view/View;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker$2;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v0}, Lcom/ys/module/select/ThreeOptionsPicker;->access$400(Lcom/ys/module/select/ThreeOptionsPicker;)Lcom/ys/module/select/OnPickerThreeOptionsClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker$2;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v0}, Lcom/ys/module/select/ThreeOptionsPicker;->access$400(Lcom/ys/module/select/ThreeOptionsPicker;)Lcom/ys/module/select/OnPickerThreeOptionsClickListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ys/module/select/OnPickerThreeOptionsClickListener;->onSelect(IIILandroid/view/View;)V

    :cond_0
    return-void
.end method
