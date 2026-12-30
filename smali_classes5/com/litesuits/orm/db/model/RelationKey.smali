.class public Lcom/litesuits/orm/db/model/RelationKey;
.super Ljava/lang/Object;
.source "RelationKey.java"


# instance fields
.field public key1:Ljava/lang/String;

.field public key2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isOK()Z
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/litesuits/orm/db/model/RelationKey;->key1:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/litesuits/orm/db/model/RelationKey;->key2:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
