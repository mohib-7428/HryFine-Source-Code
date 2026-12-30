.class public Lcom/ys/module/view/editText/EditTextWithDel;
.super Landroidx/appcompat/widget/AppCompatEditText;
.source "EditTextWithDel.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "EditTextWithDel"


# instance fields
.field private imSearch:Landroid/graphics/drawable/Drawable;

.field private imgAble:Landroid/graphics/drawable/Drawable;

.field private imgInable:Landroid/graphics/drawable/Drawable;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;)V

    .line 31
    iput-object p1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    .line 32
    invoke-direct {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    iput-object p1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 37
    iput-object p1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    .line 38
    invoke-direct {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/ys/module/view/editText/EditTextWithDel;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->setDrawable()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/ys/module/R$dimen;->DIMEN_45PX:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 49
    iget-object v1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/ys/module/R$drawable;->delete:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0, v0}, Lcom/ys/module/view/editText/DrawbleUtils;->zoomDrawable(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->imgInable:Landroid/graphics/drawable/Drawable;

    .line 50
    iget-object v1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/ys/module/R$drawable;->delete:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1, v0, v0}, Lcom/ys/module/view/editText/DrawbleUtils;->zoomDrawable(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->imgAble:Landroid/graphics/drawable/Drawable;

    .line 51
    iget-object v1, p0, Lcom/ys/module/view/editText/EditTextWithDel;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/ys/module/R$drawable;->search:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1, v0, v0}, Lcom/ys/module/view/editText/DrawbleUtils;->zoomDrawable(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/view/editText/EditTextWithDel;->imSearch:Landroid/graphics/drawable/Drawable;

    .line 52
    new-instance v0, Lcom/ys/module/view/editText/EditTextWithDel$1;

    invoke-direct {v0, p0}, Lcom/ys/module/view/editText/EditTextWithDel$1;-><init>(Lcom/ys/module/view/editText/EditTextWithDel;)V

    invoke-virtual {p0, v0}, Lcom/ys/module/view/editText/EditTextWithDel;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 66
    invoke-direct {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->setDrawable()V

    return-void
.end method

.method private setDrawable()V
    .locals 3

    .line 70
    invoke-virtual {p0}, Lcom/ys/module/view/editText/EditTextWithDel;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 71
    invoke-virtual {p0, v2, v2, v2, v2}, Lcom/ys/module/view/editText/EditTextWithDel;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/ys/module/view/editText/EditTextWithDel;->imgAble:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v2, v2, v0, v2}, Lcom/ys/module/view/editText/EditTextWithDel;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 94
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/ys/module/view/editText/EditTextWithDel;->imgAble:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "eventX = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; eventY = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "EditTextWithDel"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 84
    invoke-virtual {p0, v2}, Lcom/ys/module/view/editText/EditTextWithDel;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 85
    iget v3, v2, Landroid/graphics/Rect;->right:I

    add-int/lit8 v3, v3, -0x14

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 86
    invoke-virtual {v2, v0, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/ys/module/view/editText/EditTextWithDel;->setText(Ljava/lang/CharSequence;)V

    .line 89
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatEditText;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
