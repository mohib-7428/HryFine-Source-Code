.class public Lcom/lhzl/skin/SkinView;
.super Ljava/lang/Object;
.source "SkinView.java"


# instance fields
.field public attrs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lhzl/skin/SkinAttr;",
            ">;"
        }
    .end annotation
.end field

.field public view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/lhzl/skin/SkinAttr;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/lhzl/skin/SkinView;->view:Landroid/view/View;

    .line 17
    iput-object p2, p0, Lcom/lhzl/skin/SkinView;->attrs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 3

    .line 21
    iget-object v0, p0, Lcom/lhzl/skin/SkinView;->view:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    iget-object v0, p0, Lcom/lhzl/skin/SkinView;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lhzl/skin/SkinAttr;

    .line 25
    iget-object v2, p0, Lcom/lhzl/skin/SkinView;->view:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/lhzl/skin/SkinAttr;->apply(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    return-void
.end method
