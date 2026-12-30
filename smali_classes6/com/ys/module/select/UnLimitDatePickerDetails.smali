.class public Lcom/ys/module/select/UnLimitDatePickerDetails;
.super Ljava/lang/Object;
.source "UnLimitDatePickerDetails.java"


# static fields
.field private static pickerTime:Lcom/bigkoo/pickerview/TimePickerView;


# instance fields
.field private activity:Landroid/app/Activity;

.field private endDate:Ljava/util/Calendar;

.field private listener:Lcom/ys/module/select/OnPickerTimeClickListener;

.field private selectedDate:Ljava/util/Calendar;

.field private startDate:Ljava/util/Calendar;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/ys/module/select/OnPickerTimeClickListener;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->activity:Landroid/app/Activity;

    .line 32
    iput-object p2, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->listener:Lcom/ys/module/select/OnPickerTimeClickListener;

    .line 33
    invoke-direct {p0}, Lcom/ys/module/select/UnLimitDatePickerDetails;->setDate()V

    .line 34
    invoke-virtual {p0}, Lcom/ys/module/select/UnLimitDatePickerDetails;->getInstance()Lcom/bigkoo/pickerview/TimePickerView;

    return-void
.end method

.method static synthetic access$000()Lcom/bigkoo/pickerview/TimePickerView;
    .locals 1

    .line 21
    sget-object v0, Lcom/ys/module/select/UnLimitDatePickerDetails;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/ys/module/select/UnLimitDatePickerDetails;)Lcom/ys/module/select/OnPickerTimeClickListener;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->listener:Lcom/ys/module/select/OnPickerTimeClickListener;

    return-object p0
.end method

.method private setDate()V
    .locals 4

    .line 110
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->selectedDate:Ljava/util/Calendar;

    .line 111
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->startDate:Ljava/util/Calendar;

    .line 112
    iget-object v0, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->selectedDate:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 113
    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->selectedDate:Ljava/util/Calendar;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 114
    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->selectedDate:Ljava/util/Calendar;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 115
    iget-object v3, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->startDate:Ljava/util/Calendar;

    invoke-virtual {v3, v0, v1, v2}, Ljava/util/Calendar;->set(III)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 105
    sget-object v0, Lcom/ys/module/select/UnLimitDatePickerDetails;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView;->dismiss()V

    return-void
.end method

.method public getInstance()Lcom/bigkoo/pickerview/TimePickerView;
    .locals 3

    .line 38
    new-instance v0, Lcom/bigkoo/pickerview/TimePickerView$Builder;

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/ys/module/select/UnLimitDatePickerDetails$2;

    invoke-direct {v2, p0}, Lcom/ys/module/select/UnLimitDatePickerDetails$2;-><init>(Lcom/ys/module/select/UnLimitDatePickerDetails;)V

    invoke-direct {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/TimePickerView$OnTimeSelectListener;)V

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->selectedDate:Ljava/util/Calendar;

    .line 67
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setDate(Ljava/util/Calendar;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->input_hint_color:I

    .line 69
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->page_bg_color:I

    .line 71
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setBgColor(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const v1, 0x3fe66666    # 1.8f

    .line 73
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setLineSpacingMultiplier(F)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->activity:Landroid/app/Activity;

    sget v2, Lcom/ys/module/R$color;->black_two_color:I

    .line 75
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setTextColorCenter(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->startDate:Ljava/util/Calendar;

    iget-object v2, p0, Lcom/ys/module/select/UnLimitDatePickerDetails;->endDate:Ljava/util/Calendar;

    .line 76
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setRangDate(Ljava/util/Calendar;Ljava/util/Calendar;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    sget v1, Lcom/bigkoo/pickerview/R$layout;->pickerview_time:I

    new-instance v2, Lcom/ys/module/select/UnLimitDatePickerDetails$1;

    invoke-direct {v2, p0}, Lcom/ys/module/select/UnLimitDatePickerDetails$1;-><init>(Lcom/ys/module/select/UnLimitDatePickerDetails;)V

    .line 77
    invoke-virtual {v0, v1, v2}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [Z

    fill-array-data v1, :array_0

    .line 91
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setType([Z)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 93
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->isCenterLabel(Z)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    const/high16 v1, -0x1000000

    .line 95
    invoke-virtual {v0, v1}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->setDividerColor(I)Lcom/bigkoo/pickerview/TimePickerView$Builder;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView$Builder;->build()Lcom/bigkoo/pickerview/TimePickerView;

    move-result-object v0

    sput-object v0, Lcom/ys/module/select/UnLimitDatePickerDetails;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    return-object v0

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
    .end array-data
.end method

.method public show()V
    .locals 1

    .line 101
    sget-object v0, Lcom/ys/module/select/UnLimitDatePickerDetails;->pickerTime:Lcom/bigkoo/pickerview/TimePickerView;

    invoke-virtual {v0}, Lcom/bigkoo/pickerview/TimePickerView;->show()V

    return-void
.end method
