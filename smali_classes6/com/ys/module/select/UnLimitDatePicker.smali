.class public Lcom/ys/module/select/UnLimitDatePicker;
.super Ljava/lang/Object;
.source "UnLimitDatePicker.java"


# static fields
.field private static pickerTime:Lcom/bigkoo/pickerview/TimePickerView;


# instance fields
.field private activity:Landroid/app/Activity;

.field private endDate:Ljava/util/Calendar;

.field private listener:Lcom/ys/module/select/OnPickerTimeClickListener;

.field private selectedDate:Ljava/util/Calendar;

.field private startDate:Ljava/util/Calendar;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lcom/ys/module/select/OnPickerTimeClickListener;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    .line 34
    iput-object p3, p0, Lcom/ys/module/select/UnLimitDatePicker;->listener:Lcom/ys/module/select/OnPickerTimeClickListener;

    .line 35
    invoke-static {p2}, Lcom/ys/module/utils/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 p3, 0xa

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, p3, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0}, Lcom/ys/module/select/UnLimitDatePicker;->setDate()V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    const/4 v0, 0x4

    .line 36
    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x5

    const/4 v1, 0x7

    .line 37
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x8

    .line 38
    invoke-virtual {p2, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 39
    invoke-virtual {p0, p1, v0, p2}, Lcom/ys/module/select/UnLimitDatePicker;->setDate(III)V

    .line 43
    :goto_1
    invoke-virtual {p0}, Lcom/ys/module/select/UnLimitDatePicker;->getInstance()Lcom/bigkoo/pickerview/TimePickerView;

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/select/UnLimitDatePicker;)Landroid/app/Activity;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100()Lcom/bigkoo/pickerview/TimePickerView;
    .locals 1

    .line 24
    sget-object v0, Lcom/ys/module/select/UnLimitDatePicker;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    return-object v0
.end method

.method static synthetic access$200(Lcom/ys/module/select/UnLimitDatePicker;)Lcom/ys/module/select/OnPickerTimeClickListener;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/ys/module/select/UnLimitDatePicker;->listener:Lcom/ys/module/select/OnPickerTimeClickListener;

    return-object p0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 102
    sget-object v0, Lcom/ys/module/select/UnLimitDatePicker;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView;->dismiss()V

    return-void
.end method

.method public getInstance()Lcom/bigkoo/pickerview/TimePickerView;
    .locals 9

    .line 47
    new-instance v0, Lcom/bigkoo/pickerview/TimePickerView$Builder;

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/ys/module/select/UnLimitDatePicker$2;

    invoke-direct {v2, p0}, Lcom/ys/module/select/UnLimitDatePicker$2;-><init>(Lcom/ys/module/select/UnLimitDatePicker;)V

    invoke-direct {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/TimePickerView$OnTimeSelectListener;)V

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    .line 55
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setDate(Ljava/util/Calendar;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->input_hint_color:I

    .line 57
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    .line 59
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_main_bottom_navigator_bg_dark:I

    :goto_0
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setBgColor(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 61
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setLineSpacingMultiplier(F)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    .line 63
    invoke-static {}, Lcom/lhzl/skin/SkinManager;->getInstance()Lcom/lhzl/skin/SkinManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/skin/SkinManager;->getCurSkinType()Lcom/lhzl/skin/SkinType;

    move-result-object v1

    sget-object v2, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title:I

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->activity:Landroid/app/Activity;

    sget v2, Lcom/lhzl/skin/R$color;->color_text_title_dark:I

    :goto_1
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setTextColorCenter(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->startDate:Ljava/util/Calendar;

    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker;->endDate:Ljava/util/Calendar;

    .line 64
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setRangDate(Ljava/util/Calendar;Ljava/util/Calendar;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    sget v1, Lcom/bigkoo/pickerview/R$layout;->pickerview_time:I

    new-instance v2, Lcom/ys/module/select/UnLimitDatePicker$1;

    invoke-direct {v2, p0}, Lcom/ys/module/select/UnLimitDatePicker$1;-><init>(Lcom/ys/module/select/UnLimitDatePicker;)V

    .line 65
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [Z

    fill-array-data v1, :array_0

    .line 89
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setType([Z)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 91
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->isCenterLabel(Z)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v2

    const-string v7, ""

    const-string v8, ""

    .line 92
    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    invoke-virtual/range {v2 .. v8}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->build()Lcom/bigkoo/pickerview/TimePickerView;

    move-result-object v0

    sput-object v0, Lcom/ys/module/select/UnLimitDatePicker;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    return-object v0

    nop

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public setDate()V
    .locals 6

    .line 121
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    .line 122
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->startDate:Ljava/util/Calendar;

    .line 123
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 124
    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 125
    iget-object v3, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 126
    iget-object v4, p0, Lcom/ys/module/select/UnLimitDatePicker;->startDate:Ljava/util/Calendar;

    const/16 v5, 0x76e

    invoke-virtual {v4, v5, v1, v1}, Ljava/util/Calendar;->set(III)V

    .line 127
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/ys/module/select/UnLimitDatePicker;->endDate:Ljava/util/Calendar;

    .line 128
    invoke-virtual {v1, v0, v2, v3}, Ljava/util/Calendar;->set(III)V

    return-void
.end method

.method public setDate(III)V
    .locals 6

    .line 107
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->startDate:Ljava/util/Calendar;

    .line 108
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->endDate:Ljava/util/Calendar;

    .line 109
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v1, 0x1

    .line 111
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 112
    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 113
    iget-object v3, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 114
    iget-object v4, p0, Lcom/ys/module/select/UnLimitDatePicker;->startDate:Ljava/util/Calendar;

    const/16 v5, 0x76e

    invoke-virtual {v4, v5, v1, v1}, Ljava/util/Calendar;->set(III)V

    .line 115
    iget-object v4, p0, Lcom/ys/module/select/UnLimitDatePicker;->endDate:Ljava/util/Calendar;

    invoke-virtual {v4, v0, v2, v3}, Ljava/util/Calendar;->set(III)V

    .line 116
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePicker;->selectedDate:Ljava/util/Calendar;

    sub-int/2addr p2, v1

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/Calendar;->set(III)V

    return-void
.end method

.method public show()V
    .locals 1

    .line 98
    sget-object v0, Lcom/ys/module/select/UnLimitDatePicker;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView;->show()V

    return-void
.end method
