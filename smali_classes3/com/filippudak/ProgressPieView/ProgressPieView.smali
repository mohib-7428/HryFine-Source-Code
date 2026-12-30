.class public Lcom/filippudak/ProgressPieView/ProgressPieView;
.super Landroid/view/View;
.source "ProgressPieView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;,
        Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_MAX:I = 0x64

.field private static final DEFAULT_PROGRESS:I = 0x0

.field private static final DEFAULT_START_ANGLE:I = -0x5a

.field private static final DEFAULT_STROKE_WIDTH:F = 3.0f

.field private static final DEFAULT_TEXT_SIZE:F = 14.0f

.field private static final DEFAULT_VIEW_SIZE:I = 0x60

.field public static final FAST_ANIMATION_SPEED:I = 0x1

.field public static final FILL_TYPE_CENTER:I = 0x1

.field public static final FILL_TYPE_RADIAL:I = 0x0

.field public static final MEDIUM_ANIMATION_SPEED:I = 0x19

.field public static final SLOW_ANIMATION_SPEED:I = 0x32

.field private static sTypefaceCache:Landroidx/collection/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

.field private mAnimationSpeed:I

.field private mBackgroundPaint:Landroid/graphics/Paint;

.field private mCounterclockwise:Z

.field private mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private mImage:Landroid/graphics/drawable/Drawable;

.field private mImageRect:Landroid/graphics/Rect;

.field private mInnerRectF:Landroid/graphics/RectF;

.field private mInverted:Z

.field private mListener:Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;

.field private mMax:I

.field private mProgress:I

.field private mProgressFillType:I

.field private mProgressPaint:Landroid/graphics/Paint;

.field private mShowImage:Z

.field private mShowStroke:Z

.field private mShowText:Z

.field private mStartAngle:I

.field private mStrokePaint:Landroid/graphics/Paint;

.field private mStrokeWidth:F

.field private mText:Ljava/lang/String;

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextSize:F

.field private mTypeface:Ljava/lang/String;

.field private mViewSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 48
    new-instance v0, Landroidx/collection/LruCache;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroidx/collection/LruCache;-><init>(I)V

    sput-object v0, Lcom/filippudak/ProgressPieView/ProgressPieView;->sTypefaceCache:Landroidx/collection/LruCache;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0, p1, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x64

    .line 52
    iput p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    const/4 p3, 0x0

    .line 53
    iput p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    const/16 v0, -0x5a

    .line 54
    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    .line 55
    iput-boolean p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    .line 56
    iput-boolean p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    const/high16 v1, 0x40400000    # 3.0f

    .line 58
    iput v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    .line 59
    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    const/high16 v1, 0x41600000    # 14.0f

    .line 60
    iput v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    .line 63
    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowImage:Z

    .line 71
    iput p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    const/16 p3, 0x19

    .line 73
    iput p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationSpeed:I

    .line 74
    new-instance p3, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;-><init>(Lcom/filippudak/ProgressPieView/ProgressPieView;Lcom/filippudak/ProgressPieView/ProgressPieView$1;)V

    iput-object p3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    .line 88
    invoke-direct {p0, p1, p2}, Lcom/filippudak/ProgressPieView/ProgressPieView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/filippudak/ProgressPieView/ProgressPieView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    return p0
.end method

