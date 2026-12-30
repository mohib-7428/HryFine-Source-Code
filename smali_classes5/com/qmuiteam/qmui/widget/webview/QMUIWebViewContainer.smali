.class public Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;
.super Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;
.source "QMUIWebViewContainer.java"


# instance fields
.field private mOnScrollChangeListener:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;

.field private mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;)Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mOnScrollChangeListener:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;

    return-object p0
.end method


# virtual methods
.method public addWebView(Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;Z)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    .line 52
    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->setNeedDispatchSafeAreaInset(Z)V

    .line 53
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    new-instance p2, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer$1;

    invoke-direct {p2, p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer$1;-><init>(Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;)V

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->addCustomOnScrollChangeListener(Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;)V

    .line 61
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->getWebViewLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public applySystemWindowInsets19(Landroid/graphics/Rect;)Z
    .locals 3

    .line 92
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->getFitsSystemWindows()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 94
    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsets(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 95
    iget p1, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->setPadding(IIII)V

    const/4 p1, 0x1

    return p1

    .line 98
    :cond_0
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->applySystemWindowInsets19(Landroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public applySystemWindowInsets21(Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 6

    .line 104
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->getFitsSystemWindows()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 105
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I

    move-result v0

    .line 106
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I

    move-result v1

    .line 107
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I

    move-result v2

    .line 108
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I

    move-result v3

    .line 110
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUINotchHelper;->needFixLandscapeNotchAreaFitSystemWindow(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 112
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUINotchHelper;->getSafeInsetLeft(Landroid/view/View;)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 113
    invoke-static {p0}, Lcom/qmuiteam/qmui/util/QMUINotchHelper;->getSafeInsetRight(Landroid/view/View;)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 116
    :cond_0
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v0, v2, v1, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 117
    invoke-static {p0, v4}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->computeInsets(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 118
    iget v0, v4, Landroid/graphics/Rect;->left:I

    iget v1, v4, Landroid/graphics/Rect;->top:I

    iget v2, v4, Landroid/graphics/Rect;->right:I

    iget v3, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->setPadding(IIII)V

    .line 119
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->consumeSystemWindowInsets()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1

    .line 121
    :cond_1
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->applySystemWindowInsets21(Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1
.end method

.method public destroy()V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->removeView(Landroid/view/View;)V

    .line 78
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->removeAllViews()V

    .line 79
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 80
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 81
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->destroy()V

    return-void
.end method

.method protected getWebViewLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 65
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public setCustomOnScrollChangeListener(Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mOnScrollChangeListener:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView$OnScrollChangeListener;

    return-void
.end method

.method public setNeedDispatchSafeAreaInset(Z)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/webview/QMUIWebViewContainer;->mWebView:Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/widget/webview/QMUIWebView;->setNeedDispatchSafeAreaInset(Z)V

    :cond_0
    return-void
.end method
