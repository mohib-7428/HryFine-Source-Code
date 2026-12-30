.class public Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
.super Ljava/lang/Object;
.source "QMUITabBuilder.java"


# instance fields
.field private allowIconDrawOutside:Z

.field private dynamicChangeIconColor:Z

.field private gravity:I

.field private iconPosition:I

.field private iconTextGap:I

.field private normalColor:I

.field private normalColorAttr:I

.field private normalDrawable:Landroid/graphics/drawable/Drawable;

.field private normalDrawableAttr:I

.field normalTabIconHeight:I

.field private normalTabIconWidth:I

.field private normalTextSize:I

.field private normalTypeface:Landroid/graphics/Typeface;

.field private selectColor:I

.field private selectTextSize:I

.field private selectedColorAttr:I

.field private selectedDrawable:Landroid/graphics/drawable/Drawable;

.field private selectedDrawableAttr:I

.field selectedTabIconScale:F

.field private selectedTypeface:Landroid/graphics/Typeface;

.field private signCount:I

.field private signCountBottomMarginWithIconOrText:I

.field private signCountDigits:I

.field private signCountLeftMarginWithIconOrText:I

.field private skinChangeNormalWithTintColor:Z

.field private skinChangeSelectedWithTintColor:Z

.field private skinChangeWithTintColor:Z

.field private text:Ljava/lang/CharSequence;

.field typefaceUpdateAreaPercent:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    .line 42
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    .line 47
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    .line 53
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    const/4 v1, 0x1

    .line 54
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    .line 55
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    .line 69
    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_tab_normal_color:I

    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 73
    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_tab_selected_color:I

    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    .line 78
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    .line 83
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    .line 88
    iput v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    const/16 v2, 0x11

    .line 92
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    const/4 v2, -0x1

    .line 111
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    .line 115
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 119
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    const/high16 v2, 0x3e800000    # 0.25f

    .line 121
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    .line 126
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    const/4 v0, 0x2

    .line 132
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    .line 150
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->allowIconDrawOutside:Z

    .line 154
    invoke-static {p1, v0}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconTextGap:I

    const/16 v0, 0xc

    .line 155
    invoke-static {p1, v0}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectTextSize:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTextSize:I

    const/4 v0, 0x3

    .line 156
    invoke-static {p1, v0}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountLeftMarginWithIconOrText:I

    .line 157
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountBottomMarginWithIconOrText:I

    return-void
.end method

.method constructor <init>(Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;)V
    .locals 3

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    .line 42
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    .line 47
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    .line 53
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    const/4 v1, 0x1

    .line 54
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    .line 55
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    .line 69
    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_tab_normal_color:I

    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 73
    sget v2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_tab_selected_color:I

    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    .line 78
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    .line 83
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    .line 88
    iput v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    const/16 v2, 0x11

    .line 92
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    const/4 v2, -0x1

    .line 111
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    .line 115
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 119
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    const/high16 v2, 0x3e800000    # 0.25f

    .line 121
    iput v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    .line 126
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    const/4 v0, 0x2

    .line 132
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    .line 150
    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->allowIconDrawOutside:Z

    .line 161
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    .line 162
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    .line 163
    iget-object v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    .line 164
    iget-object v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    .line 165
    iget-boolean v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    .line 166
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTextSize:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTextSize:I

    .line 167
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectTextSize:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectTextSize:I

    .line 168
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 169
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    .line 170
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    .line 171
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    .line 172
    iget-object v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->text:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->text:Ljava/lang/CharSequence;

    .line 173
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    .line 174
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    .line 175
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountLeftMarginWithIconOrText:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountLeftMarginWithIconOrText:I

    .line 176
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountBottomMarginWithIconOrText:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountBottomMarginWithIconOrText:I

    .line 177
    iget-object v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTypeface:Landroid/graphics/Typeface;

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTypeface:Landroid/graphics/Typeface;

    .line 178
    iget-object v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTypeface:Landroid/graphics/Typeface;

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTypeface:Landroid/graphics/Typeface;

    .line 179
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    .line 180
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    .line 181
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    .line 182
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconTextGap:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconTextGap:I

    .line 183
    iget-boolean v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->allowIconDrawOutside:Z

    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->allowIconDrawOutside:Z

    .line 184
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    .line 185
    iget-boolean v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    .line 186
    iget-boolean v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    .line 187
    iget-boolean v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    .line 188
    iget v0, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    .line 189
    iget p1, p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    return-void
.end method


