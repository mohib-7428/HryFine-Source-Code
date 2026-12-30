.class public Lcom/superluo/textbannerlibrary/TextBannerView;
.super Landroid/widget/RelativeLayout;
.source "TextBannerView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;
    }
.end annotation


# static fields
.field private static final DIRECTION_BOTTOM_TO_TOP:I = 0x0

.field private static final DIRECTION_LEFT_TO_RIGHT:I = 0x3

.field private static final DIRECTION_RIGHT_TO_LEFT:I = 0x2

.field private static final DIRECTION_TOP_TO_BOTTOM:I = 0x1

.field private static final GRAVITY_CENTER:I = 0x1

.field private static final GRAVITY_LEFT:I = 0x0

.field private static final GRAVITY_RIGHT:I = 0x2

.field private static final STRIKE:I = 0x0

.field private static final TYPE_BOLD:I = 0x1

.field private static final TYPE_ITALIC:I = 0x2

.field private static final TYPE_ITALIC_BOLD:I = 0x3

.field private static final TYPE_NORMAL:I = 0x0

.field private static final UNDER_LINE:I = 0x1


# instance fields
.field private animDuration:I

.field private direction:I

.field private hasSetAnimDuration:Z

.field private hasSetDirection:Z

.field private inAnimResId:I

.field private isDetachedFromWindow:Z

.field private isSingleLine:Z

.field private isStarted:Z

.field private mDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mFlags:I

.field private mGravity:I

.field private mInterval:I

.field private mListener:Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;

.field private mRunnable:Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;

.field private mTextColor:I

.field private mTextSize:I

.field private mTypeface:I

.field private mViewFlipper:Landroid/widget/ViewFlipper;

.field private outAnimResId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, v0}, Lcom/superluo/textbannerlibrary/TextBannerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 76
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0xbb8

    .line 35
    iput v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mInterval:I

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isSingleLine:Z

    const/high16 v1, -0x1000000

    .line 37
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextColor:I

    const/16 v1, 0x10

    .line 38
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextSize:I

    const/16 v1, 0x13

    .line 39
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    .line 44
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->hasSetDirection:Z

    .line 45
    iput v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->direction:I

    .line 50
    sget v1, Lcom/superluo/textbannerlibrary/R$anim;->anim_right_in:I

    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 52
    sget v1, Lcom/superluo/textbannerlibrary/R$anim;->anim_left_out:I

    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    .line 54
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->hasSetAnimDuration:Z

    const/16 v1, 0x5dc

    .line 55
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    const/4 v1, -0x1

    .line 56
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    .line 59
    iput v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    .line 195
    new-instance v1, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;-><init>(Lcom/superluo/textbannerlibrary/TextBannerView;Lcom/superluo/textbannerlibrary/TextBannerView$1;)V

    iput-object v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mRunnable:Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/superluo/textbannerlibrary/TextBannerView;)Landroid/widget/ViewFlipper;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    return-object p0
.end method

.method static synthetic access$100(Lcom/superluo/textbannerlibrary/TextBannerView;)Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mListener:Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/superluo/textbannerlibrary/TextBannerView;)Ljava/util/List;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/superluo/textbannerlibrary/TextBannerView;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isStarted:Z

    return p0
.end method

