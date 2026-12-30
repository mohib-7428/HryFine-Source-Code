.class public Lcom/lhzl/feedback/FeedBackReplyView;
.super Landroid/widget/LinearLayout;
.source "FeedBackReplyView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;,
        Lcom/lhzl/feedback/FeedBackReplyView$OnTabItemCLickListener;
    }
.end annotation


# instance fields
.field private addimgClickListener:Landroid/view/View$OnClickListener;

.field private imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

.field private imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

.field private mFootView:Landroid/view/View;

.field private maxLimit:I

.field private onAddImageListener:Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;

.field private onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

.field private onTabItemCLickListener:Lcom/lhzl/feedback/FeedBackReplyView$OnTabItemCLickListener;

.field private questionEdit:Landroid/widget/EditText;

.field private sharedCb:Landroid/widget/CheckBox;

.field private submitBtn:Landroid/widget/TextView;

.field private textCountTv:Landroid/widget/TextView;

.field private textWatcher:Landroid/text/TextWatcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x1f4

    .line 36
    iput v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    .line 172
    new-instance v0, Lcom/lhzl/feedback/FeedBackReplyView$2;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackReplyView$2;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 180
    new-instance v0, Lcom/lhzl/feedback/FeedBackReplyView$3;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackReplyView$3;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textWatcher:Landroid/text/TextWatcher;

    .line 45
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x1f4

    .line 36
    iput p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    .line 172
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$2;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 180
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$3;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textWatcher:Landroid/text/TextWatcher;

    .line 50
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x1f4

    .line 36
    iput p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    .line 172
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$2;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 180
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$3;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textWatcher:Landroid/text/TextWatcher;

    .line 55
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p2, 0x1f4

    .line 36
    iput p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    .line 172
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$2;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 180
    new-instance p2, Lcom/lhzl/feedback/FeedBackReplyView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackReplyView$3;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textWatcher:Landroid/text/TextWatcher;

    .line 60
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lhzl/feedback/FeedBackReplyView;)Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->onAddImageListener:Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lhzl/feedback/FeedBackReplyView;)Lcom/lhzl/feedback/adapter/FBImageAdapter;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lhzl/feedback/FeedBackReplyView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    return p0
.end method

.method static synthetic access$300(Lcom/lhzl/feedback/FeedBackReplyView;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textCountTv:Landroid/widget/TextView;

    return-object p0
.end method

.method private creatTabItem()Landroid/widget/TextView;
    .locals 4

    .line 164
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackReplyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    .line 165
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 166
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackReplyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/lhzl/feedback/R$drawable;->fb_lable_bg_selector:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackReplyView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, Lcom/lhzl/feedback/FeedBackReplyView;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 168
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackReplyView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/lhzl/feedback/FeedBackReplyView;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 169
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .locals 0

    .line 212
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    .line 64
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_reply_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackReplyView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 65
    sget v0, Lcom/lhzl/feedback/R$id;->fbimg_list_view:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackReplyView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    .line 66
    sget v0, Lcom/lhzl/feedback/R$id;->input_text:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackReplyView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->questionEdit:Landroid/widget/EditText;

    .line 67
    sget v0, Lcom/lhzl/feedback/R$id;->text_count_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackReplyView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textCountTv:Landroid/widget/TextView;

    .line 68
    sget v0, Lcom/lhzl/feedback/R$id;->fb_shared_cb:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackReplyView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->sharedCb:Landroid/widget/CheckBox;

    .line 69
    sget v0, Lcom/lhzl/feedback/R$id;->fb_submit_btn:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackReplyView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->submitBtn:Landroid/widget/TextView;

    .line 70
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/lhzl/feedback/FeedBackReplyView$1;

    invoke-direct {v1, p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView$1;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 81
    new-instance p1, Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-direct {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    .line 82
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 84
    iget p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->maxLimit:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->setInputTextMaxLength(I)V

    .line 85
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->questionEdit:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/4 p1, 0x1

    .line 86
    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackReplyView;->showAddImage(Z)V

    .line 88
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    new-instance v0, Lcom/lhzl/feedback/FeedBackReplyView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackReplyView$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/feedback/FeedBackReplyView;)V

    invoke-virtual {p1, v0}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    return-void
.end method


# virtual methods
.method public getImageAdapter()Lcom/lhzl/feedback/adapter/FBImageAdapter;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    return-object v0
.end method

.method public getQuestionEdit()Landroid/widget/EditText;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->questionEdit:Landroid/widget/EditText;

    return-object v0
.end method

.method public getSharedBox()Landroid/widget/CheckBox;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->sharedCb:Landroid/widget/CheckBox;

    return-object v0
.end method

.method synthetic lambda$initView$0$com-lhzl-feedback-FeedBackReplyView(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 89
    sget v0, Lcom/lhzl/feedback/R$id;->iv_del:I

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 90
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v0, p1, p2, p3}, Lcom/chad/library/adapter/base/listener/OnItemClickListener;->onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public setInputTextMaxLength(I)V
    .locals 3

    .line 132
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->questionEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 133
    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p1, 0x0

    aput-object v2, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnAddImageListener(Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->onAddImageListener:Lcom/lhzl/feedback/FeedBackReplyView$OnAddImageListener;

    return-void
.end method

.method public setOnItemDelectClickListener(Lcom/chad/library/adapter/base/listener/OnItemClickListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

    return-void
.end method

.method public setOnSubmitClicklistener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->submitBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setOnTabItemCLickListener(Lcom/lhzl/feedback/FeedBackReplyView$OnTabItemCLickListener;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->onTabItemCLickListener:Lcom/lhzl/feedback/FeedBackReplyView$OnTabItemCLickListener;

    return-void
.end method

.method public setSubmitEnabled(Z)V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->submitBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public showAddImage(Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 100
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-virtual {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->getFooterLayoutCount()I

    move-result p1

    if-lez p1, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackReplyView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/lhzl/feedback/R$layout;->fb_add_img_footview:I

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    .line 104
    sget v0, Lcom/lhzl/feedback/R$id;->fb_add_iv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->addimgClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {p1, v0, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 110
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->addFooterView(Landroid/view/View;)I

    .line 112
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    .line 114
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 115
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 116
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 119
    :cond_1
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-virtual {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->getFooterLayoutCount()I

    move-result p1

    if-lez p1, :cond_2

    .line 120
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    invoke-virtual {p1, v1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->removeFooterView(Landroid/view/View;)V

    .line 121
    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackReplyView;->mFootView:Landroid/view/View;

    :cond_2
    :goto_0
    return-void
.end method