# virtual methods
.method public build(Landroid/content/Context;)Lcom/qmuiteam/qmui/widget/tab/QMUITab;
    .locals 5

    .line 336
    new-instance v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->text:Ljava/lang/CharSequence;

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/widget/tab/QMUITab;-><init>(Ljava/lang/CharSequence;)V

    .line 337
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    if-nez v1, :cond_1

    .line 338
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    if-nez v1, :cond_0

    .line 339
    iget v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    if-eqz v1, :cond_0

    .line 340
    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    .line 344
    :cond_0
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    if-nez v1, :cond_1

    .line 345
    iget v1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    if-eqz v1, :cond_1

    .line 346
    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    .line 351
    :cond_1
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    iput-boolean p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->skinChangeWithTintColor:Z

    .line 352
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    iput-boolean p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->skinChangeNormalWithTintColor:Z

    .line 353
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    iput-boolean p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->skinChangeSelectedWithTintColor:Z

    .line 355
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_4

    .line 356
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    const/4 v1, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_2

    goto :goto_0

    .line 361
    :cond_2
    new-instance p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    invoke-direct {p1, v2, v3, v1}, Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Z)V

    iput-object p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->tabIcon:Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;

    goto :goto_1

    .line 357
    :cond_3
    :goto_0
    new-instance p1, Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {p1, v2, v3, v4}, Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Z)V

    iput-object p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->tabIcon:Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;

    .line 359
    iget-boolean p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->skinChangeNormalWithTintColor:Z

    iput-boolean p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->skinChangeSelectedWithTintColor:Z

    .line 363
    :goto_1
    iget-object p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->tabIcon:Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;

    iget v2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    iget v3, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    invoke-virtual {p1, v1, v1, v2, v3}, Lcom/qmuiteam/qmui/widget/tab/QMUITabIcon;->setBounds(IIII)V

    .line 365
    :cond_4
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalIconAttr:I

    .line 366
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectedIconAttr:I

    .line 367
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalTabIconWidth:I

    .line 368
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalTabIconHeight:I

    .line 369
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectedTabIconScale:F

    .line 370
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->gravity:I

    .line 371
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->iconPosition:I

    .line 372
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTextSize:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalTextSize:I

    .line 373
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectTextSize:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectedTextSize:I

    .line 374
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTypeface:Landroid/graphics/Typeface;

    iput-object p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalTypeface:Landroid/graphics/Typeface;

    .line 375
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTypeface:Landroid/graphics/Typeface;

    iput-object p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectedTypeface:Landroid/graphics/Typeface;

    .line 376
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalColorAttr:I

    .line 377
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectedColorAttr:I

    .line 378
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->normalColor:I

    .line 379
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->selectColor:I

    .line 380
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->signCount:I

    .line 381
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->signCountDigits:I

    .line 382
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountLeftMarginWithIconOrText:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->signCountLeftMarginWithIconOrText:I

    .line 383
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountBottomMarginWithIconOrText:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->signCountBottomMarginWithIconOrText:I

    .line 384
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconTextGap:I

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->iconTextGap:I

    .line 385
    iget p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    iput p1, v0, Lcom/qmuiteam/qmui/widget/tab/QMUITab;->typefaceUpdateAreaPercent:F

    return-object v0
.end method

.method public setAllowIconDrawOutside(Z)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 193
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->allowIconDrawOutside:Z

    return-object p0
.end method

.method public setColor(II)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 296
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 297
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    .line 298
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    .line 299
    iput p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    return-object p0
.end method

.method public setColorAttr(II)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 280
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 281
    iput p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    return-object p0
.end method

.method public setDynamicChangeIconColor(Z)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 316
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->dynamicChangeIconColor:Z

    return-object p0
.end method

.method public setGravity(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 321
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->gravity:I

    return-object p0
.end method

.method public setIconPosition(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 326
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconPosition:I

    return-object p0
.end method

.method public setIconTextGap(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 262
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->iconTextGap:I

    return-object p0
.end method

.method public setNormalColor(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 304
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    .line 305
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColor:I

    return-object p0
.end method

.method public setNormalColorAttr(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 286
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalColorAttr:I

    return-object p0
.end method

.method public setNormalDrawable(Landroid/graphics/drawable/Drawable;)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setNormalDrawableAttr(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 208
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalDrawableAttr:I

    return-object p0
.end method

.method public setNormalIconSizeInfo(II)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 251
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconWidth:I

    .line 252
    iput p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTabIconHeight:I

    return-object p0
.end method

.method public setSelectColor(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 310
    iput v0, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    .line 311
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectColor:I

    return-object p0
.end method

.method public setSelectedColorAttr(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 291
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedColorAttr:I

    return-object p0
.end method

.method public setSelectedDrawable(Landroid/graphics/drawable/Drawable;)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setSelectedDrawableAttr(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 218
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedDrawableAttr:I

    return-object p0
.end method

.method public setSelectedIconScale(F)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 257
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTabIconScale:F

    return-object p0
.end method

.method public setSignCount(I)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 267
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCount:I

    return-object p0
.end method

.method public setSignCountMarginInfo(III)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 273
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountDigits:I

    .line 274
    iput p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountLeftMarginWithIconOrText:I

    .line 275
    iput p3, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->signCountBottomMarginWithIconOrText:I

    return-object p0
.end method

.method public setText(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 331
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->text:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setTextSize(II)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 239
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTextSize:I

    .line 240
    iput p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectTextSize:I

    return-object p0
.end method

.method public setTypeface(Landroid/graphics/Typeface;Landroid/graphics/Typeface;)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->normalTypeface:Landroid/graphics/Typeface;

    .line 246
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->selectedTypeface:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public setTypefaceUpdateAreaPercent(F)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 198
    iput p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->typefaceUpdateAreaPercent:F

    return-object p0
.end method

.method public skinChangeNormalWithTintColor(Z)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 229
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeNormalWithTintColor:Z

    return-object p0
.end method

.method public skinChangeSelectedWithTintColor(Z)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0

    .line 234
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeSelectedWithTintColor:Z

    return-object p0
.end method

.method public skinChangeWithTintColor(Z)Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 224
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/tab/QMUITabBuilder;->skinChangeWithTintColor:Z

    return-object p0
.end method
