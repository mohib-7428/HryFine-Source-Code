.class Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;
.super Ljava/lang/Object;
.source "QMUINormalPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ShowInfo"
.end annotation


# instance fields
.field anchor:Landroid/view/View;

.field anchorCenter:I

.field private anchorLocation:[I

.field private anchorRootLocation:[I

.field contentHeightMeasureSpec:I

.field contentWidthMeasureSpec:I

.field decorationBottom:I

.field decorationLeft:I

.field decorationRight:I

.field decorationTop:I

.field direction:I

.field height:I

.field final synthetic this$0:Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;

.field visibleWindowFrame:Landroid/graphics/Rect;

.field width:I

.field x:I

.field y:I


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;Landroid/view/View;)V
    .locals 3

    .line 271
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->this$0:Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 254
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorRootLocation:[I

    .line 255
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorLocation:[I

    .line 256
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->visibleWindowFrame:Landroid/graphics/Rect;

    .line 263
    invoke-static {p1}, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;->access$000(Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup;)I

    move-result p1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->direction:I

    const/4 p1, 0x0

    .line 266
    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationLeft:I

    .line 267
    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationRight:I

    .line 268
    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationTop:I

    .line 269
    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationBottom:I

    .line 272
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchor:Landroid/view/View;

    .line 274
    invoke-virtual {p2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorRootLocation:[I

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 275
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorLocation:[I

    invoke-virtual {p2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 276
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorLocation:[I

    aget p1, v1, p1

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/2addr v1, v0

    add-int/2addr p1, v1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorCenter:I

    .line 277
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->visibleWindowFrame:Landroid/graphics/Rect;

    invoke-virtual {p2, p1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    return-void
.end method

.method static synthetic access$200(Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;)[I
    .locals 0

    .line 253
    iget-object p0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorLocation:[I

    return-object p0
.end method


# virtual methods
.method anchorProportion()F
    .locals 2

    .line 282
    iget v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorCenter:I

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->x:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method getVisibleHeight()I
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->visibleWindowFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method getVisibleWidth()I
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->visibleWindowFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method getWindowX()I
    .locals 3

    .line 302
    iget v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->x:I

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorRootLocation:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method getWindowY()I
    .locals 3

    .line 306
    iget v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->y:I

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->anchorRootLocation:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method windowHeight()I
    .locals 2

    .line 290
    iget v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationTop:I

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->height:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationBottom:I

    add-int/2addr v0, v1

    return v0
.end method

.method windowWidth()I
    .locals 2

    .line 286
    iget v0, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationLeft:I

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->width:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/qmuiteam/qmui/widget/popup/QMUINormalPopup$ShowInfo;->decorationRight:I

    add-int/2addr v0, v1

    return v0
.end method
