.class Lcom/ys/module/select/UnLimitDatePickerDetails$1$1;
.super Ljava/lang/Object;
.source "UnLimitDatePickerDetails.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ys/module/select/UnLimitDatePickerDetails$1;->customLayout(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ys/module/select/UnLimitDatePickerDetails$1;


# direct methods
.method constructor <init>(Lcom/ys/module/select/UnLimitDatePickerDetails$1;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails$1$1;->this$1:Lcom/ys/module/select/UnLimitDatePickerDetails$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 85
    invoke-static {}, Lcom/ys/module/select/UnLimitDatePickerDetails;->access$000()Lcom/bigkoo/pickerview/TimePickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/TimePickerView;->returnData()V

    .line 86
    invoke-static {}, Lcom/ys/module/select/UnLimitDatePickerDetails;->access$000()Lcom/bigkoo/pickerview/TimePickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/TimePickerView;->dismiss()V

    return-void
.end method
