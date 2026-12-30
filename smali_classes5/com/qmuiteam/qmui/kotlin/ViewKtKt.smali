.class public final Lcom/qmuiteam/qmui/kotlin/ViewKtKt;
.super Ljava/lang/Object;
.source "ViewKt.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a$\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u001a$\u0010\u0008\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u001a\n\u0010\t\u001a\u00020\u0007*\u00020\u0006\u001a(\u0010\n\u001a\u00020\u0007*\u00020\u00062\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u001a(\u0010\u000b\u001a\u00020\u0007*\u00020\u00062\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u001a-\u0010\u000c\u001a\u00020\u0007*\u00020\u00062\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0017\u0010\u0004\u001a\u0013\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0008\u0010\u00a8\u0006\u0011"
    }
    d2 = {
        "debounceClick",
        "Landroid/view/View$OnClickListener;",
        "wait",
        "",
        "block",
        "Lkotlin/Function1;",
        "Landroid/view/View;",
        "",
        "throttleClick",
        "clearSkin",
        "onClick",
        "onDebounceClick",
        "skin",
        "increment",
        "",
        "Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;",
        "Lkotlin/ExtensionFunctionType;",
        "qmui_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# direct methods
.method public static final clearSkin(Landroid/view/View;)V
    .locals 1

    const-string v0, "$this$clearSkin"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method public static final debounceClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/view/View$OnClickListener;"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    new-instance v0, Lcom/qmuiteam/qmui/kotlin/ViewKtKt$debounceClick$1;

    invoke-direct {v0, p2, p0, p1}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt$debounceClick$1;-><init>(Lkotlin/jvm/functions/Function1;J)V

    check-cast v0, Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public static synthetic debounceClick$default(JLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/view/View$OnClickListener;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p0, 0xc8

    .line 21
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->debounceClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;

    move-result-object p0

    return-object p0
.end method

.method public static final onClick(Landroid/view/View;JLkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$this$onClick"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-static {p1, p2, p3}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->throttleClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic onClick$default(Landroid/view/View;JLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    const-wide/16 p1, 0xc8

    .line 43
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->onClick(Landroid/view/View;JLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final onDebounceClick(Landroid/view/View;JLkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$this$onDebounceClick"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p1, p2, p3}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->debounceClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic onDebounceClick$default(Landroid/view/View;JLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    const-wide/16 p1, 0xc8

    .line 47
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->onDebounceClick(Landroid/view/View;JLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final skin(Landroid/view/View;ZLkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$this$skin"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-static {}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->acquire()Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 54
    sget p1, Lcom/qmuiteam/qmui/R$id;->qmui_skin_value:I

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    .line 55
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 56
    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->convertFrom(Ljava/lang/String;)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 59
    :cond_0
    const-string p1, "builder"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    invoke-static {p0, v0}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    .line 61
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->release()V

    return-void
.end method

.method public static synthetic skin$default(Landroid/view/View;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    .line 51
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->skin(Landroid/view/View;ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final throttleClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/view/View;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/view/View$OnClickListener;"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    new-instance v0, Lcom/qmuiteam/qmui/kotlin/ViewKtKt$throttleClick$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt$throttleClick$1;-><init>(JLkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public static synthetic throttleClick$default(JLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/view/View$OnClickListener;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p0, 0xc8

    .line 9
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/qmuiteam/qmui/kotlin/ViewKtKt;->throttleClick(JLkotlin/jvm/functions/Function1;)Landroid/view/View$OnClickListener;

    move-result-object p0

    return-object p0
.end method
