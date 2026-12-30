.class public Lcom/google/android/ads/nativetemplates/TemplateView;
.super Landroid/widget/FrameLayout;
.source "TemplateView.java"


# static fields
.field private static final MEDIUM_TEMPLATE:Ljava/lang/String; = "medium_template"

.field private static final SMALL_TEMPLATE:Ljava/lang/String; = "small_template"


# instance fields
.field private adNotificationView:Landroid/widget/TextView;

.field private background:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private callToActionView:Landroid/widget/Button;

.field private iconView:Landroid/widget/ImageView;

.field private layoutInflater:Landroid/view/LayoutInflater;

.field private mediaView:Lcom/google/android/gms/ads/nativead/MediaView;

.field private nativeAd:Lcom/google/android/gms/ads/nativead/NativeAd;

.field private nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

.field private primaryView:Landroid/widget/TextView;

.field private ratingBar:Landroid/widget/RatingBar;

.field private secondaryView:Landroid/widget/TextView;

.field private styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

.field private templateType:I

.field private tertiaryView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/google/android/ads/nativetemplates/TemplateView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 71
    invoke-direct {p0, p1, p2}, Lcom/google/android/ads/nativetemplates/TemplateView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/google/android/ads/nativetemplates/TemplateView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private adHasOnlyStore(Lcom/google/android/gms/ads/nativead/NativeAd;)Z
    .locals 1

    .line 236
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getStore()Ljava/lang/String;

    move-result-object v0

    .line 237
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getAdvertiser()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private applyStyles()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getMainBackgroundColor()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 130
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->background:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v1, :cond_0

    .line 131
    invoke-virtual {v1, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 133
    :cond_0
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 134
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    :cond_1
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 137
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 139
    :cond_2
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 140
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 144
    :cond_3
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getPrimaryTextTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 145
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 146
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 149
    :cond_4
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getSecondaryTextTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 150
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 151
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 154
    :cond_5
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getTertiaryTextTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 155
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_6

    .line 156
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 159
    :cond_6
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getCallToActionTextTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 160
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    if-eqz v1, :cond_7

    .line 161
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 164
    :cond_7
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getPrimaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    .line 165
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v1}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getPrimaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    :cond_8
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getSecondaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 169
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v1}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getSecondaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    :cond_9
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getTertiaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 173
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v1}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getTertiaryTextTypefaceColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 176
    :cond_a
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getCallToActionTypefaceColor()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    if-eqz v0, :cond_b

    .line 177
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v1}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getCallToActionTypefaceColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 180
    :cond_b
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getCallToActionTextSize()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_c

    .line 181
    iget-object v2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    if-eqz v2, :cond_c

    .line 182
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 185
    :cond_c
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getPrimaryTextSize()F

    move-result v0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_d

    .line 186
    iget-object v2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v2, :cond_d

    .line 187
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    :cond_d
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getSecondaryTextSize()F

    move-result v0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_e

    .line 191
    iget-object v2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v2, :cond_e

    .line 192
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    :cond_e
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getTertiaryTextSize()F

    move-result v0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_f

    .line 196
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_f

    .line 197
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 200
    :cond_f
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getCallToActionBackgroundColor()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 201
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    if-eqz v1, :cond_10

    .line 202
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    :cond_10
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getPrimaryTextBackgroundColor()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 206
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_11

    .line 207
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    :cond_11
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getSecondaryTextBackgroundColor()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 211
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_12

    .line 212
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    :cond_12
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    invoke-virtual {v0}, Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;->getTertiaryTextBackgroundColor()Landroid/graphics/drawable/ColorDrawable;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 216
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v1, :cond_13

    .line 217
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    :cond_13
    invoke-virtual {p0}, Lcom/google/android/ads/nativetemplates/TemplateView;->invalidate()V

    .line 221
    invoke-virtual {p0}, Lcom/google/android/ads/nativetemplates/TemplateView;->requestLayout()V

    return-void
.end method

