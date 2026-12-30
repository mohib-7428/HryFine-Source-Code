.class Lcom/ys/module/select/UnLimitDatePicker$1;
.super Ljava/lang/Object;
.source "UnLimitDatePicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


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

    .line 65
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePicker$1;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 4

    .line 68
    sget v0, Lcom/bigkoo/pickerview/R$id;->btnSubmit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 69
    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker$1;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v1}, Lcom/ys/module/select/UnLimitDatePicker;->access$000(Lcom/ys/module/select/UnLimitDatePicker;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/ys/module/R$string;->text_confirm:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    sget v1, Lcom/bigkoo/pickerview/R$id;->btnCancel:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 71
    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker$1;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v2}, Lcom/ys/module/select/UnLimitDatePicker;->access$000(Lcom/ys/module/select/UnLimitDatePicker;)Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/ys/module/R$string;->text_cancel:I

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    sget v2, Lcom/bigkoo/pickerview/R$id;->rv_topbar:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 73
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v2

    sget-object v3, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker$1;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v2}, Lcom/ys/module/select/UnLimitDatePicker;->access$000(Lcom/ys/module/select/UnLimitDatePicker;)Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker$1;->this$0:Lcom/ys/module/select/UnLimitDatePicker;

    invoke-static {v2}, Lcom/ys/module/select/UnLimitDatePicker;->access$000(Lcom/ys/module/select/UnLimitDatePicker;)Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 74
    new-instance p1, Lcom/ys/module/select/UnLimitDatePicker$1$1;

    invoke-direct {p1, p0}, Lcom/ys/module/select/UnLimitDatePicker$1$1;-><init>(Lcom/ys/module/select/UnLimitDatePicker$1;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    new-instance p1, Lcom/ys/module/select/UnLimitDatePicker$1$2;

    invoke-direct {p1, p0}, Lcom/ys/module/select/UnLimitDatePicker$1$2;-><init>(Lcom/ys/module/select/UnLimitDatePicker$1;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