.method static synthetic access$500(Lcom/superluo/textbannerlibrary/TextBannerView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    return p0
.end method

.method static synthetic access$600(Lcom/superluo/textbannerlibrary/TextBannerView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    return p0
.end method

.method static synthetic access$700(Lcom/superluo/textbannerlibrary/TextBannerView;II)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/superluo/textbannerlibrary/TextBannerView;->setInAndOutAnimation(II)V

    return-void
.end method

.method static synthetic access$800(Lcom/superluo/textbannerlibrary/TextBannerView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mInterval:I

    return p0
.end method

.method static synthetic access$900(Lcom/superluo/textbannerlibrary/TextBannerView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    return p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 82
    sget-object v0, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 83
    sget p3, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setInterval:I

    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mInterval:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p3

    iput p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mInterval:I

    .line 84
    sget p3, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setSingleLine:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isSingleLine:Z

    .line 85
    sget p3, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setTextColor:I

    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextColor:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    iput p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextColor:I

    .line 86
    sget p3, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setTextSize:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 87
    sget p3, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setTextSize:I

    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    float-to-int p3, p3

    iput p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextSize:I

    int-to-float p3, p3

    .line 88
    invoke-static {p1, p3}, Lcom/superluo/textbannerlibrary/utils/DisplayUtils;->px2sp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextSize:I

    .line 90
    :cond_0
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setGravity:I

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/16 p3, 0x11

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0x15

    .line 99
    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    goto :goto_0

    .line 96
    :cond_2
    iput p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    goto :goto_0

    :cond_3
    const/16 p1, 0x13

    .line 93
    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    .line 102
    :goto_0
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setAnimDuration:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->hasSetAnimDuration:Z

    .line 103
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setAnimDuration:I

    iget v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    .line 104
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setDirection:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->hasSetDirection:Z

    .line 105
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setDirection:I

    iget v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->direction:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->direction:I

    .line 106
    iget-boolean v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->hasSetDirection:Z

    const/4 v3, 0x3

    if-eqz v2, :cond_8

    if-eqz p1, :cond_7

    if-eq p1, v1, :cond_6

    if-eq p1, v0, :cond_5

    if-eq p1, v3, :cond_4

    goto :goto_1

    .line 121
    :cond_4
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_left_in:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 122
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_right_out:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    goto :goto_1

    .line 117
    :cond_5
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_right_in:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 118
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_left_out:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    goto :goto_1

    .line 113
    :cond_6
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_top_in:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 114
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_bottom_out:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    goto :goto_1

    .line 109
    :cond_7
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_bottom_in:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 110
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_top_out:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    goto :goto_1

    .line 126
    :cond_8
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_right_in:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->inAnimResId:I

    .line 127
    sget p1, Lcom/superluo/textbannerlibrary/R$anim;->anim_left_out:I

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->outAnimResId:I

    .line 129
    :goto_1
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setFlags:I

    iget v2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    if-eqz p1, :cond_a

    if-eq p1, v1, :cond_9

    .line 138
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    goto :goto_2

    :cond_9
    const/16 p1, 0x9

    .line 135
    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    goto :goto_2

    .line 132
    :cond_a
    iput p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    .line 141
    :goto_2
    sget p1, Lcom/superluo/textbannerlibrary/R$styleable;->TextBannerViewStyle_setTypeface:I

    iget p3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    if-eq p1, v1, :cond_d

    if-eq p1, v0, :cond_c

    if-eq p1, v3, :cond_b

    goto :goto_3

    .line 150
    :cond_b
    iput v3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    goto :goto_3

    .line 147
    :cond_c
    iput v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    goto :goto_3

    .line 144
    :cond_d
    iput v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    .line 157
    :goto_3
    new-instance p1, Landroid/widget/ViewFlipper;

    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ViewFlipper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    .line 158
    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/widget/ViewFlipper;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    iget-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p0, p1}, Lcom/superluo/textbannerlibrary/TextBannerView;->addView(Landroid/view/View;)V

    .line 160
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->startViewAnimator()V

    .line 162
    iget-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    new-instance p2, Lcom/superluo/textbannerlibrary/TextBannerView$1;

    invoke-direct {p2, p0}, Lcom/superluo/textbannerlibrary/TextBannerView$1;-><init>(Lcom/superluo/textbannerlibrary/TextBannerView;)V

    invoke-virtual {p1, p2}, Landroid/widget/ViewFlipper;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setInAndOutAnimation(II)V
    .locals 2

    .line 219
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 220
    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 221
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {v0, p1}, Landroid/widget/ViewFlipper;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 223
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 224
    iget p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->animDuration:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 225
    iget-object p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p2, p1}, Landroid/widget/ViewFlipper;->setOutAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private setTextView(Landroid/widget/TextView;I)V
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    iget-boolean p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isSingleLine:Z

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 292
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 293
    iget p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextColor:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    iget p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTextSize:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 295
    iget p2, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 296
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p2

    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mFlags:I

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setFlags(I)V

    const/4 p2, 0x0

    .line 297
    iget v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mTypeface:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 316
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const/4 v0, 0x0

    .line 317
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isDetachedFromWindow:Z

    .line 318
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->startViewAnimator()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 309
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const/4 v0, 0x1

    .line 310
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isDetachedFromWindow:Z

    .line 311
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->stopViewAnimator()V

    return-void
.end method

.method public setDatas(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 232
    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    .line 233
    invoke-static {p1}, Lcom/superluo/textbannerlibrary/utils/DisplayUtils;->notEmpty(Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p1}, Landroid/widget/ViewFlipper;->removeAllViews()V

    const/4 p1, 0x0

    .line 235
    :goto_0
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 236
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-direct {p0, v0, p1}, Lcom/superluo/textbannerlibrary/TextBannerView;->setTextView(Landroid/widget/TextView;I)V

    .line 239
    iget-object v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {v1, v0, p1}, Landroid/widget/ViewFlipper;->addView(Landroid/view/View;I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setDatasWithDrawableIcon(Ljava/util/List;Landroid/graphics/drawable/Drawable;II)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/drawable/Drawable;",
            "II)V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    .line 254
    invoke-static {p1}, Lcom/superluo/textbannerlibrary/utils/DisplayUtils;->isEmpty(Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 257
    :cond_0
    iget-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p1}, Landroid/widget/ViewFlipper;->removeAllViews()V

    const/4 p1, 0x0

    move v0, p1

    .line 258
    :goto_0
    iget-object v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mDatas:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 259
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-direct {p0, v1, v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->setTextView(Landroid/widget/TextView;I)V

    const/16 v2, 0x8

    .line 262
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 263
    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    int-to-float v3, p3

    mul-float/2addr v3, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v3, v2

    float-to-int v2, v3

    .line 265
    invoke-virtual {p2, p1, p1, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne p4, v2, :cond_1

    .line 267
    invoke-virtual {v1, p2, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_1
    const/16 v2, 0x30

    if-ne p4, v2, :cond_2

    .line 269
    invoke-virtual {v1, v3, p2, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_2
    const/4 v2, 0x5

    if-ne p4, v2, :cond_3

    .line 271
    invoke-virtual {v1, v3, v3, p2, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_3
    const/16 v2, 0x50

    if-ne p4, v2, :cond_4

    .line 273
    invoke-virtual {v1, v3, v3, v3, p2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 277
    :cond_4
    :goto_1
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/superluo/textbannerlibrary/TextBannerView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 278
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 279
    iget v3, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mGravity:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 280
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 282
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    iget-object v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {v1, v2, v0}, Landroid/widget/ViewFlipper;->addView(Landroid/view/View;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public setItemOnClickListener(Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mListener:Lcom/superluo/textbannerlibrary/ITextBannerItemClickListener;

    return-void
.end method

.method public startViewAnimator()V
    .locals 3

    .line 184
    iget-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isStarted:Z

    if-nez v0, :cond_0

    .line 185
    iget-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isDetachedFromWindow:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 186
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isStarted:Z

    .line 187
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mRunnable:Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;

    iget v1, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mInterval:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/superluo/textbannerlibrary/TextBannerView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public stopViewAnimator()V
    .locals 1

    .line 176
    iget-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isStarted:Z

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->mRunnable:Lcom/superluo/textbannerlibrary/TextBannerView$AnimRunnable;

    invoke-virtual {p0, v0}, Lcom/superluo/textbannerlibrary/TextBannerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 178
    iput-boolean v0, p0, Lcom/superluo/textbannerlibrary/TextBannerView;->isStarted:Z

    :cond_0
    return-void
.end method
