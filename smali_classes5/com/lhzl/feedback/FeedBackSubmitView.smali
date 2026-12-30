.class public Lcom/lhzl/feedback/FeedBackSubmitView;
.super Landroid/widget/LinearLayout;
.source "FeedBackSubmitView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;,
        Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;
    }
.end annotation


# instance fields
.field private addimgClickListener:Landroid/view/View$OnClickListener;

.field private emailEdit:Landroid/widget/EditText;

.field private imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

.field private imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

.field private mFootView:Landroid/view/View;

.field private maxLimit:I

.field private onAddImageListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;

.field private onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

.field private onTabItemCLickListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;

.field private questionEdit:Landroid/widget/EditText;

.field private sharedCb:Landroid/widget/CheckBox;

.field private submitBtn:Landroid/widget/TextView;

.field private tabItemClickListener:Landroid/view/View$OnClickListener;

.field private tabLayout:Landroid/widget/LinearLayout;

.field private textCountTv:Landroid/widget/TextView;

.field private textWatcher:Landroid/text/TextWatcher;

.field private typeLayout:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x1f4

    .line 39
    iput v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    .line 218
    new-instance v0, Lcom/lhzl/feedback/FeedBackSubmitView$2;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$2;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabItemClickListener:Landroid/view/View$OnClickListener;

    .line 228
    new-instance v0, Lcom/lhzl/feedback/FeedBackSubmitView$3;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$3;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 236
    new-instance v0, Lcom/lhzl/feedback/FeedBackSubmitView$4;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$4;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textWatcher:Landroid/text/TextWatcher;

    .line 48
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x1f4

    .line 39
    iput p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    .line 218
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$2;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabItemClickListener:Landroid/view/View$OnClickListener;

    .line 228
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$3;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 236
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$4;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$4;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textWatcher:Landroid/text/TextWatcher;

    .line 53
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x1f4

    .line 39
    iput p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    .line 218
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$2;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabItemClickListener:Landroid/view/View$OnClickListener;

    .line 228
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$3;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 236
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$4;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$4;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textWatcher:Landroid/text/TextWatcher;

    .line 58
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p2, 0x1f4

    .line 39
    iput p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    .line 218
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$2;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$2;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabItemClickListener:Landroid/view/View$OnClickListener;

    .line 228
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$3;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$3;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->addimgClickListener:Landroid/view/View$OnClickListener;

    .line 236
    new-instance p2, Lcom/lhzl/feedback/FeedBackSubmitView$4;

    invoke-direct {p2, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$4;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    iput-object p2, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textWatcher:Landroid/text/TextWatcher;

    .line 63
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lhzl/feedback/FeedBackSubmitView;)Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onTabItemCLickListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lhzl/feedback/FeedBackSubmitView;)Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onAddImageListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lhzl/feedback/FeedBackSubmitView;)Lcom/lhzl/feedback/adapter/FBImageAdapter;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lcom/lhzl/feedback/FeedBackSubmitView;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    return p0
.end method

