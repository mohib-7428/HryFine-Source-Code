.class public final Lcom/five_corp/ad/internal/layouter/a;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/five_corp/ad/internal/layouter/d;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/layouter/d;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/five_corp/ad/internal/layouter/a;->a:Lcom/five_corp/ad/internal/layouter/d;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/internal/layouter/a;->a:Lcom/five_corp/ad/internal/layouter/d;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v2, p1}, Lcom/five_corp/ad/internal/layouter/d;->a(FF)Lcom/five_corp/ad/internal/ad/custom_layout/a;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0

    :catch_0
    move-exception p1

    iget-object v1, p0, Lcom/five_corp/ad/internal/layouter/a;->a:Lcom/five_corp/ad/internal/layouter/d;

    iget-object v1, v1, Lcom/five_corp/ad/internal/layouter/d;->c:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    invoke-static {p1}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/Throwable;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    return v0
.end method
