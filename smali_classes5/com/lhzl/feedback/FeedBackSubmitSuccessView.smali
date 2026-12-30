.class public Lcom/lhzl/feedback/FeedBackSubmitSuccessView;
.super Landroid/widget/LinearLayout;
.source "FeedBackSubmitSuccessView.java"


# instance fields
.field private numberTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 16
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 31
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 35
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_submit_success_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 36
    sget p1, Lcom/lhzl/feedback/R$id;->fb_sub_number_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->numberTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getNumberTv()Landroid/widget/TextView;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->numberTv:Landroid/widget/TextView;

    return-object v0
.end method

.method public setNumberText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->numberTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 45
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 46
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->numberTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnCopyListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitSuccessView;->numberTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
