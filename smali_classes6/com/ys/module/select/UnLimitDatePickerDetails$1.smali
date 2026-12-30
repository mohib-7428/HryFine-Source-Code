.class Lcom/ys/module/select/UnLimitDatePickerDetails$1;
.super Ljava/lang/Object;
.source "UnLimitDatePickerDetails.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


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

    .line 77
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails$1;->this$0:Lcom/ys/module/select/UnLimitDatePickerDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 1

    .line 81
    sget v0, Lcom/ys/module/R$id;->tv_finish:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 82
    new-instance v0, Lcom/ys/module/select/UnLimitDatePickerDetails$1$1;

    invoke-direct {v0, p0}, Lcom/ys/module/select/UnLimitDatePickerDetails$1$1;-><init>(Lcom/ys/module/select/UnLimitDatePickerDetails$1;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
