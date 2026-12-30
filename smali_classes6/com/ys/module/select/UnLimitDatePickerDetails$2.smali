.class Lcom/ys/module/select/UnLimitDatePickerDetails$2;
.super Ljava/lang/Object;
.source "UnLimitDatePickerDetails.java"

# interfaces
.implements Lcom/bigkoo/pickerview/TimePickerView$OnTimeSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/UnLimitDatePickerDetails;->getInstance()Lcom/bigkoo/pickerview/TimePickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/select/UnLimitDatePickerDetails;


# direct methods
.method constructor <init>(Lcom/ys/module/select/UnLimitDatePickerDetails;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails$2;->this$0:Lcom/ys/module/select/UnLimitDatePickerDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSelect(Ljava/util/Date;Landroid/view/View;)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails$2;->this$0:Lcom/ys/module/select/UnLimitDatePickerDetails;

    invoke-static {v0}, Lcom/ys/module/select/UnLimitDatePickerDetails;->access$100(Lcom/ys/module/select/UnLimitDatePickerDetails;)Lcom/ys/module/select/OnPickerTimeClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails$2;->this$0:Lcom/ys/module/select/UnLimitDatePickerDetails;

    invoke-static {v0}, Lcom/ys/module/select/UnLimitDatePickerDetails;->access$100(Lcom/ys/module/select/UnLimitDatePickerDetails;)Lcom/ys/module/select/OnPickerTimeClickListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/ys/module/select/OnPickerTimeClickListener;->onSelect(Ljava/util/Date;Landroid/view/View;)V

    :cond_0
    return-void
.end method