.method private areAllViewsInitialized()Z
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->mediaView:Lcom/google/android/gms/ads/nativead/MediaView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/google/android/ads/nativetemplates/R$styleable;->TemplateView:[I

    const/4 v2, 0x0

    .line 87
    invoke-virtual {v0, p2, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    .line 97
    :cond_1
    :try_start_0
    sget v0, Lcom/google/android/ads/nativetemplates/R$styleable;->TemplateView_gnt_template_type:I

    sget v1, Lcom/google/android/ads/nativetemplates/R$layout;->gnt_medium_template_view:I

    .line 98
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->templateType:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 104
    iget-object p2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->layoutInflater:Landroid/view/LayoutInflater;

    if-nez p2, :cond_2

    .line 105
    invoke-direct {p0, p1}, Lcom/google/android/ads/nativetemplates/TemplateView;->setLayoutInflater(Landroid/content/Context;)V

    .line 107
    :cond_2
    iget-object p1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->layoutInflater:Landroid/view/LayoutInflater;

    iget p2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->templateType:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void

    :catchall_0
    move-exception p1

    .line 101
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 102
    throw p1
.end method

.method private setLayoutInflater(Landroid/content/Context;)V
    .locals 1

    .line 111
    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->layoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public destroyNativeAd()V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAd:Lcom/google/android/gms/ads/nativead/NativeAd;

    if-eqz v0, :cond_0

    .line 313
    invoke-virtual {v0}, Lcom/google/android/gms/ads/nativead/NativeAd;->destroy()V

    :cond_0
    return-void
.end method

.method public getNativeAdView()Lcom/google/android/gms/ads/nativead/NativeAdView;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    return-object v0
.end method

.method public getStyles()Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    return-object v0
.end method

.method public getTemplateTypeName()Ljava/lang/String;
    .locals 2

    .line 318
    iget v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->templateType:I

    sget v1, Lcom/google/android/ads/nativetemplates/R$layout;->gnt_medium_template_view:I

    if-ne v0, v1, :cond_0

    .line 319
    const-string v0, "medium_template"

    return-object v0

    .line 320
    :cond_0
    iget v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->templateType:I

    sget v1, Lcom/google/android/ads/nativetemplates/R$layout;->gnt_small_template_view:I

    if-ne v0, v1, :cond_1

    .line 321
    const-string v0, "small_template"

    return-object v0

    .line 323
    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public onFinishInflate()V
    .locals 2

    .line 328
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 329
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->native_ad_view:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/ads/nativead/NativeAdView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    .line 330
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->primary:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    .line 331
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->secondary:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    .line 332
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->body:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    .line 334
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->rating_bar:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RatingBar;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    const/4 v1, 0x0

    .line 335
    invoke-virtual {v0, v1}, Landroid/widget/RatingBar;->setEnabled(Z)V

    .line 337
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->cta:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    .line 338
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->icon:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    .line 339
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->media_view:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/ads/nativead/MediaView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->mediaView:Lcom/google/android/gms/ads/nativead/MediaView;

    .line 340
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->background:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->background:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 341
    sget v0, Lcom/google/android/ads/nativetemplates/R$id;->ad_notification_view:I

    invoke-virtual {p0, v0}, Lcom/google/android/ads/nativetemplates/TemplateView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->adNotificationView:Landroid/widget/TextView;

    return-void
.end method

.method public setNativeAd(Lcom/google/android/gms/ads/nativead/NativeAd;)V
    .locals 13

    .line 242
    iput-object p1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAd:Lcom/google/android/gms/ads/nativead/NativeAd;

    .line 244
    invoke-direct {p0}, Lcom/google/android/ads/nativetemplates/TemplateView;->areAllViewsInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getStore()Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getAdvertiser()Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getHeadline()Ljava/lang/String;

    move-result-object v2

    .line 253
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getBody()Ljava/lang/String;

    move-result-object v3

    .line 254
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getCallToAction()Ljava/lang/String;

    move-result-object v4

    .line 255
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getStarRating()Ljava/lang/Double;

    move-result-object v5

    .line 256
    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAd;->getIcon()Lcom/google/android/gms/ads/nativead/NativeAd$Image;

    move-result-object v6

    .line 258
    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v8, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    invoke-virtual {v7, v8}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setCallToActionView(Landroid/view/View;)V

    .line 259
    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v8, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setHeadlineView(Landroid/view/View;)V

    .line 260
    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v8, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->mediaView:Lcom/google/android/gms/ads/nativead/MediaView;

    invoke-virtual {v7, v8}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setMediaView(Lcom/google/android/gms/ads/nativead/MediaView;)V

    .line 261
    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 264
    invoke-direct {p0, p1}, Lcom/google/android/ads/nativetemplates/TemplateView;->adHasOnlyStore(Lcom/google/android/gms/ads/nativead/NativeAd;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 265
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setStoreView(Landroid/view/View;)V

    goto :goto_0

    .line 267
    :cond_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 268
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v7, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setAdvertiserView(Landroid/view/View;)V

    move-object v0, v1

    goto :goto_0

    .line 267
    :cond_2
    const-string v0, ""

    .line 272
    :goto_0
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->primaryView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v7, 0x4

    if-eqz v2, :cond_3

    move v2, v7

    goto :goto_1

    :cond_3
    move v2, v8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 274
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->adNotificationView:Landroid/widget/TextView;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    move v7, v8

    :goto_2
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 275
    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->callToActionView:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    if-eqz v5, :cond_5

    .line 278
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmpl-double v2, v9, v11

    if-lez v2, :cond_5

    .line 279
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    invoke-virtual {v0, v8}, Landroid/widget/RatingBar;->setVisibility(I)V

    .line 281
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    invoke-virtual {v5}, Ljava/lang/Double;->floatValue()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/RatingBar;->setRating(F)V

    .line 283
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setStarRatingView(Landroid/view/View;)V

    goto :goto_3

    .line 285
    :cond_5
    iget-object v2, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->secondaryView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 287
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->ratingBar:Landroid/widget/RatingBar;

    invoke-virtual {v0, v1}, Landroid/widget/RatingBar;->setVisibility(I)V

    :goto_3
    if-eqz v6, :cond_6

    .line 291
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 292
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v6}, Lcom/google/android/gms/ads/nativead/NativeAd$Image;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 293
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setIconView(Landroid/view/View;)V

    goto :goto_4

    .line 295
    :cond_6
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 298
    :goto_4
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 299
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    iget-object v1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->tertiaryView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setBodyView(Landroid/view/View;)V

    .line 303
    :cond_7
    iget-object v0, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->nativeAdView:Lcom/google/android/gms/ads/nativead/NativeAdView;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/ads/nativead/NativeAdView;->setNativeAd(Lcom/google/android/gms/ads/nativead/NativeAd;)V

    return-void
.end method

.method public setStyles(Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/google/android/ads/nativetemplates/TemplateView;->styles:Lcom/google/android/ads/nativetemplates/NativeTemplateStyle;

    .line 120
    invoke-direct {p0}, Lcom/google/android/ads/nativetemplates/TemplateView;->applyStyles()V

    return-void
.end method
