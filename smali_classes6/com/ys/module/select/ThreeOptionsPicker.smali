.class public Lcom/ys/module/select/ThreeOptionsPicker;
.super Ljava/lang/Object;
.source "ThreeOptionsPicker.java"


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

.field private isThree:Z

.field private listener:Lcom/ys/module/select/OnPickerThreeOptionsClickListener;

.field private optinos1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private optinos2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private optinos3:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

.field private selectPositionOne:I

.field private selectPositionThree:I

.field private selectPositionTwo:I

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLcom/ys/module/select/OnPickerThreeOptionsClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/util/List<",
            "TT;>;Z",
            "Lcom/ys/module/select/OnPickerThreeOptionsClickListener;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    .line 39
    iput-object p10, p0, Lcom/ys/module/select/ThreeOptionsPicker;->listener:Lcom/ys/module/select/OnPickerThreeOptionsClickListener;

    .line 40
    iput-object p6, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos1:Ljava/util/List;

    .line 41
    iput-object p7, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos2:Ljava/util/List;

    .line 42
    iput-object p8, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos3:Ljava/util/List;

    .line 43
    iput-object p2, p0, Lcom/ys/module/select/ThreeOptionsPicker;->title:Ljava/lang/String;

    .line 45
    iput-boolean p9, p0, Lcom/ys/module/select/ThreeOptionsPicker;->isThree:Z

    const/4 p1, 0x0

    const/4 p2, 0x1

    if-eqz p3, :cond_1

    move p9, p1

    move p10, p2

    .line 47
    :goto_0
    invoke-interface {p6}, Ljava/util/List;->size()I

    move-result v0

    if-ge p9, v0, :cond_1

    if-eqz p10, :cond_1

    .line 48
    invoke-interface {p6, p9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    iput p9, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionOne:I

    move p10, p1

    :cond_0
    add-int/lit8 p9, p9, 0x1

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_3

    move p3, p1

    move p6, p2

    .line 56
    :goto_1
    invoke-interface {p7}, Ljava/util/List;->size()I

    move-result p9

    if-ge p3, p9, :cond_3

    if-eqz p6, :cond_3

    .line 57
    invoke-interface {p7, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p9

    invoke-virtual {p4, p9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p9

    if-eqz p9, :cond_2

    .line 58
    iput p3, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionTwo:I

    move p6, p1

    :cond_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_3
    if-eqz p5, :cond_5

    move p3, p1

    .line 65
    :goto_2
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_5

    if-eqz p2, :cond_5

    .line 66
    invoke-interface {p8, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4

    .line 67
    iput p3, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionThree:I

    move p2, p1

    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 72
    :cond_5
    invoke-direct {p0}, Lcom/ys/module/select/ThreeOptionsPicker;->getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/select/ThreeOptionsPicker;)Landroid/app/Activity;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ys/module/select/ThreeOptionsPicker;)Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->title:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/ys/module/select/ThreeOptionsPicker;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->isThree:Z

    return p0
.end method

.method static synthetic access$300(Lcom/ys/module/select/ThreeOptionsPicker;)Lcom/bigkoo/pickerview/OptionsPickerView;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/ys/module/select/ThreeOptionsPicker;)Lcom/ys/module/select/OnPickerThreeOptionsClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->listener:Lcom/ys/module/select/OnPickerThreeOptionsClickListener;

    return-object p0
.end method

.method private getInstance()Lcom/bigkoo/pickerview/OptionsPickerView;
    .locals 4

    .line 77
    new-instance v0, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/ys/module/select/ThreeOptionsPicker$2;

    invoke-direct {v2, p0}, Lcom/ys/module/select/ThreeOptionsPicker$2;-><init>(Lcom/ys/module/select/ThreeOptionsPicker;)V

    invoke-direct {v0, v1, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/OptionsPickerView$OnOptionsSelectListener;)V

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->input_hint_color:I

    .line 86
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 88
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setBgColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 90
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setLineSpacingMultiplier(F)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 92
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title:I

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title_dark:I

    :goto_1
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setTextColorCenter(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 93
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->isCenterLabel(Z)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/ys/module/select/ThreeOptionsPicker;->activity:Landroid/app/Activity;

    sget v3, Lcom/ys/module/R$color;->black_three_color:I

    .line 95
    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/ys/module/select/ThreeOptionsPicker;->title:Ljava/lang/String;

    .line 96
    invoke-virtual {v0, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setTitleText(Ljava/lang/String;)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 97
    invoke-virtual {v0, v1, v1, v1}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setCyclic(ZZZ)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    iget v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionOne:I

    iget v2, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionTwo:I

    iget v3, p0, Lcom/ys/module/select/ThreeOptionsPicker;->selectPositionThree:I

    .line 98
    invoke-virtual {v0, v1, v2, v3}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setSelectOptions(III)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    sget v1, Lcom/ys/module/R$layout;->item_picker_options:I

    new-instance v2, Lcom/ys/module/select/ThreeOptionsPicker$1;

    invoke-direct {v2, p0}, Lcom/ys/module/select/ThreeOptionsPicker$1;-><init>(Lcom/ys/module/select/ThreeOptionsPicker;)V

    .line 99
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/OptionsPickerView$Builder;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView$Builder;->build()Lcom/bigkoo/pickerview/OptionsPickerView;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    .line 127
    iget-object v1, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos1:Ljava/util/List;

    iget-object v2, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos2:Ljava/util/List;

    iget-object v3, p0, Lcom/ys/module/select/ThreeOptionsPicker;->optinos3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3}, Lcom/bigkoo/pickerview/OptionsPickerView;->setNPicker(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 129
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    return-object v0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->dismiss()V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/ys/module/select/ThreeOptionsPicker;->pvOptions:Lcom/bigkoo/pickerview/OptionsPickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/OptionsPickerView;->show()V

    :cond_0
    return-void
.end method