.method static synthetic access$200(Lcom/filippudak/ProgressPieView/ProgressPieView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationSpeed:I

    return p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 92
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    .line 94
    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    .line 95
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    .line 97
    sget-object v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 98
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 100
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvMax:I

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    .line 101
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvProgress:I

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    .line 102
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvStartAngle:I

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    .line 103
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvInverted:I

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    .line 104
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvCounterclockwise:I

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    .line 105
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvStrokeWidth:I

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    .line 106
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvTypeface:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    .line 107
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_android_textSize:I

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    .line 108
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_android_text:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mText:Ljava/lang/String;

    .line 110
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvShowStroke:I

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    .line 111
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvShowText:I

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    .line 112
    sget v0, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvImage:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    .line 114
    sget v0, Lcom/filippudak/ProgressPieView/R$color;->default_background_color:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 115
    sget v1, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvBackgroundColor:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 116
    sget v1, Lcom/filippudak/ProgressPieView/R$color;->default_progress_color:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 117
    sget v2, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvProgressColor:I

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 118
    sget v2, Lcom/filippudak/ProgressPieView/R$color;->default_stroke_color:I

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 119
    sget v3, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvStrokeColor:I

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 120
    sget v3, Lcom/filippudak/ProgressPieView/R$color;->default_text_color:I

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    .line 121
    sget v3, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_android_textColor:I

    invoke-virtual {p1, v3, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 123
    sget v3, Lcom/filippudak/ProgressPieView/R$styleable;->ProgressPieView_ppvProgressFillType:I

    iget v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v3

    iput v3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    .line 125
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 127
    new-instance p1, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {p1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 128
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mBackgroundPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    .line 132
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 135
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    .line 136
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 137
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 138
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 140
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    .line 141
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 142
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 143
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 145
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    .line 146
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImageRect:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public animateProgressFill()V
    .locals 3

    .line 264
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->removeMessages(I)V

    .line 265
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    iget v2, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    invoke-virtual {v0, v2}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->setAnimateTo(I)V

    .line 266
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    invoke-virtual {v0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->sendEmptyMessage(I)Z

    .line 267
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public animateProgressFill(I)V
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->removeMessages(I)V

    .line 276
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    if-gt p1, v0, :cond_0

    if-ltz p1, :cond_0

    .line 280
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    invoke-virtual {v0, p1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->setAnimateTo(I)V

    .line 281
    iget-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    invoke-virtual {p1, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->sendEmptyMessage(I)Z

    .line 282
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void

    .line 277
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 278
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Animation progress (%d) is greater than the max progress (%d) or lower than 0 "

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAnimationSpeed()I
    .locals 1

    .line 257
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationSpeed:I

    return v0
.end method

.method public getBackgroundColor()I
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mBackgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 532
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getMax()I
    .locals 1

    .line 231
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    return v0
.end method

.method public getProgress()I
    .locals 1

    .line 298
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    return v0
.end method

.method public getProgressColor()I
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getProgressFillType()I
    .locals 1

    .line 575
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    return v0
.end method

.method public getStartAngle()I
    .locals 1

    .line 324
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    return v0
.end method

.method public getStrokeColor()I
    .locals 1

    .line 483
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getStrokeWidth()F
    .locals 1

    .line 499
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public getTextColor()I
    .locals 1

    .line 401
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public getTextSize()F
    .locals 1

    .line 417
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    return v0
.end method

.method public getTypeface()Ljava/lang/String;
    .locals 1

    .line 450
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    return-object v0
.end method

.method public isCounterclockwise()Z
    .locals 1

    .line 354
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    return v0
.end method

.method public isImageShowing()Z
    .locals 1

    .line 559
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowImage:Z

    return v0
.end method

.method public isInverted()Z
    .locals 1

    .line 339
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    return v0
.end method

.method public isStrokeShowing()Z
    .locals 1

    .line 516
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    return v0
.end method

.method public isTextShowing()Z
    .locals 1

    .line 467
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 162
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 163
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mViewSize:I

    int-to-float v2, v1

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 164
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mViewSize:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getHeight()I

    move-result v2

    iget v3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mViewSize:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 165
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 167
    iget-object v3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    int-to-float v0, v0

    invoke-virtual {v3, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    .line 170
    iget-object v3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 172
    iget-object v5, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    const/4 v8, 0x1

    iget-object v9, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mBackgroundPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/high16 v7, 0x43b40000    # 360.0f

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 174
    iget v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    if-eqz v4, :cond_3

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    .line 186
    iget v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mViewSize:I

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    iget v5, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    int-to-float v5, v5

    iget v6, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    mul-float/2addr v4, v5

    .line 187
    iget-boolean v5, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    if-eqz v5, :cond_1

    add-float/2addr v4, v1

    .line 188
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    sub-float/2addr v4, v1

    .line 190
    :cond_1
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 193
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Progress Fill = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 176
    :cond_3
    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    mul-int/lit16 v1, v1, 0x168

    iget v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    div-int/2addr v1, v4

    int-to-float v1, v1

    .line 177
    iget-boolean v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    if-eqz v4, :cond_4

    const/high16 v4, 0x43b40000    # 360.0f

    sub-float/2addr v1, v4

    .line 180
    :cond_4
    iget-boolean v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    if-eqz v4, :cond_5

    neg-float v1, v1

    :cond_5
    move v7, v1

    .line 183
    iget-object v5, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    int-to-float v6, v1

    const/4 v8, 0x1

    iget-object v9, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 196
    :goto_0
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    if-eqz v1, :cond_8

    .line 197
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 198
    sget-object v1, Lcom/filippudak/ProgressPieView/ProgressPieView;->sTypefaceCache:Landroidx/collection/LruCache;

    iget-object v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroidx/collection/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    if-nez v1, :cond_6

    .line 199
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 200
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 202
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 203
    sget-object v4, Lcom/filippudak/ProgressPieView/ProgressPieView;->sTypefaceCache:Landroidx/collection/LruCache;

    iget-object v5, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    invoke-virtual {v4, v5, v1}, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    :cond_6
    iget-object v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_7
    float-to-int v0, v0

    .line 209
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    iget-object v4, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    add-float/2addr v1, v4

    div-float/2addr v1, v2

    sub-float/2addr v3, v1

    float-to-int v1, v3

    .line 210
    iget-object v2, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mText:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v3, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 213
    :cond_8
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowImage:Z

    if-eqz v1, :cond_9

    .line 214
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 215
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImageRect:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 216
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImageRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getHeight()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 217
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImageRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 218
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 221
    :cond_9
    iget-boolean v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    if-eqz v0, :cond_a

    .line 222
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInnerRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_a
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 151
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    const/16 v0, 0x60

    .line 153
    invoke-static {v0, p1}, Lcom/filippudak/ProgressPieView/ProgressPieView;->resolveSize(II)I

    move-result p1

    .line 154
    invoke-static {v0, p2}, Lcom/filippudak/ProgressPieView/ProgressPieView;->resolveSize(II)I

    move-result p2

    .line 155
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mViewSize:I

    .line 157
    invoke-virtual {p0, p1, p2}, Lcom/filippudak/ProgressPieView/ProgressPieView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setAnimationSpeed(I)V
    .locals 0

    .line 250
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationSpeed:I

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mBackgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 394
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setCounterclockwise(Z)V
    .locals 0

    .line 362
    iput-boolean p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mCounterclockwise:Z

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    .line 541
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setImageResource(I)V
    .locals 1

    .line 549
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 550
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mImage:Landroid/graphics/drawable/Drawable;

    .line 551
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setInverted(Z)V
    .locals 0

    .line 347
    iput-boolean p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mInverted:Z

    return-void
.end method

.method public setMax(I)V
    .locals 2

    if-lez p1, :cond_0

    .line 238
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    if-lt p1, v0, :cond_0

    .line 242
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    .line 243
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void

    .line 239
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 240
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Max (%d) must be > 0 and >= %d"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setOnProgressListener(Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;)V
    .locals 0

    .line 593
    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mListener:Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;

    return-void
.end method

.method public setProgress(I)V
    .locals 3

    .line 305
    iget v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    if-gt p1, v0, :cond_2

    if-ltz p1, :cond_2

    .line 309
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    .line 310
    iget-object v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mListener:Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;

    if-eqz v1, :cond_1

    if-ne p1, v0, :cond_0

    .line 312
    invoke-interface {v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;->onProgressCompleted()V

    goto :goto_0

    .line 314
    :cond_0
    invoke-interface {v1, p1, v0}, Lcom/filippudak/ProgressPieView/ProgressPieView$OnProgressListener;->onProgressChanged(II)V

    .line 317
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void

    .line 306
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 307
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mMax:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Progress (%d) must be between %d and %d"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setProgressColor(I)V
    .locals 1

    .line 377
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setProgressFillType(I)V
    .locals 0

    .line 583
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgressFillType:I

    return-void
.end method

.method public setShowImage(Z)V
    .locals 0

    .line 567
    iput-boolean p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowImage:Z

    .line 568
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setShowStroke(Z)V
    .locals 0

    .line 524
    iput-boolean p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowStroke:Z

    .line 525
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setShowText(Z)V
    .locals 0

    .line 475
    iput-boolean p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mShowText:Z

    .line 476
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setStartAngle(I)V
    .locals 0

    .line 332
    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStartAngle:I

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 492
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .locals 1

    int-to-float p1, p1

    .line 507
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokeWidth:F

    .line 508
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 509
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mText:Ljava/lang/String;

    .line 443
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setTextSize(I)V
    .locals 1

    int-to-float p1, p1

    .line 425
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextSize:F

    .line 426
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 427
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public setTypeface(Ljava/lang/String;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mTypeface:Ljava/lang/String;

    .line 460
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method

.method public stopAnimating()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->removeMessages(I)V

    .line 290
    iget-object v0, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mAnimationHandler:Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;

    iget v1, p0, Lcom/filippudak/ProgressPieView/ProgressPieView;->mProgress:I

    invoke-virtual {v0, v1}, Lcom/filippudak/ProgressPieView/ProgressPieView$AnimationHandler;->setAnimateTo(I)V

    .line 291
    invoke-virtual {p0}, Lcom/filippudak/ProgressPieView/ProgressPieView;->invalidate()V

    return-void
.end method
