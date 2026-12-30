.class public Lcom/ailiwean/core/view/style1/ScanLightView;
.super Landroid/widget/FrameLayout;
.source "ScanLightView.java"

# interfaces
.implements Lcom/ailiwean/core/view/ScanLightViewCallBack;


# instance fields
.field close:Ljava/lang/Runnable;

.field private isOpen:Z

.field private iv:Landroid/widget/ImageView;

.field open:Ljava/lang/Runnable;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 31
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 36
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 41
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->initView()V

    return-void
.end method

.method private close()V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->close:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 69
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->isOpen:Z

    .line 71
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->tv:Landroid/widget/TextView;

    const-string v1, "\u8f7b\u89e6\u7167\u4eae"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->iv:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/google/android/cameraview/R$drawable;->light_close:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 45
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/google/android/cameraview/R$layout;->light_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 46
    sget v1, Lcom/google/android/cameraview/R$id;->light_img:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->iv:Landroid/widget/ImageView;

    .line 47
    sget v1, Lcom/google/android/cameraview/R$id;->light_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->tv:Landroid/widget/TextView;

    .line 48
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->addView(Landroid/view/View;)V

    .line 49
    new-instance v0, Lcom/ailiwean/core/view/style1/ScanLightView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/ailiwean/core/view/style1/ScanLightView$$ExternalSyntheticLambda0;-><init>(Lcom/ailiwean/core/view/style1/ScanLightView;)V

    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v0, 0x8

    .line 50
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->setVisibility(I)V

    return-void
.end method

.method private open()V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->open:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 61
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->isOpen:Z

    .line 63
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->tv:Landroid/widget/TextView;

    const-string v1, "\u8f7b\u89e6\u5173\u95ed"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->iv:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/google/android/cameraview/R$drawable;->light_open:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public cameraStartLaterInit()V
    .locals 1

    .line 95
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->close()V

    const/16 v0, 0x8

    .line 96
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$initView$0$com-ailiwean-core-view-style1-ScanLightView(Landroid/view/View;)V
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->toggle()V

    return-void
.end method

.method public lightBrighter()V
    .locals 1

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->setVisibility(I)V

    return-void
.end method

.method public lightDark()V
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->isOpen:Z

    if-nez v0, :cond_0

    const/16 v0, 0x8

    .line 84
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanLightView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public regLightOperator(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->open:Ljava/lang/Runnable;

    .line 90
    iput-object p2, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->close:Ljava/lang/Runnable;

    return-void
.end method

.method public toggle()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanLightView;->tv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "\u8f7b\u89e6\u7167\u4eae"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->open()V

    goto :goto_0

    .line 56
    :cond_0
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanLightView;->close()V

    :goto_0
    return-void
.end method
