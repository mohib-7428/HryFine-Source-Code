.class public Lme/panpf/sketch/uri/UriModelManager;
.super Ljava/lang/Object;
.source "UriModelManager.java"


# instance fields
.field private uriModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/panpf/sketch/uri/UriModel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    .line 53
    new-instance v1, Lme/panpf/sketch/uri/HttpUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/HttpUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/HttpsUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/HttpsUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/FileUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/FileUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/FileVariantUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/FileVariantUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/AssetUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/AssetUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/DrawableUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/DrawableUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/ContentUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/ContentUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/AndroidResUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/AndroidResUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/ApkIconUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/ApkIconUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/AppIconUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/AppIconUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/Base64UriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/Base64UriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    new-instance v1, Lme/panpf/sketch/uri/Base64VariantUriModel;

    invoke-direct {v1}, Lme/panpf/sketch/uri/Base64VariantUriModel;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public add(ILme/panpf/sketch/uri/UriModel;)Lme/panpf/sketch/uri/UriModelManager;
    .locals 1

    if-eqz p2, :cond_0

    .line 93
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public add(Lme/panpf/sketch/uri/UriModel;)Lme/panpf/sketch/uri/UriModelManager;
    .locals 1

    if-eqz p1, :cond_0

    .line 77
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public match(Ljava/lang/String;)Lme/panpf/sketch/uri/UriModel;
    .locals 3

    .line 117
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 118
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/uri/UriModel;

    .line 119
    invoke-virtual {v1, p1}, Lme/panpf/sketch/uri/UriModel;->match(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public remove(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 106
    iget-object v0, p0, Lme/panpf/sketch/uri/UriModelManager;->uriModelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 131
    const-string v0, "UriModelManager"

    return-object v0
.end method
