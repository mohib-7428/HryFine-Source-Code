.class final enum Lcom/lhzl/skin/SkinAttrType$1;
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

    .line 14
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/lhzl/skin/SkinAttrType;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/lhzl/skin/SkinAttrType$1;)V

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 17
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$1;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getDrawableByName(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 19
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$1;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getMipmapByName(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$1;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getColor(Ljava/lang/String;)I

    move-result p2

    .line 26
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_0
    return-void
.end method
