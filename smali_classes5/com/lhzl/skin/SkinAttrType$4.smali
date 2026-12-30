.class final enum Lcom/lhzl/skin/SkinAttrType$4;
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

    .line 50
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/lhzl/skin/SkinAttrType;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/lhzl/skin/SkinAttrType$1;)V

    return-void
.end method


# virtual methods
.method public apply(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 53
    instance-of v0, p1, Landroid/widget/ListView;

    if-eqz v0, :cond_1

    .line 54
    invoke-virtual {p0}, Lcom/lhzl/skin/SkinAttrType$4;->getResourceManager()Lcom/lhzl/skin/ResourceManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/lhzl/skin/ResourceManager;->getDrawableByName(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 58
    :cond_0
    check-cast p1, Landroid/widget/ListView;

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method
