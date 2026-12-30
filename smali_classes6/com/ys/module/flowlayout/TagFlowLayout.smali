.class public Lcom/ys/module/flowlayout/TagFlowLayout;
.super Lcom/ys/module/flowlayout/FlowLayout;
.source "TagFlowLayout.java"

# interfaces
.implements Lcom/ys/module/flowlayout/TagAdapter$OnDataChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;,
        Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;
    }
.end annotation


# static fields
.field private static final KEY_CHOOSE_POS:Ljava/lang/String; = "key_choose_pos"

.field private static final KEY_DEFAULT:Ljava/lang/String; = "key_default"

.field private static final TAG:Ljava/lang/String; = "TagFlowLayout"


# instance fields
.field private mAutoSelectEffect:Z

.field private mMotionEvent:Landroid/view/MotionEvent;

.field private mOnSelectListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;

.field private mOnTagClickListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;

.field private mSelectedMax:I

.field private mSelectedView:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mTagAdapter:Lcom/ys/module/flowlayout/TagAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/ys/module/flowlayout/TagFlowLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/ys/module/flowlayout/TagFlowLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/ys/module/flowlayout/FlowLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 25
    iput-boolean p3, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mAutoSelectEffect:Z

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    .line 30
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    .line 35
    sget-object v1, Lcom/ys/module/R$styleable;->flowlayout:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 36
    sget p2, Lcom/ys/module/R$styleable;->flowlayout_auto_select_effect:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mAutoSelectEffect:Z

    .line 37
    sget p2, Lcom/ys/module/R$styleable;->flowlayout_max_select:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    .line 38
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 40
    iget-boolean p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mAutoSelectEffect:Z

    if-eqz p1, :cond_0

    .line 41
    invoke-virtual {p0, p3}, Lcom/ys/module/flowlayout/TagFlowLayout;->setClickable(Z)V

    :cond_0
    return-void
.end method

