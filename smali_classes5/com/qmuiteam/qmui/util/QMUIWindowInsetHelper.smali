.class public Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;
.super Ljava/lang/Object;
.source "QMUIWindowInsetHelper.java"


# static fields
.field private static sCurrentWindowInsetDepth:I

.field private static sCustomHandlerContainerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/view/ViewGroup;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCustomHandlerContainerList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 53
    sput v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 50
    sget v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    return v0
.end method

.method static synthetic access$008()I
    .locals 2

    .line 50
    sget v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    return v0
.end method

.method static synthetic access$010()I
    .locals 2

    .line 50
    sget v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCurrentWindowInsetDepth:I

    return v0
.end method

.method static synthetic access$100(Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->dispatchNotchInsetChange(Landroid/view/View;)V

    return-void
.end method

.method public static addHandleContainer(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/view/ViewGroup;",
            ">;)V"
        }
    .end annotation

    .line 236
    sget-object v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCustomHandlerContainerList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static apply(Landroid/view/ViewGroup;)V
    .locals 2

    .line 60
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    if-eqz v0, :cond_0

    .line 63
    new-instance v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;-><init>()V

    invoke-static {p0, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    return-void

    .line 61
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " must implement IWindowInsetLayout"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static computeInsets(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    .line 240
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 241
    instance-of v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    if-eqz v0, :cond_0

    .line 242
    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-static {p1, p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsetsWithConstraint(Landroid/graphics/Rect;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)V

    goto :goto_0

    .line 244
    :cond_0
    invoke-static {p1, p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsetsWithGravity(Landroid/graphics/Rect;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    return-void
.end method

.method public static computeInsetsWithConstraint(Landroid/graphics/Rect;Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)V
    .locals 3

    .line 290
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->width:I

    const/4 v1, 0x0

    const/4 v2, -0x2

    if-ne v0, v2, :cond_1

    .line 291
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->leftToLeft:I

    if-nez v0, :cond_0

    .line 292
    iput v1, p0, Landroid/graphics/Rect;->right:I

    goto :goto_0

    .line 293
    :cond_0
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->rightToRight:I

    if-nez v0, :cond_1

    .line 294
    iput v1, p0, Landroid/graphics/Rect;->left:I

    .line 298
    :cond_1
    :goto_0
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->height:I

    if-ne v0, v2, :cond_3

    .line 299
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    if-nez v0, :cond_2

    .line 300
    iput v1, p0, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 301
    :cond_2
    iget p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    if-nez p1, :cond_3

    .line 302
    iput v1, p0, Landroid/graphics/Rect;->top:I

    :cond_3
    :goto_1
    return-void
.end method

.method public static computeInsetsWithGravity(Landroid/graphics/Rect;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 5

    .line 251
    instance-of v0, p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 252
    move-object v0, p1

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-ne v0, v1, :cond_1

    const/16 v0, 0x33

    .line 264
    :cond_1
    iget v2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v3, 0x0

    if-eq v2, v1, :cond_4

    and-int/lit8 v2, v0, 0x7

    const/4 v4, 0x3

    if-eq v2, v4, :cond_3

    const/4 v4, 0x5

    if-eq v2, v4, :cond_2

    goto :goto_1

    .line 271
    :cond_2
    iput v3, p0, Landroid/graphics/Rect;->left:I

    goto :goto_1

    .line 268
    :cond_3
    iput v3, p0, Landroid/graphics/Rect;->right:I

    .line 276
    :cond_4
    :goto_1
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p1, v1, :cond_7

    and-int/lit8 p1, v0, 0x70

    const/16 v0, 0x30

    if-eq p1, v0, :cond_6

    const/16 v0, 0x50

    if-eq p1, v0, :cond_5

    goto :goto_2

    .line 283
    :cond_5
    iput v3, p0, Landroid/graphics/Rect;->top:I

    goto :goto_2

    .line 280
    :cond_6
    iput v3, p0, Landroid/graphics/Rect;->bottom:I

    :cond_7
    :goto_2
    return-void
.end method

.method public static defaultApplySystemWindowInsets19(Landroid/view/ViewGroup;Landroid/graphics/Rect;)Z
    .locals 8

    .line 107
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x64

    invoke-static {v1, v2}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 108
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->shouldInterceptKeyboardInset(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    if-eqz v0, :cond_0

    .line 110
    move-object v0, p0

    check-cast v0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;->onHandleKeyboard(I)V

    goto :goto_0

    .line 112
    :cond_0
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->setPaddingBottom(Landroid/view/View;I)V

    .line 114
    :goto_0
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_keyboard_area_consumer:I

    sget-object v1, Lcom/qmuiteam/qmui/util/QMUIKeyboardHelper;->KEYBOARD_CONSUMER:Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 115
    iput v2, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 117
    :cond_1
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_keyboard_area_consumer:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    .line 118
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    if-eqz v0, :cond_2

    .line 119
    move-object v0, p0

    check-cast v0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    invoke-interface {v0, v2}, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;->onHandleKeyboard(I)V

    goto :goto_1

    .line 121
    :cond_2
    invoke-static {p0, v2}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->setPaddingBottom(Landroid/view/View;I)V

    :goto_1
    move v0, v2

    move v1, v0

    .line 125
    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_8

    .line 126
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 127
    invoke-static {v3}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->jumpDispatch(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_4

    .line 131
    :cond_3
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 132
    invoke-static {v3, v4}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsets(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 134
    invoke-static {v3}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->isHandleContainer(Landroid/view/View;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 135
    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v6, v4, Landroid/graphics/Rect;->top:I

    iget v7, v4, Landroid/graphics/Rect;->right:I

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    .line 137
    :cond_4
    instance-of v5, v3, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    const/4 v6, 0x1

    if-eqz v5, :cond_7

    .line 138
    check-cast v3, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    invoke-interface {v3, v4}, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;->applySystemWindowInsets19(Landroid/graphics/Rect;)Z

    move-result v3

    if-nez v1, :cond_6

    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    move v1, v2

    goto :goto_4

    :cond_6
    :goto_3
    move v1, v6

    goto :goto_4

    .line 141
    :cond_7
    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v3, v4}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->defaultApplySystemWindowInsets19(Landroid/view/ViewGroup;Landroid/graphics/Rect;)Z

    move-result v3

    if-nez v1, :cond_6

    if-eqz v3, :cond_5

    goto :goto_3

    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_8
    return v1
.end method

.method public static defaultApplySystemWindowInsets21(Landroid/view/ViewGroup;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 9

    .line 153
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x64

    invoke-static {v1, v2}, Lcom/qmuiteam/qmui/util/QMUIDisplayHelper;->dp2px(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 154
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->shouldInterceptKeyboardInset(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    if-eqz v0, :cond_0

    .line 157
    move-object v0, p0

    check-cast v0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;->onHandleKeyboard(I)V

    goto :goto_0

    .line 159
    :cond_0
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I

    move-result v0

    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->setPaddingBottom(Landroid/view/View;I)V

    .line 161
    :goto_0
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_keyboard_area_consumer:I

    sget-object v1, Lcom/qmuiteam/qmui/util/QMUIKeyboardHelper;->KEYBOARD_CONSUMER:Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    const/4 v0, 0x1

    goto :goto_2

    .line 163
    :cond_1
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    if-eqz v0, :cond_2

    .line 164
    move-object v0, p0

    check-cast v0, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;

    invoke-interface {v0, v2}, Lcom/qmuiteam/qmui/widget/IWindowInsetKeyboardConsumer;->onHandleKeyboard(I)V

    goto :goto_1

    .line 166
    :cond_2
    invoke-static {p0, v2}, Lcom/qmuiteam/qmui/util/QMUIViewHelper;->setPaddingBottom(Landroid/view/View;I)V

    .line 168
    :goto_1
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_keyboard_area_consumer:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    move v0, v2

    :goto_2
    move v1, v2

    .line 170
    :goto_3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 171
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 173
    invoke-static {v3}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->jumpDispatch(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_5

    .line 177
    :cond_3
    new-instance v4, Landroid/graphics/Rect;

    .line 178
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I

    move-result v5

    .line 179
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I

    move-result v6

    .line 180
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I

    move-result v7

    if-eqz v0, :cond_4

    move v8, v2

    goto :goto_4

    .line 181
    :cond_4
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I

    move-result v8

    :goto_4
    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 182
    invoke-static {v3, v4}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsets(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 183
    invoke-static {v3}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->isHandleContainer(Landroid/view/View;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 184
    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v6, v4, Landroid/graphics/Rect;->top:I

    iget v7, v4, Landroid/graphics/Rect;->right:I

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_5

    .line 186
    :cond_5
    new-instance v5, Landroidx/core/view/WindowInsetsCompat$Builder;

    invoke-direct {v5, p1}, Landroidx/core/view/WindowInsetsCompat$Builder;-><init>(Landroidx/core/view/WindowInsetsCompat;)V

    .line 187
    invoke-static {v4}, Landroidx/core/graphics/Insets;->of(Landroid/graphics/Rect;)Landroidx/core/graphics/Insets;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroidx/core/view/WindowInsetsCompat$Builder;->setSystemWindowInsets(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsCompat$Builder;

    move-result-object v4

    .line 188
    invoke-virtual {v4}, Landroidx/core/view/WindowInsetsCompat$Builder;->build()Landroidx/core/view/WindowInsetsCompat;

    move-result-object v4

    .line 189
    invoke-static {v3, v4}, Landroidx/core/view/ViewCompat;->dispatchApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 192
    :cond_6
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->consumeSystemWindowInsets()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method private static dispatchNotchInsetChange(Landroid/view/View;)V
    .locals 3

    .line 197
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/INotchInsetConsumer;

    if-eqz v0, :cond_0

    .line 198
    move-object v0, p0

    check-cast v0, Lcom/qmuiteam/qmui/widget/INotchInsetConsumer;

    invoke-interface {v0}, Lcom/qmuiteam/qmui/widget/INotchInsetConsumer;->notifyInsetMaybeChanged()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 203
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/qmuiteam/qmui/util/InterceptNotchInsetDispatch;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    if-nez v0, :cond_1

    .line 204
    check-cast p0, Landroid/view/ViewGroup;

    .line 205
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 207
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->dispatchNotchInsetChange(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static isHandleContainer(Landroid/view/View;)Z
    .locals 3

    .line 221
    instance-of v0, p0, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    const/4 v1, 0x1

    if-nez v0, :cond_3

    instance-of v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-nez v0, :cond_3

    instance-of v0, p0, Landroidx/drawerlayout/widget/DrawerLayout;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    sget-object v0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->sCustomHandlerContainerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 228
    invoke-virtual {v2, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public static jumpDispatch(Landroid/view/View;)Z
    .locals 1

    .line 217
    invoke-virtual {p0}, Landroid/view/View;->getFitsSystemWindows()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->isHandleContainer(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static shouldInterceptKeyboardInset(Landroid/view/ViewGroup;)Z
    .locals 1

    .line 213
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/qmuiteam/qmui/util/DoNotInterceptKeyboardInset;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
