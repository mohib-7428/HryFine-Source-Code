.class public Lcom/lhzl/skin/ResourceManager;
.super Ljava/lang/Object;
.source "ResourceManager.java"


# static fields
.field private static final DEFTYPE_COLOR:Ljava/lang/String; = "color"

.field private static final DEFTYPE_DRAWABLE:Ljava/lang/String; = "drawable"

.field private static final DEFTYPE_MIPMAP:Ljava/lang/String; = "mipmap"


# instance fields
.field private mPluginPackageName:Ljava/lang/String;

.field private mResources:Landroid/content/res/Resources;

.field private mSuffix:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    .line 21
    iput-object p2, p0, Lcom/lhzl/skin/ResourceManager;->mPluginPackageName:Ljava/lang/String;

    if-nez p3, :cond_0

    .line 24
    const-string p3, ""

    .line 26
    :cond_0
    iput-object p3, p0, Lcom/lhzl/skin/ResourceManager;->mSuffix:Ljava/lang/String;

    return-void
.end method

.method private appendSuffix(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mSuffix:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mSuffix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method public getColor(Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lcom/lhzl/skin/ResourceManager;->appendSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 46
    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    const-string v1, "color"

    iget-object v2, p0, Lcom/lhzl/skin/ResourceManager;->mPluginPackageName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 50
    :cond_0
    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method public getColorStateList(Ljava/lang/String;)Landroid/content/res/ColorStateList;
    .locals 4

    const/4 v0, 0x0

    .line 55
    :try_start_0
    iget-object v1, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    invoke-direct {p0, p1}, Lcom/lhzl/skin/ResourceManager;->appendSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "color"

    iget-object v3, p0, Lcom/lhzl/skin/ResourceManager;->mPluginPackageName:Ljava/lang/String;

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    return-object v0

    .line 59
    :cond_0
    iget-object v1, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 62
    invoke-virtual {p1}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    return-object v0
.end method

.method public getDrawableByName(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 31
    :try_start_0
    invoke-direct {p0, p1}, Lcom/lhzl/skin/ResourceManager;->appendSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 32
    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/lhzl/skin/ResourceManager;->mPluginPackageName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 34
    invoke-virtual {p1}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMipmapByName(Ljava/lang/String;)I
    .locals 3

    .line 40
    invoke-direct {p0, p1}, Lcom/lhzl/skin/ResourceManager;->appendSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 41
    iget-object v0, p0, Lcom/lhzl/skin/ResourceManager;->mResources:Landroid/content/res/Resources;

    const-string v1, "mipmap"

    iget-object v2, p0, Lcom/lhzl/skin/ResourceManager;->mPluginPackageName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
