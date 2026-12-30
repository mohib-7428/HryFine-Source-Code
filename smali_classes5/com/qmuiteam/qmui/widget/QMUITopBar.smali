.class public Lcom/qmuiteam/qmui/widget/QMUITopBar;
.super Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;
.source "QMUITopBar.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/IQMUISkinHandlerView;
.implements Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/QMUITopBar$Action;
    }
.end annotation


# static fields
.field private static final DEFAULT_VIEW_ID:I = -0x1

.field private static sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCenterView:Landroid/view/View;

.field private mClearLeftPaddingWhenAddLeftBackView:Z

.field private mEllipsize:Landroid/text/TextUtils$TruncateAt;

.field private mIsBackgroundSetterDisabled:Z

.field private mLeftBackDrawableRes:I

.field private mLeftBackViewWidth:I

.field private mLeftLastViewId:I

.field private mLeftViewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mRightLastViewId:I

.field private mRightViewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mSubTitleTextColor:I

.field private mSubTitleTextSize:I

.field private mSubTitleTypeface:Landroid/graphics/Typeface;

.field private mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

.field private mTitleContainerPaddingHor:I

.field private mTitleContainerRect:Landroid/graphics/Rect;

.field private mTitleContainerView:Landroid/widget/LinearLayout;

.field private mTitleGravity:I

.field private mTitleMarginHorWhenNoBtnAside:I

.field private mTitleTextColor:I

.field private mTitleTextSize:I

.field private mTitleTextSizeWithSubTitle:I

.field private mTitleTypeface:Landroid/graphics/Typeface;

.field private mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

.field private mTopBarHeight:I

.field private mTopBarImageBtnHeight:I

.field private mTopBarImageBtnWidth:I

.field private mTopBarImageColorTintColorProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

.field private mTopBarTextBtnPaddingHor:I

.field private mTopBarTextBtnTextColor:Landroid/content/res/ColorStateList;

.field private mTopBarTextBtnTextSize:I

.field private mTopBarTextBtnTypeface:Landroid/graphics/Typeface;

.field private mTopBarTextDefaultAttrProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 110
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    sput-object v0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    .line 111
    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_separator_color:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bottomSeparator"

    invoke-virtual {v0, v2, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_bg:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "background"

    invoke-virtual {v0, v2, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 120
    sget v0, Lcom/qmuiteam/qmui/R$attr;->QMUITopBarStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 124
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, -0x1

    .line 102
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarHeight:I

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mIsBackgroundSetterDisabled:Z

    .line 125
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->initVar()V

    .line 126
    invoke-virtual {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private ensureSubTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 4

    .line 318
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-nez v0, :cond_0

    .line 319
    new-instance v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    const/16 v1, 0x11

    .line 320
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setGravity(I)V

    .line 321
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setSingleLine(Z)V

    .line 322
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 323
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 324
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTextSize:I

    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTextSize(I)V

    .line 325
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTextColor:I

    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTextColor(I)V

    .line 326
    new-instance v0, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;-><init>()V

    .line 327
    const-string/jumbo v2, "textColor"

    sget v3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_subtitle_color:I

    invoke-virtual {v0, v2, v3}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;->setDefaultSkinAttr(Ljava/lang/String;I)V

    .line 328
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    sget v3, Lcom/qmuiteam/qmui/R$id;->qmui_skin_default_attr_provider:I

    invoke-virtual {v2, v3, v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTag(ILjava/lang/Object;)V

    .line 329
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTitleViewAndSubTitleViewLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 330
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 331
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->makeSureTitleContainerView()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    return-object v0
.end method

.method private ensureTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 3

    .line 259
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-nez v0, :cond_0

    .line 260
    new-instance v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    const/16 v1, 0x11

    .line 261
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setGravity(I)V

    .line 262
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setSingleLine(Z)V

    .line 263
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 264
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 265
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextColor:I

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTextColor(I)V

    .line 266
    new-instance v0, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;-><init>()V

    .line 267
    const-string/jumbo v1, "textColor"

    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_title_color:I

    invoke-virtual {v0, v1, v2}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;->setDefaultSkinAttr(Ljava/lang/String;I)V

    .line 268
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    sget v2, Lcom/qmuiteam/qmui/R$id;->qmui_skin_default_attr_provider:I

    invoke-virtual {v1, v2, v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTag(ILjava/lang/Object;)V

    .line 269
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->updateTitleViewStyle()V

    .line 270
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTitleViewAndSubTitleViewLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 271
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->makeSureTitleContainerView()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    return-object v0
.end method

.method private generateTitleContainerViewLp()Landroid/widget/RelativeLayout$LayoutParams;
    .locals 3

    .line 409
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 410
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_topbar_height:I

    invoke-static {v1, v2}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private generateTitleViewAndSubTitleViewLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 417
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 419
    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleGravity:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    return-object v0
.end method

.method private generateTopBarImageButton(IZ)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 3

    .line 655
    new-instance v0, Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_1

    .line 657
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageColorTintColorProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    if-nez p2, :cond_0

    .line 658
    new-instance p2, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;

    invoke-direct {p2}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;-><init>()V

    .line 659
    const-string/jumbo v1, "tintColor"

    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_image_tint_color:I

    invoke-virtual {p2, v1, v2}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;->setDefaultSkinAttr(Ljava/lang/String;I)V

    .line 661
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageColorTintColorProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    .line 663
    :cond_0
    sget p2, Lcom/qmuiteam/qmui/R$id;->qmui_skin_default_attr_provider:I

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageColorTintColorProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    invoke-virtual {v0, p2, v1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;->setTag(ILjava/lang/Object;)V

    :cond_1
    const/4 p2, 0x0

    .line 665
    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;->setBackgroundColor(I)V

    .line 666
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;->setImageResource(I)V

    return-object v0
.end method

.method private generateTopBarTextButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 623
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 624
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextDefaultAttrProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    if-nez v1, :cond_0

    .line 625
    new-instance v1, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;

    invoke-direct {v1}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;-><init>()V

    .line 626
    const-string/jumbo v2, "textColor"

    sget v3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_topbar_text_btn_color_state_list:I

    invoke-virtual {v1, v2, v3}, Lcom/qmuiteam/qmui/skin/defaultAttr/QMUISkinSimpleDefaultAttrProvider;->setDefaultSkinAttr(Ljava/lang/String;I)V

    .line 628
    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextDefaultAttrProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    .line 631
    :cond_0
    sget v1, Lcom/qmuiteam/qmui/R$id;->qmui_skin_default_attr_provider:I

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextDefaultAttrProvider:Lcom/qmuiteam/qmui/skin/defaultAttr/IQMUISkinDefaultAttrProvider;

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTag(ILjava/lang/Object;)V

    const/4 v1, 0x0

    .line 632
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 633
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 634
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 635
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 636
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 637
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 638
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnPaddingHor:I

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 639
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 640
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTextSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTextSize(IF)V

    const/16 v1, 0x11

    .line 641
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 642
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private initVar()V
    .locals 1

    const/4 v0, -0x1

    .line 130
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftLastViewId:I

    .line 131
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightLastViewId:I

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    return-void
.end method

.method private makeSureTitleContainerView()Landroid/widget/LinearLayout;
    .locals 3

    .line 392
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 393
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 395
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 396
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 397
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerPaddingHor:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 398
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTitleContainerViewLp()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private updateTitleViewStyle()V
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_2

    .line 282
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->isNullOrEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextSizeWithSubTitle:I

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTextSize(I)V

    goto :goto_1

    .line 283
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextSize:I

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setTextSize(I)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public addLeftBackImageButton()Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 7

    .line 676
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mClearLeftPaddingWhenAddLeftBackView:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 677
    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->setPaddingLeft(Landroid/view/View;I)V

    .line 679
    :cond_0
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackViewWidth:I

    if-lez v0, :cond_1

    .line 680
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackDrawableRes:I

    sget v4, Lcom/qmuiteam/qmui/R$id;->qmui_topbar_item_left_back:I

    iget v5, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackViewWidth:I

    const/4 v6, -0x1

    const/4 v3, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftImageButton(IZIII)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object v0

    return-object v0

    .line 682
    :cond_1
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackDrawableRes:I

    sget v1, Lcom/qmuiteam/qmui/R$id;->qmui_topbar_item_left_back:I

    invoke-virtual {p0, v0, v1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftImageButton(II)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object v0

    return-object v0
.end method

.method public addLeftImageButton(II)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 1

    const/4 v0, 0x1

    .line 535
    invoke-virtual {p0, p1, v0, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftImageButton(IZI)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    return-object p1
.end method

.method public addLeftImageButton(IZI)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 6

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 539
    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftImageButton(IZIII)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    return-object p1
.end method

.method public addLeftImageButton(IZIII)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 0

    .line 551
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarImageButton(IZ)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    .line 552
    invoke-virtual {p0, p4, p5}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarImageButtonLayoutParams(II)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p1, p3, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-object p1
.end method

.method public addLeftTextButton(II)Landroid/widget/Button;
    .locals 1

    .line 573
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftTextButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object p1

    return-object p1
.end method

.method public addLeftTextButton(Ljava/lang/String;I)Landroid/widget/Button;
    .locals 1

    .line 584
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarTextButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p1

    .line 585
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarTextButtonLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-object p1
.end method

.method public addLeftView(Landroid/view/View;I)V
    .locals 2

    .line 430
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 432
    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_0

    .line 433
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    goto :goto_0

    .line 435
    :cond_0
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 437
    :goto_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addLeftView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-void
.end method

.method public addLeftView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V
    .locals 3

    .line 448
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftLastViewId:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x9

    .line 449
    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    .line 451
    :cond_0
    invoke-virtual {p3, v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 453
    :goto_0
    iput-boolean v2, p3, Landroid/widget/RelativeLayout$LayoutParams;->alignWithParent:Z

    .line 454
    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftLastViewId:I

    .line 455
    invoke-virtual {p1, p2}, Landroid/view/View;->setId(I)V

    .line 456
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    invoke-virtual {p0, p1, p3}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public addRightImageButton(II)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 1

    const/4 v0, 0x1

    .line 513
    invoke-virtual {p0, p1, v0, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightImageButton(IZI)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    return-object p1
.end method

.method public addRightImageButton(IZI)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 6

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 517
    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightImageButton(IZIII)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    return-object p1
.end method

.method public addRightImageButton(IZIII)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;
    .locals 0

    .line 529
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarImageButton(IZ)Lcom/qmuiteam/qmui/alpha/QMUIAlphaImageButton;

    move-result-object p1

    .line 530
    invoke-virtual {p0, p4, p5}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarImageButtonLayoutParams(II)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p1, p3, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-object p1
.end method

.method public addRightTextButton(II)Landroid/widget/Button;
    .locals 1

    .line 597
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightTextButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object p1

    return-object p1
.end method

.method public addRightTextButton(Ljava/lang/String;I)Landroid/widget/Button;
    .locals 1

    .line 608
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarTextButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p1

    .line 609
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarTextButtonLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-object p1
.end method

.method public addRightView(Landroid/view/View;I)V
    .locals 2

    .line 467
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 469
    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_0

    .line 470
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    goto :goto_0

    .line 472
    :cond_0
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 474
    :goto_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addRightView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V

    return-void
.end method

.method public addRightView(Landroid/view/View;ILandroid/widget/RelativeLayout$LayoutParams;)V
    .locals 2

    .line 485
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightLastViewId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0xb

    .line 486
    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 488
    invoke-virtual {p3, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    :goto_0
    const/4 v0, 0x1

    .line 490
    iput-boolean v0, p3, Landroid/widget/RelativeLayout$LayoutParams;->alignWithParent:Z

    .line 491
    iput p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightLastViewId:I

    .line 492
    invoke-virtual {p1, p2}, Landroid/view/View;->setId(I)V

    .line 493
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 494
    invoke-virtual {p0, p1, p3}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public computeAndSetBackgroundAlpha(III)I
    .locals 2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    sub-int/2addr p3, p2

    int-to-float p2, p3

    div-float/2addr p1, p2

    float-to-double p1, p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 751
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    const-wide v0, 0x406fe00000000000L    # 255.0

    mul-double/2addr p1, v0

    double-to-int p1, p1

    .line 753
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->setBackgroundAlpha(I)V

    return p1
.end method

.method disableBackgroundSetter()V
    .locals 1

    const/4 v0, 0x1

    .line 378
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mIsBackgroundSetterDisabled:Z

    const/4 v0, 0x0

    .line 379
    invoke-super {p0, v0}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public eachLeftRightView(Lcom/qmuiteam/qmui/widget/QMUITopBar$Action;)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 854
    :goto_0
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 855
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const/4 v3, 0x1

    invoke-interface {p1, v2, v1, v3}, Lcom/qmuiteam/qmui/widget/QMUITopBar$Action;->call(Landroid/view/View;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    .line 857
    :goto_1
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 858
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {p1, v2, v1, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar$Action;->call(Landroid/view/View;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public generateTopBarImageButtonLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;
    .locals 1

    const/4 v0, -0x1

    .line 498
    invoke-virtual {p0, v0, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->generateTopBarImageButtonLayoutParams(II)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public generateTopBarImageButtonLayoutParams(II)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 1

    if-lez p2, :cond_0

    goto :goto_0

    .line 505
    :cond_0
    iget p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnHeight:I

    .line 506
    :goto_0
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    iget p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnWidth:I

    :goto_1
    invoke-direct {v0, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 507
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getTopBarHeight()I

    move-result p1

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method public generateTopBarTextButtonLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;
    .locals 3

    .line 560
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnHeight:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 561
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getTopBarHeight()I

    move-result v1

    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnHeight:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method public getDefaultSkinAttrs()Landroidx/collection/SimpleArrayMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 850
    sget-object v0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->sDefaultSkinAttrs:Landroidx/collection/SimpleArrayMap;

    return-object v0
.end method

.method public getSubTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 244
    :cond_0
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public getTitleContainerRect()Landroid/graphics/Rect;
    .locals 2

    .line 362
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 363
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerRect:Landroid/graphics/Rect;

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    .line 366
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 368
    :cond_1
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerRect:Landroid/graphics/Rect;

    invoke-static {p0, v0, v1}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->getDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 370
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getTitleContainerView()Landroid/widget/LinearLayout;
    .locals 1

    .line 374
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public getTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    return-object v0
.end method

.method getTopBarHeight()I
    .locals 2

    .line 727
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarHeight:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 728
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_topbar_height:I

    invoke-static {v0, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarHeight:I

    .line 730
    :cond_0
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarHeight:I

    return v0
.end method

.method public handle(Lcom/qmuiteam/qmui/skin/QMUISkinManager;ILandroid/content/res/Resources$Theme;Landroidx/collection/SimpleArrayMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/skin/QMUISkinManager;",
            "I",
            "Landroid/content/res/Resources$Theme;",
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-eqz p4, :cond_3

    const/4 p2, 0x0

    .line 830
    :goto_0
    invoke-virtual {p4}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v0

    if-ge p2, v0, :cond_3

    .line 831
    invoke-virtual {p4, p2}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 832
    invoke-virtual {p4, p2}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_0

    goto :goto_1

    .line 836
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Lcom/qmuiteam/qmui/widget/QMUITopBarLayout;

    if-eqz v2, :cond_1

    const-string v2, "background"

    .line 837
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "bottomSeparator"

    .line 838
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 842
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, p0, p3, v0, v1}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultHandleSkinAttr(Landroid/view/View;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)V

    :cond_2
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 137
    sget v0, Lcom/qmuiteam/qmui/R$attr;->QMUITopBarStyle:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5

    .line 141
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 142
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_left_back_drawable_id:I

    sget v0, Lcom/qmuiteam/qmui/R$drawable;->qmui_icon_topbar_back:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackDrawableRes:I

    .line 143
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_left_back_width:I

    const/4 v0, -0x1

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftBackViewWidth:I

    .line 144
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_clear_left_padding_when_add_left_back_view:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mClearLeftPaddingWhenAddLeftBackView:Z

    .line 145
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_gravity:I

    const/16 v1, 0x11

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleGravity:I

    .line 146
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_text_size:I

    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->sp2px(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextSize:I

    .line 147
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_text_size_with_subtitle:I

    const/16 v1, 0x10

    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->sp2px(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextSizeWithSubTitle:I

    .line 148
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_subtitle_text_size:I

    const/16 v3, 0xb

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->sp2px(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTextSize:I

    .line 149
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_color:I

    sget v3, Lcom/qmuiteam/qmui/R$attr;->qmui_config_color_gray_1:I

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTextColor:I

    .line 150
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_subtitle_color:I

    sget v3, Lcom/qmuiteam/qmui/R$attr;->qmui_config_color_gray_4:I

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTextColor:I

    .line 151
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_margin_horizontal_when_no_btn_aside:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleMarginHorWhenNoBtnAside:I

    .line 152
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_container_padding_horizontal:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerPaddingHor:I

    .line 153
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_image_btn_width:I

    const/16 v3, 0x30

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p2, p3, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnWidth:I

    .line 154
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_image_btn_height:I

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarImageBtnHeight:I

    .line 155
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_text_btn_padding_horizontal:I

    const/16 v3, 0xc

    invoke-static {p1, v3}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnPaddingHor:I

    .line 156
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_text_btn_color_state_list:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    iput-object p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTextColor:Landroid/content/res/ColorStateList;

    .line 157
    sget p3, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_text_btn_text_size:I

    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->sp2px(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTextSize:I

    .line 159
    sget p1, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_title_bold:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    move-object p1, p3

    :goto_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleTypeface:Landroid/graphics/Typeface;

    .line 160
    sget p1, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_subtitle_bold:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_1
    move-object p1, p3

    :goto_1
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleTypeface:Landroid/graphics/Typeface;

    .line 161
    sget p1, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_qmui_topbar_text_btn_bold:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_2

    :cond_2
    move-object p1, p3

    :goto_2
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTopBarTextBtnTypeface:Landroid/graphics/Typeface;

    .line 162
    sget p1, Lcom/qmuiteam/qmui/R$styleable;->QMUITopBar_android_ellipsize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    .line 174
    iput-object p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    goto :goto_3

    .line 171
    :cond_3
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    goto :goto_3

    .line 168
    :cond_4
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    goto :goto_3

    .line 165
    :cond_5
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mEllipsize:Landroid/text/TextUtils$TruncateAt;

    .line 177
    :goto_3
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 182
    invoke-super {p0}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;->onAttachedToWindow()V

    .line 183
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 184
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 185
    instance-of v1, v0, Lcom/qmuiteam/qmui/widget/QMUICollapsingTopBarLayout;

    if-eqz v1, :cond_0

    .line 186
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->makeSureTitleContainerView()Landroid/widget/LinearLayout;

    return-void

    .line 189
    :cond_0
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 800
    invoke-super/range {p0 .. p5}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;->onLayout(ZIIII)V

    .line 801
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    .line 802
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p1

    .line 803
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v0

    sub-int/2addr p5, p3

    .line 804
    iget-object p3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p3

    sub-int/2addr p5, p3

    div-int/lit8 p5, p5, 0x2

    .line 805
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingLeft()I

    move-result p3

    .line 806
    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleGravity:I

    and-int/lit8 v1, v1, 0x7

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    sub-int/2addr p4, p2

    .line 808
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p2

    sub-int/2addr p4, p2

    div-int/lit8 p4, p4, 0x2

    goto :goto_1

    :cond_0
    const/4 p2, 0x0

    .line 812
    :goto_0
    iget-object p4, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-ge p2, p4, :cond_2

    .line 813
    iget-object p4, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/View;

    .line 814
    invoke-virtual {p4}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    .line 815
    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    add-int/2addr p3, p4

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 819
    :cond_2
    iget p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleMarginHorWhenNoBtnAside:I

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 821
    :goto_1
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    add-int/2addr p1, p4

    add-int/2addr v0, p5

    invoke-virtual {p2, p4, p5, p1, v0}, Landroid/widget/LinearLayout;->layout(IIII)V

    :cond_3
    return-void
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 759
    invoke-super {p0, p1, p2}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;->onMeasure(II)V

    .line 760
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    .line 762
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingLeft()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 763
    :goto_0
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x8

    if-ge v2, v3, :cond_1

    .line 764
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 765
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v4, :cond_0

    .line 766
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    add-int/2addr v0, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 770
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingRight()I

    move-result v2

    .line 771
    :goto_1
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 772
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 773
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v4, :cond_2

    .line 774
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    add-int/2addr v2, v3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 778
    :cond_3
    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleMarginHorWhenNoBtnAside:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 779
    iget v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleMarginHorWhenNoBtnAside:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 783
    iget v2, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleGravity:I

    and-int/lit8 v2, v2, 0x7

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4

    .line 787
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 788
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    goto :goto_2

    .line 791
    :cond_4
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    sub-int/2addr p1, v0

    sub-int/2addr p1, v1

    :goto_2
    const/high16 v0, 0x40000000    # 2.0f

    .line 793
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 794
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleContainerView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->measure(II)V

    :cond_5
    return-void
.end method

.method public removeAllLeftViews()V
    .locals 2

    .line 689
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 690
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 692
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftLastViewId:I

    .line 693
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mLeftViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public removeAllRightViews()V
    .locals 2

    .line 700
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 701
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 703
    iput v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightLastViewId:I

    .line 704
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mRightViewList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public removeCenterViewAndTitleView()V
    .locals 2

    .line 711
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mCenterView:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 712
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 713
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mCenterView:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->removeView(Landroid/view/View;)V

    .line 715
    :cond_0
    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mCenterView:Landroid/view/View;

    .line 718
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_3

    .line 719
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_2

    .line 720
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->removeView(Landroid/view/View;)V

    .line 722
    :cond_2
    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    :cond_3
    return-void
.end method

.method public setBackgroundAlpha(I)V
    .locals 1

    .line 739
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 384
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mIsBackgroundSetterDisabled:Z

    if-nez v0, :cond_0

    .line 385
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUIRelativeLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setCenterView(Landroid/view/View;)V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mCenterView:Landroid/view/View;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 203
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->removeView(Landroid/view/View;)V

    .line 205
    :cond_1
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mCenterView:Landroid/view/View;

    .line 206
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-nez v0, :cond_2

    .line 208
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    :cond_2
    const/16 v1, 0xd

    .line 211
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 212
    invoke-virtual {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setSubTitle(I)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 314
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->setSubTitle(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    move-result-object p1

    return-object p1
.end method

.method public setSubTitle(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 296
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->ensureSubTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    move-result-object v0

    .line 297
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    invoke-static {p1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->isNullOrEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    .line 299
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 301
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setVisibility(I)V

    .line 304
    :goto_0
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->updateTitleViewStyle()V

    return-object v0
.end method

.method public setTitle(I)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 221
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    move-result-object p1

    return-object p1
.end method

.method public setTitle(Ljava/lang/String;)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;
    .locals 1

    .line 230
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->ensureTitleView()Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    move-result-object v0

    .line 231
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    invoke-static {p1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->isNullOrEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    .line 233
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 235
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setVisibility(I)V

    :goto_0
    return-object v0
.end method

.method public setTitleGravity(I)V
    .locals 5

    .line 348
    iput p1, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleGravity:I

    .line 349
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v0, 0x11

    if-eq p1, v0, :cond_0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setPadding(IIII)V

    .line 355
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mSubTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_2

    .line 356
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 358
    :cond_2
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUITopBar;->requestLayout()V

    return-void
.end method

.method public showTitleView(Z)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUITopBar;->mTitleView:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 254
    :goto_0
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceView;->setVisibility(I)V

    :cond_1
    return-void
.end method
