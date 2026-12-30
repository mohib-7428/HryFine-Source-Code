.class final enum Lcom/lhzl/skin/SkinAttrType$3;
.super Lcom/lhzl/skin/SkinAttrType;
.source "SkinAttrType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/skin/SkinAttrType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/lhzl/skin/SkinAttrType;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/lhzl/skin/SkinAttrType$1;)V

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 42
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 43
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$3;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getMipmapByName(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 47
    :cond_0
    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method
