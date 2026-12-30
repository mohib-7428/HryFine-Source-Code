.class public Lcom/lhzl/feedback/FeedBackDetailView;
.super Landroid/widget/LinearLayout;
.source "FeedBackDetailView.java"


# instance fields
.field private continueBtn:Landroid/widget/TextView;

.field private listView:Landroidx/recyclerview/widget/RecyclerView;

.field private numberTv:Landroid/widget/TextView;

.field private questionTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 36
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 40
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_details_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackDetailView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 41
    sget p1, Lcom/lhzl/feedback/R$id;->fb_question_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackDetailView;->questionTv:Landroid/widget/TextView;

    .line 42
    sget p1, Lcom/lhzl/feedback/R$id;->fb_number_tv:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackDetailView;->numberTv:Landroid/widget/TextView;

    .line 43
    sget p1, Lcom/lhzl/feedback/R$id;->fb_continue_btn:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackDetailView;->continueBtn:Landroid/widget/TextView;

    .line 44
    sget p1, Lcom/lhzl/feedback/R$id;->fb_replies_listView:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackDetailView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackDetailView;->listView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public getListView()Landroidx/recyclerview/widget/RecyclerView;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackDetailView;->listView:Landroidx/recyclerview/widget/RecyclerView;

    return-object v0
.end method

.method public setContiueVisibility(Z)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackDetailView;->continueBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 63
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setNumberText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackDetailView;->numberTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnContinueListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackDetailView;->continueBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setQuestionText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackDetailView;->questionTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 53
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
