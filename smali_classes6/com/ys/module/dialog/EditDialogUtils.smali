.class public Lcom/ys/module/dialog/EditDialogUtils;
.super Ljava/lang/Object;
.source "EditDialogUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;,
        Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;
    }
.end annotation


# instance fields
.field private btn_left:Landroid/widget/Button;

.field private btn_right:Landroid/widget/Button;

.field private dialog:Landroid/app/Dialog;

.field private display:Landroid/view/Display;

.field private img_line:Landroid/view/View;

.field lLayout_content:Landroid/widget/LinearLayout;

.field public leftBack:Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;

.field private mContext:Landroid/content/Context;

.field public rightBack:Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;

.field private tv_error_hint:Landroid/widget/TextView;

.field private txt_content:Landroid/widget/EditText;

.field private txt_title:Landroid/widget/TextView;

.field private typeFilter:Landroid/text/InputFilter;

.field private what:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->what:I

    .line 84
    new-instance v0, Lcom/ys/module/dialog/EditDialogUtils$1;

    invoke-direct {v0, p0}, Lcom/ys/module/dialog/EditDialogUtils$1;-><init>(Lcom/ys/module/dialog/EditDialogUtils;)V

    iput-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->typeFilter:Landroid/text/InputFilter;

    .line 52
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->mContext:Landroid/content/Context;

    .line 53
    const-string v0, "window"

    .line 54
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 55
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->display:Landroid/view/Display;

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/widget/TextView;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/ys/module/dialog/EditDialogUtils;->tv_error_hint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ys/module/dialog/EditDialogUtils;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/ys/module/dialog/EditDialogUtils;->what:I

    return p0
.end method

.method static synthetic access$200(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/content/Context;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/ys/module/dialog/EditDialogUtils;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/widget/EditText;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$400(Lcom/ys/module/dialog/EditDialogUtils;)Landroid/app/Dialog;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/ys/module/dialog/EditDialogUtils;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method private initClick()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    new-instance v1, Lcom/ys/module/dialog/EditDialogUtils$2;

    invoke-direct {v1, p0}, Lcom/ys/module/dialog/EditDialogUtils$2;-><init>(Lcom/ys/module/dialog/EditDialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 300
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    new-instance v1, Lcom/ys/module/dialog/EditDialogUtils$3;

    invoke-direct {v1, p0}, Lcom/ys/module/dialog/EditDialogUtils$3;-><init>(Lcom/ys/module/dialog/EditDialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    new-instance v1, Lcom/ys/module/dialog/EditDialogUtils$4;

    invoke-direct {v1, p0}, Lcom/ys/module/dialog/EditDialogUtils$4;-><init>(Lcom/ys/module/dialog/EditDialogUtils;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public builder()Lcom/ys/module/dialog/EditDialogUtils;
    .locals 7

    .line 60
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/ys/module/R$layout;->dialog_edit_info:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 66
    sget v1, Lcom/ys/module/R$id;->lLayout_bg:I

    .line 67
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->lLayout_content:Landroid/widget/LinearLayout;

    .line 68
    sget v1, Lcom/ys/module/R$id;->txt_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    .line 69
    sget v1, Lcom/ys/module/R$id;->et_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    .line 70
    sget v1, Lcom/ys/module/R$id;->btn_left:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    .line 71
    sget v1, Lcom/ys/module/R$id;->btn_right:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    .line 72
    sget v1, Lcom/ys/module/R$id;->tv_error_hint:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->tv_error_hint:Landroid/widget/TextView;

    .line 73
    sget v1, Lcom/ys/module/R$id;->img_line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->img_line:Landroid/view/View;

    .line 74
    invoke-direct {p0}, Lcom/ys/module/dialog/EditDialogUtils;->initClick()V

    .line 76
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/ys/module/dialog/EditDialogUtils;->mContext:Landroid/content/Context;

    sget v3, Lcom/ys/module/R$style;->AlertDialogStyle:I

    invoke-direct {v1, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->dialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    .line 77
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 78
    iget-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->lLayout_content:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Lcom/ys/module/dialog/EditDialogUtils;->display:Landroid/view/Display;

    invoke-virtual {v3}, Landroid/view/Display;->getWidth()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v3, v5

    double-to-int v3, v3

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    iget-object v1, p0, Lcom/ys/module/dialog/EditDialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-object p0
.end method

.method public getLeftBack()Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->leftBack:Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;

    return-object v0
.end method

.method public getRightBack()Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->rightBack:Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;

    return-object v0
.end method

.method public setContent(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(I)V

    return-object p0
.end method

.method public setContent(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setContentBgColr(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setContentColr(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    return-object p0
.end method

.method public setDigits(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-static {p1}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    return-object p0
.end method

.method public setHintContent(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(I)V

    return-object p0
.end method

.method public setHintContent(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setLeft(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(I)V

    return-object p0
.end method

.method public setLeft(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setLeftBack(Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 0

    .line 336
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->leftBack:Lcom/ys/module/dialog/EditDialogUtils$LeftCallBack;

    return-object p0
.end method

.method public setLeftColor(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-object p0
.end method

.method public setLeftVis(Z)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 233
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 234
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 236
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_left:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 237
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public setMaxLength(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 4

    .line 190
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/text/InputFilter;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/ys/module/dialog/EditDialogUtils;->typeFilter:Landroid/text/InputFilter;

    aput-object v3, v1, v2

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p1, 0x1

    aput-object v2, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    return-object p0
.end method

.method public setRight(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(I)V

    return-object p0
.end method

.method public setRight(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setRightBack(Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->rightBack:Lcom/ys/module/dialog/EditDialogUtils$RightCallBack;

    return-object p0
.end method

.method public setRightColor(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    return-object p0
.end method

.method public setRightVis(Z)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 269
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 270
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 272
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->btn_right:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 273
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->img_line:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public setTitle(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setTitleBgColor(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-object p0
.end method

.method public setTitleColor(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setTitleVis(Z)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    if-eqz p1, :cond_0

    .line 104
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 106
    :cond_0
    iget-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_title:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public setType(I)Lcom/ys/module/dialog/EditDialogUtils;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->txt_content:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    return-object p0
.end method

.method public show()V
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 280
    iget-object v0, p0, Lcom/ys/module/dialog/EditDialogUtils;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
