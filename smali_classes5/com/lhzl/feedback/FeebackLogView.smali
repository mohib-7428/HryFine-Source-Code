.class public Lcom/lhzl/feedback/FeebackLogView;
.super Landroid/widget/RelativeLayout;
.source "FeebackLogView.java"


# instance fields
.field private button:Landroid/widget/TextView;

.field private directTv:Landroid/widget/TextView;

.field private logBox:Landroid/widget/CheckBox;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 18
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 33
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 37
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_log_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeebackLogView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 38
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_cb:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/lhzl/feedback/FeebackLogView;->logBox:Landroid/widget/CheckBox;

    .line 39
    sget p1, Lcom/lhzl/feedback/R$id;->fb_agree_btn:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeebackLogView;->button:Landroid/widget/TextView;

    .line 40
    sget p1, Lcom/lhzl/feedback/R$id;->fb_issue:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeebackLogView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeebackLogView;->directTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getLogBox()Landroid/widget/CheckBox;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/lhzl/feedback/FeebackLogView;->logBox:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public setAgreeClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/lhzl/feedback/FeebackLogView;->button:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setDirectListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/lhzl/feedback/FeebackLogView;->directTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setLogModelCheckListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/lhzl/feedback/FeebackLogView;->logBox:Landroid/widget/CheckBox;

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
