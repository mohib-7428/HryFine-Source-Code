.class public Lcom/lhzl/feedback/FeedBackLogCollectFailView;
.super Landroid/widget/LinearLayout;
.source "FeedBackLogCollectFailView.java"


# instance fields
.field private button:Landroid/widget/TextView;

.field private desTv:Landroid/widget/TextView;

.field private skipTv:Landroid/widget/TextView;

.field private tipTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 19
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 24
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 34
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 38
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_log_collect_fail_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 39
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_tip:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->tipTv:Landroid/widget/TextView;

    .line 40
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_des:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->desTv:Landroid/widget/TextView;

    .line 41
    sget p1, Lcom/lhzl/feedback/R$id;->fb_rest_btn:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->button:Landroid/widget/TextView;

    .line 42
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_skip:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->skipTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public setDesText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->desTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnResetClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->button:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSkipClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->skipTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTipText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackLogCollectFailView;->tipTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 47
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
