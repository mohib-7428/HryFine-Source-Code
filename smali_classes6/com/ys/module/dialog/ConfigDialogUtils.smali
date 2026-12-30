.class public Lcom/ys/module/dialog/ConfigDialogUtils;
.super Ljava/lang/Object;
.source "ConfigDialogUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;,
        Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;
    }
.end annotation


# instance fields
.field private btn_left:Landroid/widget/Button;

.field private btn_right:Landroid/widget/Button;

.field private dialog:Landroid/app/Dialog;

.field private display:Landroid/view/Display;

.field private img_line:Landroid/view/View;

.field lLayout_content:Landroid/widget/LinearLayout;

.field public leftBack:Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;

.field private mContext:Landroid/content/Context;

.field public rightBack:Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;

.field private txt_content:Landroid/widget/TextView;

.field private txt_title:Landroid/widget/TextView;

.field private what:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->what:I

    .line 39
    iput-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->mContext:Landroid/content/Context;

    .line 40
    const-string v0, "window"

    .line 41
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 42
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->display:Landroid/view/Display;

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/dialog/ConfigDialogUtils;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->what:I

    return p0
.end method

.method static synthetic access$100(Lcom/ys/module/dialog/ConfigDialogUtils;)Landroid/app/Dialog;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method private initClick()V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    new-instance v1, Lcom/ys/module/dialog/ConfigDialogUtils$1;

    invoke-direct {v1, p0}, Lcom/ys/module/dialog/ConfigDialogUtils$1;-><init>(Lcom/ys/module/dialog/ConfigDialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    new-instance v1, Lcom/ys/module/dialog/ConfigDialogUtils$2;

    invoke-direct {v1, p0}, Lcom/ys/module/dialog/ConfigDialogUtils$2;-><init>(Lcom/ys/module/dialog/ConfigDialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public builder()Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 7

    .line 47
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/ys/module/R$layout;->dialog_config:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 53
    sget v1, Lcom/ys/module/R$id;->lLayout_bg:I

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->lLayout_content:Landroid/widget/LinearLayout;

    .line 55
    sget v1, Lcom/ys/module/R$id;->txt_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    .line 56
    sget v1, Lcom/ys/module/R$id;->txt_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_content:Landroid/widget/TextView;

    .line 57
    sget v1, Lcom/ys/module/R$id;->btn_left:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    .line 58
    sget v1, Lcom/ys/module/R$id;->btn_right:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    .line 59
    sget v1, Lcom/ys/module/R$id;->img_line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->img_line:Landroid/view/View;

    .line 60
    invoke-direct {p0}, Lcom/ys/module/dialog/ConfigDialogUtils;->initClick()V

    .line 62
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->mContext:Landroid/content/Context;

    sget v3, Lcom/ys/module/R$style;->AlertDialogStyle:I

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->dialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    .line 63
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 64
    iget-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->lLayout_content:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->display:Landroid/view/Display;

    invoke-virtual {v3}, Landroid/view/Display;->getWidth()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v3, v5

    double-to-int v3, v3

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    iget-object v1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-object p0
.end method

.method public getLeftBack()Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->leftBack:Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;

    return-object v0
.end method

.method public getRightBack()Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->rightBack:Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;

    return-object v0
.end method

.method public setContent(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_content:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-object p0
.end method

.method public setContent(Ljava/lang/String;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_content:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setContentBgColr(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_content:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setContentColr(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_content:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setLeft(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(I)V

    return-object p0
.end method

.method public setLeft(Ljava/lang/String;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setLeftBack(Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->leftBack:Lcom/ys/module/dialog/ConfigDialogUtils$LeftCallBack;

    return-object p0
.end method

.method public setLeftColor(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-object p0
.end method

.method public setLeftVis(Z)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 170
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_left:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 173
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public setRight(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(I)V

    return-object p0
.end method

.method public setRight(Ljava/lang/String;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setRightBack(Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->rightBack:Lcom/ys/module/dialog/ConfigDialogUtils$RightCallBack;

    return-object p0
.end method

.method public setRightColor(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-object p0
.end method

.method public setRightVis(Z)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 205
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 206
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 208
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->btn_right:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 209
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public setTitle(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTitleBgColor(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setTitleColor(I)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleVis(Z)Lcom/ys/module/dialog/ConfigDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 75
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->txt_title:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public show()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/ys/module/dialog/ConfigDialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
