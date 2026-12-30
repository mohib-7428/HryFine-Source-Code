.class public Lcom/tencent/beacon/base/store/a$a;
.super Ljava/lang/Object;
.source "BeaconProperties.java"

# interfaces
.implements Landroid/content/SharedPreferences$Editor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/beacon/base/store/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/tencent/beacon/base/store/g;

.field private b:Lcom/tencent/beacon/base/store/KeyValueStorage;


# direct methods
.method constructor <init>(Lcom/tencent/beacon/base/store/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    return-void
.end method


# virtual methods
.method public a(Lcom/tencent/beacon/base/store/KeyValueStorage;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    return-void
.end method

.method public apply()V
    .locals 0

    return-void
.end method

.method public clear()Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lcom/tencent/beacon/base/store/KeyValueStorage;->clear()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-virtual {v0}, Lcom/tencent/beacon/base/store/g;->a()V

    :goto_0
    return-object p0
.end method

.method public commit()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2}, Lcom/tencent/beacon/base/store/KeyValueStorage;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2}, Lcom/tencent/beacon/base/store/KeyValueStorage;->putFloat(Ljava/lang/String;F)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2}, Lcom/tencent/beacon/base/store/KeyValueStorage;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2, p3}, Lcom/tencent/beacon/base/store/KeyValueStorage;->putLong(Ljava/lang/String;J)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2}, Lcom/tencent/beacon/base/store/KeyValueStorage;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/SharedPreferences$Editor;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;Ljava/util/Set;)V

    return-object p0
.end method

.method public remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->b:Lcom/tencent/beacon/base/store/KeyValueStorage;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Lcom/tencent/beacon/base/store/KeyValueStorage;->remove(Ljava/lang/String;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/tencent/beacon/base/store/a$a;->a:Lcom/tencent/beacon/base/store/g;

    invoke-virtual {v0, p1}, Lcom/tencent/beacon/base/store/g;->b(Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method
