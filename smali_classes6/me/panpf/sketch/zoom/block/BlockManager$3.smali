.class Lme/panpf/sketch/zoom/block/BlockManager$3;
.super Ljava/lang/Object;
.source "BlockManager.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/panpf/sketch/zoom/block/BlockManager;->findEmptyRect(Landroid/graphics/Rect;Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lme/panpf/sketch/zoom/block/Block;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/zoom/block/BlockManager;


# direct methods
.method constructor <init>(Lme/panpf/sketch/zoom/block/BlockManager;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lme/panpf/sketch/zoom/block/BlockManager$3;->this$0:Lme/panpf/sketch/zoom/block/BlockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 427
    check-cast p1, Lme/panpf/sketch/zoom/block/Block;

    check-cast p2, Lme/panpf/sketch/zoom/block/Block;

    invoke-virtual {p0, p1, p2}, Lme/panpf/sketch/zoom/block/BlockManager$3;->compare(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/Block;)I

    move-result p1

    return p1
.end method

.method public compare(Lme/panpf/sketch/zoom/block/Block;Lme/panpf/sketch/zoom/block/Block;)I
    .locals 2

    .line 431
    iget-object v0, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-gt v0, v1, :cond_0

    iget-object v0, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v1, :cond_1

    :cond_0
    iget-object v0, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-lt v0, v1, :cond_2

    iget-object v0, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-gt v0, v1, :cond_2

    .line 433
    :cond_1
    iget-object p1, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget-object p2, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    :goto_0
    sub-int/2addr p1, p2

    return p1

    .line 435
    :cond_2
    iget-object p1, p1, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object p2, p2, Lme/panpf/sketch/zoom/block/Block;->drawRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    goto :goto_0
.end method
