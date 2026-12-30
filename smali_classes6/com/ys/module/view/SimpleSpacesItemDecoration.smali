.class public Lcom/ys/module/view/SimpleSpacesItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "SimpleSpacesItemDecoration.java"


# instance fields
.field private mBottom:Z

.field private mLRSpace:I

.field private mLeft:Z

.field private mRight:Z

.field private mTBSpace:I

.field private mTop:Z


# direct methods
.method public constructor <init>(IIZZZZ)V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 30
    iput p1, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTBSpace:I

    .line 31
    iput p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLRSpace:I

    .line 32
    iput-boolean p3, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTop:Z

    .line 33
    iput-boolean p4, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mBottom:Z

    .line 34
    iput-boolean p5, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLeft:Z

    .line 35
    iput-boolean p6, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mRight:Z

    return-void
.end method

.method public constructor <init>(IZZZZ)V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 22
    iput p1, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTBSpace:I

    .line 23
    iput-boolean p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTop:Z

    .line 24
    iput-boolean p3, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mBottom:Z

    .line 25
    iput-boolean p4, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLeft:Z

    .line 26
    iput-boolean p5, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mRight:Z

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 0

    .line 43
    iget-boolean p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTop:Z

    if-eqz p2, :cond_0

    .line 44
    iget p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTBSpace:I

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 46
    :cond_0
    iget-boolean p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mBottom:Z

    if-eqz p2, :cond_1

    .line 47
    iget p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mTBSpace:I

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    .line 49
    :cond_1
    iget-boolean p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLeft:Z

    if-eqz p2, :cond_2

    .line 50
    iget p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLRSpace:I

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 52
    :cond_2
    iget-boolean p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mRight:Z

    if-eqz p2, :cond_3

    .line 53
    iget p2, p0, Lcom/ys/module/view/SimpleSpacesItemDecoration;->mLRSpace:I

    iput p2, p1, Landroid/graphics/Rect;->right:I

    :cond_3
    return-void
.end method
