.class public Lcom/lhzl/skin/SkinManager;
.super Ljava/lang/Object;
.source "SkinManager.java"


# static fields
.field private static final SKIN_MANAGER:Lcom/lhzl/skin/SkinManager;


# instance fields
.field private context:Landroid/content/Context;

.field private curSkinType:Lcom/lhzl/skin/SkinType;

.field private mSuffix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Lcom/lhzl/skin/SkinManager;

    invoke-direct {v0}, Lcom/lhzl/skin/SkinManager;-><init>()V

    sput-object v0, Lcom/lhzl/skin/SkinManager;->SKIN_MANAGER:Lcom/lhzl/skin/SkinManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    sget-object v0, Lcom/lhzl/skin/SkinType;->SKIN_LIST_LIGHT:Lcom/lhzl/skin/SkinType;

    iput-object v0, p0, Lcom/lhzl/skin/SkinManager;->curSkinType:Lcom/lhzl/skin/SkinType;

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lcom/lhzl/skin/SkinManager;->mSuffix:Ljava/lang/String;

    return-void
.end method

.method public static getInstance()Lcom/lhzl/skin/SkinManager;
    .locals 1

    .line 20
    sget-object v0, Lcom/lhzl/skin/SkinManager;->SKIN_MANAGER:Lcom/lhzl/skin/SkinManager;

    return-object v0
.end method


# virtual methods
.method public changeSkin(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p2, p0, Lcom/lhzl/skin/SkinManager;->mSuffix:Ljava/lang/String;

    .line 25
    invoke-static {p1}, Lcom/lhzl/skin/SkinAttrSupport;->getSkinViews(Landroid/app/Activity;)Ljava/util/List;

    move-result-object p1

    .line 26
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lhzl/skin/SkinView;

    .line 27
    invoke-virtual {p2}, Lcom/lhzl/skin/SkinView;->apply()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public changeSkin(Landroid/view/View;)V
    .locals 1

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 33
    invoke-static {p1, v0}, Lcom/lhzl/skin/SkinAttrSupport;->addSkinViews(Landroid/view/View;Ljava/util/List;)V

    .line 34
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lhzl/skin/SkinView;

    .line 35
    invoke-virtual {v0}, Lcom/lhzl/skin/SkinView;->apply()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getCurSkinType()Lcom/lhzl/skin/SkinType;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/lhzl/skin/SkinManager;->curSkinType:Lcom/lhzl/skin/SkinType;

    return-object v0
.end method

.method public getResourceManager()Lcom/lhzl/skin/ResourceManager;
    .locals 4

    .line 40
    new-instance v0, Lcom/lhzl/skin/ResourceManager;

    iget-object v1, p0, Lcom/lhzl/skin/SkinManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/lhzl/skin/SkinManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lhzl/skin/SkinManager;->mSuffix:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/lhzl/skin/ResourceManager;-><init>(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/lhzl/skin/SkinManager;->context:Landroid/content/Context;

    return-void
.end method

.method public setCurSkinType(Lcom/lhzl/skin/SkinType;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/lhzl/skin/SkinManager;->curSkinType:Lcom/lhzl/skin/SkinType;

    return-void
.end method