.method static synthetic access$400(Lcom/lhzl/feedback/FeedBackSubmitView;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textCountTv:Landroid/widget/TextView;

    return-object p0
.end method

.method private creatTabItem()Landroid/widget/TextView;
    .locals 4

    .line 209
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    .line 210
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 211
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/lhzl/feedback/R$drawable;->fb_lable_bg_selector:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 212
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, Lcom/lhzl/feedback/FeedBackSubmitView;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 213
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/lhzl/feedback/FeedBackSubmitView;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 214
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .locals 0

    .line 268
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

    .line 67
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_submit_view:I

    invoke-static {p1, v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 68
    sget v0, Lcom/lhzl/feedback/R$id;->fb_type_layout:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->typeLayout:Landroid/widget/LinearLayout;

    .line 69
    sget v0, Lcom/lhzl/feedback/R$id;->tab_layout:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    .line 70
    sget v0, Lcom/lhzl/feedback/R$id;->fbimg_list_view:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    .line 72
    sget v0, Lcom/lhzl/feedback/R$id;->input_text:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->questionEdit:Landroid/widget/EditText;

    .line 73
    sget v0, Lcom/lhzl/feedback/R$id;->text_count_tv:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textCountTv:Landroid/widget/TextView;

    .line 74
    sget v0, Lcom/lhzl/feedback/R$id;->email_edit:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->emailEdit:Landroid/widget/EditText;

    .line 75
    sget v0, Lcom/lhzl/feedback/R$id;->fb_shared_cb:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->sharedCb:Landroid/widget/CheckBox;

    .line 76
    sget v0, Lcom/lhzl/feedback/R$id;->fb_submit_btn:I

    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->submitBtn:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0}, Lcom/lhzl/feedback/FeedBackSubmitView;->setTabLables(Ljava/util/List;)V

    .line 80
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/lhzl/feedback/FeedBackSubmitView$1;

    invoke-direct {v1, p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView$1;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 91
    new-instance p1, Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-direct {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    .line 92
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageListVIew:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 94
    iget p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->maxLimit:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->setInputTextMaxLength(I)V

    .line 95
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->questionEdit:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/4 p1, 0x1

    .line 96
    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/FeedBackSubmitView;->showAddImage(Z)V

    .line 98
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    new-instance v0, Lcom/lhzl/feedback/FeedBackSubmitView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/lhzl/feedback/FeedBackSubmitView$$ExternalSyntheticLambda0;-><init>(Lcom/lhzl/feedback/FeedBackSubmitView;)V

    invoke-virtual {p1, v0}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    return-void
.end method


# virtual methods
.method public getEmailEdit()Landroid/widget/EditText;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->emailEdit:Landroid/widget/EditText;

    return-object v0
.end method

.method public getImageAdapter()Lcom/lhzl/feedback/adapter/FBImageAdapter;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    return-object v0
.end method

.method public getQuestionEdit()Landroid/widget/EditText;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->questionEdit:Landroid/widget/EditText;

    return-object v0
.end method

.method public getSharedBox()Landroid/widget/CheckBox;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->sharedCb:Landroid/widget/CheckBox;

    return-object v0
.end method

.method synthetic lambda$initView$0$com-lhzl-feedback-FeedBackSubmitView(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 99
    sget v0, Lcom/lhzl/feedback/R$id;->iv_del:I

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 100
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

    if-eqz v0, :cond_0

    .line 101
    invoke-interface {v0, p1, p2, p3}, Lcom/chad/library/adapter/base/listener/OnItemClickListener;->onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public setCheckTab(I)V
    .locals 6

    .line 159
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_0

    goto :goto_3

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 162
    iget-object v3, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-ne p1, v2, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    .line 163
    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 164
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-ne p1, v2, :cond_2

    sget v5, Lcom/lhzl/feedback/R$color;->fb_color_white:I

    goto :goto_2

    :cond_2
    sget v5, Lcom/lhzl/feedback/R$color;->fb_color_black:I

    :goto_2
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    return-void
.end method

.method public setInputTextMaxLength(I)V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->questionEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 170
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

.method public setOnAddImageListener(Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onAddImageListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnAddImageListener;

    return-void
.end method

.method public setOnItemDelectClickListener(Lcom/chad/library/adapter/base/listener/OnItemClickListener;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onItemDelectClickListener:Lcom/chad/library/adapter/base/listener/OnItemClickListener;

    return-void
.end method

.method public setOnSubmitClicklistener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->submitBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setOnTabItemCLickListener(Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->onTabItemCLickListener:Lcom/lhzl/feedback/FeedBackSubmitView$OnTabItemCLickListener;

    return-void
.end method

.method public setSubmitEnabled(Z)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->submitBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 175
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public setTabLables(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 137
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->typeLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 142
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 145
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move v2, v1

    .line 146
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 147
    invoke-direct {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->creatTabItem()Landroid/widget/TextView;

    move-result-object v3

    .line 148
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 149
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x11

    .line 150
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 151
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x42b40000    # 90.0f

    invoke-static {v4, v5}, Lcom/lhzl/feedback/FeedBackSubmitView;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    if-nez v2, :cond_2

    move v4, v1

    goto :goto_1

    .line 152
    :cond_2
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, Lcom/lhzl/feedback/FeedBackSubmitView;->dp2px(Landroid/content/Context;F)I

    move-result v4

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 153
    iget-object v4, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabItemClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v4, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->tabLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void

    .line 138
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->typeLayout:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public showAddImage(Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 110
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-virtual {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->getFooterLayoutCount()I

    move-result p1

    if-lez p1, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/feedback/FeedBackSubmitView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/lhzl/feedback/R$layout;->fb_add_img_footview:I

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    .line 114
    sget v0, Lcom/lhzl/feedback/R$id;->fb_add_iv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->addimgClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {p1, v0, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 120
    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    iget-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->addFooterView(Landroid/view/View;)I

    .line 122
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    .line 124
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 125
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 126
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 129
    :cond_1
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    invoke-virtual {p1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->getFooterLayoutCount()I

    move-result p1

    if-lez p1, :cond_2

    .line 130
    iget-object p1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->imageAdapter:Lcom/lhzl/feedback/adapter/FBImageAdapter;

    iget-object v1, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    invoke-virtual {p1, v1}, Lcom/lhzl/feedback/adapter/FBImageAdapter;->removeFooterView(Landroid/view/View;)V

    .line 131
    iput-object v0, p0, Lcom/lhzl/feedback/FeedBackSubmitView;->mFootView:Landroid/view/View;

    :cond_2
    :goto_0
    return-void
.end method
