.class Lcom/ys/module/select/SingleOptionsPicker$1;
.super Ljava/lang/Object;
.source "SingleOptionsPicker.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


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

    .line 75
    iput-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 3

    .line 78
    sget v0, Lcom/ys/module/R$id;->item_options_title_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/SingleOptionsPicker;->access$000(Lcom/ys/module/select/SingleOptionsPicker;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/SingleOptionsPicker;->access$000(Lcom/ys/module/select/SingleOptionsPicker;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 79
    sget v0, Lcom/ys/module/R$id;->tvTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker$1;->this$0:Lcom/ys/module/select/SingleOptionsPicker;

    invoke-static {v1}, Lcom/ys/module/select/SingleOptionsPicker;->access$100(Lcom/ys/module/select/SingleOptionsPicker;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ys/module/utils/StringUtils;->nullTanst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    sget v0, Lcom/ys/module/R$id;->tv_cancel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/ys/module/select/SingleOptionsPicker$1$1;

    invoke-direct {v1, p0}, Lcom/ys/module/select/SingleOptionsPicker$1$1;-><init>(Lcom/ys/module/select/SingleOptionsPicker$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    sget v0, Lcom/ys/module/R$id;->tv_finish:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/ys/module/select/SingleOptionsPicker$1$2;

    invoke-direct {v0, p0}, Lcom/ys/module/select/SingleOptionsPicker$1$2;-><init>(Lcom/ys/module/select/SingleOptionsPicker$1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
