.class final enum Lcom/lhzl/skin/SkinAttrType$5;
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

    .line 61
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/lhzl/skin/SkinAttrType;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/lhzl/skin/SkinAttrType$1;)V

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$5;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getDrawableByName(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumWidth()I

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v2

    invoke-virtual {v0, v1, v1, p2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 67
    check-cast p1, Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0, p2, p2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$5;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getMipmapByName(Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_1

    .line 71
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    :cond_1
    :goto_0
    return-void
.end method
