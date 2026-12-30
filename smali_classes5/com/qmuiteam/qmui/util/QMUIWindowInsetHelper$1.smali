.class final Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;
.super Ljava/lang/Object;
.source "QMUIWindowInsetHelper.java"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->apply(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 4

    .line 70
    invoke-static {}, Lcom/qmuiteam/qmui/util/QMUINotchHelper;->isNotchOfficialSupport()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$000()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 71
    :goto_0
    invoke-static {}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$000()I

    move-result v3

    if-nez v3, :cond_2

    .line 73
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->getDisplayCutout()Landroidx/core/view/DisplayCutoutCompat;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 76
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_layout_display_cutout:I

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 77
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->consumeDisplayCutout()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    goto :goto_1

    .line 79
    :cond_1
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->consumeDisplayCutout()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 80
    sget v3, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_layout_display_cutout:I

    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 81
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 83
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_window_inset_layout_display_cutout:I

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    move v2, v0

    .line 88
    :goto_1
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_4

    .line 89
    invoke-static {}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$008()I

    .line 90
    instance-of v0, p1, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    if-eqz v0, :cond_3

    .line 91
    move-object v0, p1

    check-cast v0, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    .line 92
    invoke-interface {v0, p2}, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;->applySystemWindowInsets21(Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 94
    :cond_3
    invoke-static {}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$010()I

    :cond_4
    if-eqz v2, :cond_5

    .line 98
    invoke-static {p1}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$100(Landroid/view/View;)V

    :cond_5
    return-object p2
.end method
