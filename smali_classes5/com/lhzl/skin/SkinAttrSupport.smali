.class public Lcom/lhzl/skin/SkinAttrSupport;
.super Ljava/lang/Object;
.source "SkinAttrSupport.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addSkinViews(Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/lhzl/skin/SkinView;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-static {p0}, Lcom/lhzl/skin/SkinAttrSupport;->getSkinView(Landroid/view/View;)Lcom/lhzl/skin/SkinView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 26
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 30
    check-cast p0, Landroid/view/ViewGroup;

    .line 32
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 33
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 34
    invoke-static {v2, p1}, Lcom/lhzl/skin/SkinAttrSupport;->addSkinViews(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static getSkinView(Landroid/view/View;)Lcom/lhzl/skin/SkinView;
    .locals 3

    .line 40
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 44
    :cond_0
    instance-of v2, v0, Ljava/lang/String;

    if-nez v2, :cond_1

    return-object v1

    .line 47
    :cond_1
    check-cast v0, Ljava/lang/String;

    .line 49
    invoke-static {v0}, Lcom/lhzl/skin/SkinAttrSupport;->parseTag(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 50
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 51
    new-instance v1, Lcom/lhzl/skin/SkinView;

    invoke-direct {v1, p0, v0}, Lcom/lhzl/skin/SkinView;-><init>(Landroid/view/View;Ljava/util/List;)V

    :cond_2
    return-object v1
.end method

.method public static getSkinViews(Landroid/app/Activity;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/lhzl/skin/SkinView;",
            ">;"
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x1020002

    .line 18
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 19
    invoke-static {p0, v0}, Lcom/lhzl/skin/SkinAttrSupport;->addSkinViews(Landroid/view/View;Ljava/util/List;)V

    return-object v0
.end method

.method private static getSupportAttrType(Ljava/lang/String;)Lcom/lhzl/skin/SkinAttrType;
    .locals 5

    .line 86
    invoke-static {}, Lcom/lhzl/skin/SkinAttrType;->values()[Lcom/lhzl/skin/SkinAttrType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 87
    invoke-virtual {v3}, Lcom/lhzl/skin/SkinAttrType;->getAttrType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseTag(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/lhzl/skin/SkinAttr;",
            ">;"
        }
    .end annotation

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 58
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 62
    :cond_0
    const-string v1, "[|]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 63
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p0, v2

    .line 64
    const-string/jumbo v4, "skin:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 67
    :cond_1
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 68
    array-length v4, v3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x1

    .line 72
    aget-object v4, v3, v4

    const/4 v5, 0x2

    .line 73
    aget-object v3, v3, v5

    .line 75
    invoke-static {v4}, Lcom/lhzl/skin/SkinAttrSupport;->getSupportAttrType(Ljava/lang/String;)Lcom/lhzl/skin/SkinAttrType;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 79
    :cond_3
    new-instance v5, Lcom/lhzl/skin/SkinAttr;

    invoke-direct {v5, v4, v3}, Lcom/lhzl/skin/SkinAttr;-><init>(Lcom/lhzl/skin/SkinAttrType;Ljava/lang/String;)V

    .line 80
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method
