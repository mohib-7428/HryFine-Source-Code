.class public Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;
.super Lcom/google/android/material/appbar/AppBarLayout;
.source "QMUIAppBarLayout.java"

# interfaces
.implements Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;


# instance fields
.field private mLastInsetField:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/google/android/material/appbar/AppBarLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 53
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/google/android/material/appbar/AppBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 53
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;

    return-void
.end method


# virtual methods
.method public applySystemWindowInsets19(Landroid/graphics/Rect;)Z
    .locals 4

    .line 57
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getFitsSystemWindows(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 58
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 61
    :try_start_0
    const-class v0, Lcom/google/android/material/appbar/AppBarLayout;

    const-string v1, "lastInsets"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 64
    :catch_0
    :try_start_1
    const-class v0, Lcom/google/android/material/appbar/AppBarLayout;

    const-string v1, "mLastInsets"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_1

    .line 70
    :catch_1
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 73
    :try_start_2
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;->mLastInsetField:Ljava/lang/reflect/Field;

    new-instance v2, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3, p1}, Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout$1;-><init>(Lcom/qmuiteam/qmui/widget/QMUIAppBarLayout;Landroidx/core/view/WindowInsetsCompat;Landroid/graphics/Rect;)V

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_1
    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public applySystemWindowInsets21(Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    return-object p1
.end method
