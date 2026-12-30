.class public final Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;
.super Ljava/lang/Object;
.source "FeedbackSubmitViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final emailEdit:Landroid/widget/EditText;

.field public final fbSharedCb:Landroid/widget/CheckBox;

.field public final fbSubmitBtn:Landroid/widget/TextView;

.field public final fbTypeLayout:Landroid/widget/LinearLayout;

.field public final fbimgListView:Landroidx/recyclerview/widget/RecyclerView;

.field public final inputText:Landroid/widget/EditText;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tabLayout:Landroid/widget/LinearLayout;

.field public final textCountTv:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->rootView:Landroid/widget/LinearLayout;

    .line 54
    iput-object p2, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->emailEdit:Landroid/widget/EditText;

    .line 55
    iput-object p3, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->fbSharedCb:Landroid/widget/CheckBox;

    .line 56
    iput-object p4, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->fbSubmitBtn:Landroid/widget/TextView;

    .line 57
    iput-object p5, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->fbTypeLayout:Landroid/widget/LinearLayout;

    .line 58
    iput-object p6, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->fbimgListView:Landroidx/recyclerview/widget/RecyclerView;

    .line 59
    iput-object p7, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->inputText:Landroid/widget/EditText;

    .line 60
    iput-object p8, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->tabLayout:Landroid/widget/LinearLayout;

    .line 61
    iput-object p9, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->textCountTv:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;
    .locals 12

    .line 91
    sget v0, Lcom/lhzl/feedback/R$id;->email_edit:I

    .line 92
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/EditText;

    if-eqz v4, :cond_0

    .line 97
    sget v0, Lcom/lhzl/feedback/R$id;->fb_shared_cb:I

    .line 98
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/CheckBox;

    if-eqz v5, :cond_0

    .line 103
    sget v0, Lcom/lhzl/feedback/R$id;->fb_submit_btn:I

    .line 104
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_0

    .line 109
    sget v0, Lcom/lhzl/feedback/R$id;->fb_type_layout:I

    .line 110
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_0

    .line 115
    sget v0, Lcom/lhzl/feedback/R$id;->fbimg_list_view:I

    .line 116
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v8, :cond_0

    .line 121
    sget v0, Lcom/lhzl/feedback/R$id;->input_text:I

    .line 122
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/EditText;

    if-eqz v9, :cond_0

    .line 127
    sget v0, Lcom/lhzl/feedback/R$id;->tab_layout:I

    .line 128
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_0

    .line 133
    sget v0, Lcom/lhzl/feedback/R$id;->text_count_tv:I

    .line 134
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 139
    new-instance v0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-object v0

    .line 142
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 143
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 72
    invoke-static {p0, v0, v1}, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;
    .locals 2

    .line 78
    sget v0, Lcom/lhzl/feedback/R$layout;->feedback_submit_view:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 80
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 82
    :cond_0
    invoke-static {p0}, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->bind(Landroid/view/View;)Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/lhzl/feedback/databinding/FeedbackSubmitViewBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
