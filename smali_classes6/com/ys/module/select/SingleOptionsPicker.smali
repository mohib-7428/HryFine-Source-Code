.class public Lcom/ys/module/select/SingleOptionsPicker;
.super Ljava/lang/Object;
.source "SingleOptionsPicker.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private itemData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private listener:Lcom/ys/module/select/OnPickerOptionsClickListener;

.field private position:I

.field pvCustomOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

.field private pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/ys/module/select/OnPickerOptionsClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;",
            "Lcom/ys/module/select/OnPickerOptionsClickListener;",
            ")V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    .line 36
    iput-object p5, p0, Lcom/ys/module/select/SingleOptionsPicker;->listener:Lcom/ys/module/select/OnPickerOptionsClickListener;

    .line 37
    iput-object p4, p0, Lcom/ys/module/select/SingleOptionsPicker;->itemData:Ljava/util/List;

    .line 38
    iput-object p2, p0, Lcom/ys/module/select/SingleOptionsPicker;->title:Ljava/lang/String;

    const/4 p1, 0x1

    const/4 p2, 0x0

    move p5, p2

    .line 40
    :goto_0
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    if-ge p5, v0, :cond_1

    if-eqz p1, :cond_1

    .line 41
    invoke-interface {p4, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    iput p5, p0, Lcom/ys/module/select/SingleOptionsPicker;->position:I

    move p1, p2

    :cond_0
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 46
    :cond_1
    invoke-direct {p0}, Lcom/ys/module/select/SingleOptionsPicker;->getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/select/SingleOptionsPicker;)Landroid/app/Activity;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ys/module/select/SingleOptionsPicker;)Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/ys/module/select/SingleOptionsPicker;->title:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/bigkoo/pickerview/OptionsPickerView;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ys/module/select/SingleOptionsPicker;)Lcom/ys/module/select/OnPickerOptionsClickListener;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/ys/module/select/SingleOptionsPicker;->listener:Lcom/ys/module/select/OnPickerOptionsClickListener;

    return-object p0
.end method

.method private getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;
    .locals 3

    .line 51
    new-instance v0, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/ys/module/select/SingleOptionsPicker$2;

    invoke-direct {v2, p0}, Lcom/ys/module/select/SingleOptionsPicker$2;-><init>(Lcom/ys/module/select/SingleOptionsPicker;)V

    invoke-direct {v0, v1, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/OptionsPickerView$OnOptionsSelectListener;)V

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->input_hint_color:I

    .line 60
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 62
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setBgColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 64
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setLineSpacingMultiplier(F)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 66
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title:I

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title_dark:I

    :goto_1
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setTextColorCenter(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 68
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setLinkage(Z)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 69
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->isCenterLabel(Z)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->black_three_color:I

    .line 71
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->title:Ljava/lang/String;

    .line 72
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setTitleText(Ljava/lang/String;)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->position:I

    .line 74
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setSelectOptions(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    sget v1, Lcom/ys/module/R$layout;->item_picker_options:I

    new-instance v2, Lcom/ys/module/select/SingleOptionsPicker$1;

    invoke-direct {v2, p0}, Lcom/ys/module/select/SingleOptionsPicker$1;-><init>(Lcom/ys/module/select/SingleOptionsPicker;)V

    .line 75
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->build()Lcom/bigkoo/pickerview/OptionsPickerView;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    .line 97
    iget-object v1, p0, Lcom/ys/module/select/SingleOptionsPicker;->itemData:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView;->setPicker(Ljava/util/List;)V

    .line 98
    iget-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    return-object v0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->dismiss()V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/ys/module/select/SingleOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->show()V

    :cond_0
    return-void
.end method
