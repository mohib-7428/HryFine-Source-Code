.class Lcom/ys/module/select/ThreeOptionsPicker$1;
.super Ljava/lang/Object;
.source "ThreeOptionsPicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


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

    .line 99
    iput-object p1, p0, Lcom/ys/module/select/ThreeOptionsPicker$1;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 3

    .line 102
    sget v0, Lcom/ys/module/R$id;->item_options_title_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker$1;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/ThreeOptionsPicker;->access$000(Lcom/ys/module/select/ThreeOptionsPicker;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker$1;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/ThreeOptionsPicker;->access$000(Lcom/ys/module/select/ThreeOptionsPicker;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 103
    sget v0, Lcom/ys/module/R$id;->tvTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker$1;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/ThreeOptionsPicker;->access$100(Lcom/ys/module/select/ThreeOptionsPicker;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ys/module/utils/StringUtils;->nullTanst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker$1;->this$0:Lcom/ys/module/select/ThreeOptionsPicker;

    invoke-static {v0}, Lcom/ys/module/select/ThreeOptionsPicker;->access$200(Lcom/ys/module/select/ThreeOptionsPicker;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 105
    sget v0, Lcom/ys/module/R$id;->options3:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 107
    :cond_1
    sget v0, Lcom/ys/module/R$id;->options3:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 109
    :goto_1
    sget v0, Lcom/ys/module/R$id;->tv_cancel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/ys/module/select/ThreeOptionsPicker$1$1;

    invoke-direct {v1, p0}, Lcom/ys/module/select/ThreeOptionsPicker$1$1;-><init>(Lcom/ys/module/select/ThreeOptionsPicker$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    sget v0, Lcom/ys/module/R$id;->tv_finish:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 116
    new-instance v0, Lcom/ys/module/select/ThreeOptionsPicker$1$2;

    invoke-direct {v0, p0}, Lcom/ys/module/select/ThreeOptionsPicker$1$2;-><init>(Lcom/ys/module/select/ThreeOptionsPicker$1;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