.method private changeAdapter()V
    .locals 7

    .line 102
    invoke-virtual {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->removeAllViews()V

    .line 103
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mTagAdapter:Lcom/ys/module/flowlayout/TagAdapter;

    .line 105
    invoke-virtual {v0}, Lcom/ys/module/flowlayout/TagAdapter;->getPreCheckedList()Ljava/util/HashSet;

    move-result-object v1

    const/4 v2, 0x0

    .line 106
    :goto_0
    invoke-virtual {v0}, Lcom/ys/module/flowlayout/TagAdapter;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 107
    invoke-virtual {v0, v2}, Lcom/ys/module/flowlayout/TagAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, p0, v2, v3}, Lcom/ys/module/flowlayout/TagAdapter;->getView(Lcom/ys/module/flowlayout/FlowLayout;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 109
    new-instance v4, Lcom/ys/module/flowlayout/TagView;

    invoke-virtual {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/ys/module/flowlayout/TagView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 118
    invoke-virtual {v3, v5}, Landroid/view/View;->setDuplicateParentStateEnabled(Z)V

    .line 119
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/ys/module/flowlayout/TagView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v4, v3}, Lcom/ys/module/flowlayout/TagView;->addView(Landroid/view/View;)V

    .line 121
    invoke-virtual {p0, v4}, Lcom/ys/module/flowlayout/TagFlowLayout;->addView(Landroid/view/View;)V

    .line 124
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 125
    invoke-virtual {v4, v5}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private doSelect(Lcom/ys/module/flowlayout/TagView;I)V
    .locals 4

    .line 174
    iget-boolean v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mAutoSelectEffect:Z

    if-eqz v0, :cond_3

    .line 175
    invoke-virtual {p1}, Lcom/ys/module/flowlayout/TagView;->isChecked()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 176
    iget v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 177
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 178
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 179
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/ys/module/flowlayout/TagView;

    .line 180
    invoke-virtual {v3, v1}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    .line 181
    invoke-virtual {p1, v2}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    .line 182
    iget-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 183
    iget-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 185
    :cond_0
    iget v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    if-lt v0, v1, :cond_1

    return-void

    .line 187
    :cond_1
    invoke-virtual {p1, v2}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    .line 188
    iget-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 191
    :cond_2
    invoke-virtual {p1, v1}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    .line 192
    iget-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 194
    :goto_0
    iget-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mOnSelectListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;

    if-eqz p1, :cond_3

    .line 195
    new-instance p2, Ljava/util/HashSet;

    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-direct {p2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p1, p2}, Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;->onSelected(Ljava/util/Set;)V

    :cond_3
    return-void
.end method

.method private findChild(II)Lcom/ys/module/flowlayout/TagView;
    .locals 5

    .line 252
    invoke-virtual {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 254
    invoke-virtual {p0, v1}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/ys/module/flowlayout/TagView;

    .line 255
    invoke-virtual {v2}, Lcom/ys/module/flowlayout/TagView;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 256
    :cond_0
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 257
    invoke-virtual {v2, v3}, Lcom/ys/module/flowlayout/TagView;->getHitRect(Landroid/graphics/Rect;)V

    .line 258
    invoke-virtual {v3, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private findPosByView(Landroid/view/View;)I
    .locals 3

    .line 243
    invoke-virtual {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 245
    invoke-virtual {p0, v1}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-ne v2, p1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public getSelectedList()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public onChanged()V
    .locals 0

    .line 267
    invoke-direct {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->changeAdapter()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 56
    invoke-virtual {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 59
    invoke-virtual {p0, v1}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/ys/module/flowlayout/TagView;

    .line 60
    invoke-virtual {v2}, Lcom/ys/module/flowlayout/TagView;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 61
    :cond_0
    invoke-virtual {v2}, Lcom/ys/module/flowlayout/TagView;->getTagView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-ne v3, v4, :cond_1

    .line 62
    invoke-virtual {v2, v4}, Lcom/ys/module/flowlayout/TagView;->setVisibility(I)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 65
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/ys/module/flowlayout/FlowLayout;->onMeasure(II)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 6

    .line 222
    instance-of v0, p1, Landroid/os/Bundle;

    if-eqz v0, :cond_1

    .line 223
    check-cast p1, Landroid/os/Bundle;

    .line 224
    const-string v0, "key_choose_pos"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 225
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 226
    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 227
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 228
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 229
    iget-object v4, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 231
    invoke-virtual {p0, v3}, Lcom/ys/module/flowlayout/TagFlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/ys/module/flowlayout/TagView;

    const/4 v4, 0x1

    .line 232
    invoke-virtual {v3, v4}, Lcom/ys/module/flowlayout/TagView;->setChecked(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 236
    :cond_0
    const-string v0, "key_default"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/ys/module/flowlayout/FlowLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 239
    :cond_1
    invoke-super {p0, p1}, Lcom/ys/module/flowlayout/FlowLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 5

    .line 206
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 207
    const-string v1, "key_default"

    invoke-super {p0}, Lcom/ys/module/flowlayout/FlowLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 210
    iget-object v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const-string v2, ""

    if-lez v1, :cond_1

    .line 211
    iget-object v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 212
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 216
    :cond_1
    const-string v1, "key_choose_pos"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 135
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 136
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mMotionEvent:Landroid/view/MotionEvent;

    .line 138
    :cond_0
    invoke-super {p0, p1}, Lcom/ys/module/flowlayout/FlowLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public performClick()Z
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v0, :cond_0

    invoke-super {p0}, Lcom/ys/module/flowlayout/FlowLayout;->performClick()Z

    move-result v0

    return v0

    .line 145
    :cond_0
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 146
    iget-object v1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mMotionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    const/4 v2, 0x0

    .line 147
    iput-object v2, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mMotionEvent:Landroid/view/MotionEvent;

    .line 149
    invoke-direct {p0, v0, v1}, Lcom/ys/module/flowlayout/TagFlowLayout;->findChild(II)Lcom/ys/module/flowlayout/TagView;

    move-result-object v0

    .line 150
    invoke-direct {p0, v0}, Lcom/ys/module/flowlayout/TagFlowLayout;->findPosByView(Landroid/view/View;)I

    move-result v1

    if-eqz v0, :cond_1

    .line 152
    invoke-direct {p0, v0, v1}, Lcom/ys/module/flowlayout/TagFlowLayout;->doSelect(Lcom/ys/module/flowlayout/TagView;I)V

    .line 153
    iget-object v2, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mOnTagClickListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;

    if-eqz v2, :cond_1

    .line 154
    invoke-virtual {v0}, Lcom/ys/module/flowlayout/TagView;->getTagView()Landroid/view/View;

    move-result-object v0

    invoke-interface {v2, v0, v1, p0}, Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;->onTagClick(Landroid/view/View;ILcom/ys/module/flowlayout/FlowLayout;)Z

    move-result v0

    return v0

    .line 157
    :cond_1
    invoke-super {p0}, Lcom/ys/module/flowlayout/FlowLayout;->performClick()Z

    move-result v0

    return v0
.end method

.method public setAdapter(Lcom/ys/module/flowlayout/TagAdapter;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mTagAdapter:Lcom/ys/module/flowlayout/TagAdapter;

    .line 96
    invoke-virtual {p1, p0}, Lcom/ys/module/flowlayout/TagAdapter;->setOnDataChangedListener(Lcom/ys/module/flowlayout/TagAdapter$OnDataChangedListener;)V

    .line 97
    invoke-direct {p0}, Lcom/ys/module/flowlayout/TagFlowLayout;->changeAdapter()V

    return-void
.end method

.method public setMaxSelectCount(I)V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, p1, :cond_0

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "you has already select more than "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " views , so it will be clear ."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TagFlowLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object v0, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedView:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 166
    :cond_0
    iput p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mSelectedMax:I

    return-void
.end method

.method public setOnSelectListener(Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mOnSelectListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnSelectListener;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 76
    invoke-virtual {p0, p1}, Lcom/ys/module/flowlayout/TagFlowLayout;->setClickable(Z)V

    :cond_0
    return-void
.end method

.method public setOnTagClickListener(Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/ys/module/flowlayout/TagFlowLayout;->mOnTagClickListener:Lcom/ys/module/flowlayout/TagFlowLayout$OnTagClickListener;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 88
    invoke-virtual {p0, p1}, Lcom/ys/module/flowlayout/TagFlowLayout;->setClickable(Z)V

    :cond_0
    return-void
.end method
