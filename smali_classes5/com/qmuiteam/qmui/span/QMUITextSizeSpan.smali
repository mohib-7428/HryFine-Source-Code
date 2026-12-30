.class public Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;
.super Landroid/text/style/ReplacementSpan;
.source "QMUITextSizeSpan.java"


# instance fields
.field private mPaint:Landroid/graphics/Paint;

.field private mTextSize:I

.field private mTypeface:Landroid/graphics/Typeface;

.field private mVerticalOffset:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;-><init>(IILandroid/graphics/Typeface;)V

    return-void
.end method

.method public constructor <init>(IILandroid/graphics/Typeface;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    .line 45
    iput p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    .line 46
    iput p2, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mVerticalOffset:I

    .line 47
    iput-object p3, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTypeface:Landroid/graphics/Typeface;

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    .line 49
    iget p2, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 50
    iget-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 9

    move-object v0, p0

    .line 68
    iget-object v1, v0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {p9 .. p9}, Landroid/graphics/Paint;->getColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 69
    iget-object v1, v0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {p9 .. p9}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    iget-object v1, v0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {p9 .. p9}, Landroid/graphics/Paint;->isAntiAlias()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 71
    iget v1, v0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mVerticalOffset:I

    add-int v1, p7, v1

    int-to-float v7, v1

    .line 72
    iget-object v8, v0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .locals 1

    .line 55
    iget v0, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_0

    if-eqz p5, :cond_0

    .line 56
    iget-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p1

    .line 57
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 58
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 59
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 60
    iget p1, p1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iput p1, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 62
    :cond_0
    iget-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method
