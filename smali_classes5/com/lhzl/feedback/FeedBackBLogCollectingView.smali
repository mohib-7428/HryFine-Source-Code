.class public Lcom/lhzl/feedback/FeedBackBLogCollectingView;
.super Landroid/widget/LinearLayout;
.source "FeedBackBLogCollectingView.java"


# instance fields
.field private button:Landroid/widget/TextView;

.field private desTv:Landroid/widget/TextView;

.field private progressTv:Landroid/widget/TextView;

.field private progressView:Lcom/lhzl/feedback/view/FBProgressView;

.field private tipTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 22
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 27
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 37
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 41
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_log_collect_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 42
    sget p1, Lcom/lhzl/feedback/R$id;->fb_progress:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lhzl/feedback/view/FBProgressView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->progressView:Lcom/lhzl/feedback/view/FBProgressView;

    .line 43
    sget p1, Lcom/lhzl/feedback/R$id;->fb_progress_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->progressTv:Landroid/widget/TextView;

    .line 44
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_tip:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->tipTv:Landroid/widget/TextView;

    .line 45
    sget p1, Lcom/lhzl/feedback/R$id;->fb_log_des:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->desTv:Landroid/widget/TextView;

    .line 46
    sget p1, Lcom/lhzl/feedback/R$id;->fb_skip_btn:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->button:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public setDesText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->desTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnSkipClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->button:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setProgress(I)V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->progressView:Lcom/lhzl/feedback/view/FBProgressView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->progressTv:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v1, p1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    .line 52
    invoke-virtual {v0, v1}, Lcom/lhzl/feedback/view/FBProgressView;->setProgress(F)V

    .line 53
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->progressTv:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setTipText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackBLogCollectingView;->tipTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
