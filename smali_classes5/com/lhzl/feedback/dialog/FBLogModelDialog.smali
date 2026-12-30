.class public Lcom/lhzl/feedback/dialog/FBLogModelDialog;
.super Lcom/lhzl/feedback/dialog/FBBaseDialog;
.source "FBLogModelDialog.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/lhzl/feedback/dialog/FBBaseDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 21
    invoke-super {p0, p1}, Lcom/lhzl/feedback/dialog/FBBaseDialog;->onCreate(Landroid/os/Bundle;)V

    .line 22
    sget p1, Lcom/lhzl/feedback/R$layout;->dialog_fb_log_model:I

    invoke-virtual {p0, p1}, Lcom/lhzl/feedback/dialog/FBLogModelDialog;->setContentView(I)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/lhzl/feedback/dialog/FBBaseDialog;->onStart()V

    .line 29
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBLogModelDialog;->setWindowSize()V

    return-void
.end method

.method protected setWindowSize()V
    .locals 6

    .line 34
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBLogModelDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    .line 35
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 36
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 37
    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 38
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 40
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBLogModelDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 41
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    const-wide v4, 0x3feae147ae147ae1L    # 0.84

    mul-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 42
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3fe0cccccccccccdL    # 0.525

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 43
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const v1, 0x3f19999a    # 0.6f

    .line 44
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 45
    invoke-virtual {p0}, Lcom/lhzl/feedback/dialog/FBLogModelDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
