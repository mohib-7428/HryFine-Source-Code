.class Lcom/ys/module/select/UnLimitDatePicker$2;
.super Ljava/lang/Object;
.source "UnLimitDatePicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/TimePickerView$OnTimeSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/UnLimitDatePicker;->getInstance()Lcom/bigkoo/pickerview/TimePickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/select/UnLimitDatePicker;


# direct methods
.method constructor <init>(Lcom/ys/module/select/UnLimitDatePicker;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePicker$2;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSelect(Ljava/util/Date;Landroid/view/View;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker$2;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v0}, Lcom/ys/module/select/UnLimitDatePicker;->access$200(Lcom/ys/module/select/UnLimitDatePicker;)Lcom/ys/module/select/OnPickerTimeClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker$2;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v0}, Lcom/ys/module/select/UnLimitDatePicker;->access$200(Lcom/ys/module/select/UnLimitDatePicker;)Lcom/ys/module/select/OnPickerTimeClickListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/ys/module/select/OnPickerTimeClickListener;->onSelect(Ljava/util/Date;Landroid/view/View;)V

    :cond_0
    return-void
.end method
