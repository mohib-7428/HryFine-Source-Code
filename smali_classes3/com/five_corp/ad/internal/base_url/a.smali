.class public final Lcom/five_corp/ad/internal/base_url/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/hub/global/d;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public final d:Lcom/five_corp/ad/a;

.field public final e:Lcom/five_corp/ad/internal/hub/global/b;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/a;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "adchk.fivecdm.com"

    iput-object v0, p0, Lcom/five_corp/ad/internal/base_url/a;->a:Ljava/lang/String;

    const-string v0, "bc2.fivecdm.com"

    iput-object v0, p0, Lcom/five_corp/ad/internal/base_url/a;->b:Ljava/lang/String;

    const-string v0, "er.fivecdm.com"

    iput-object v0, p0, Lcom/five_corp/ad/internal/base_url/a;->c:Ljava/lang/String;

    iput-object p1, p0, Lcom/five_corp/ad/internal/base_url/a;->e:Lcom/five_corp/ad/internal/hub/global/b;

    iput-object p2, p0, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    return-void
.end method

.method public static a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;
    .locals 1

    if-eqz p0, :cond_1

    .line 1
    iget-object p1, p0, Lcom/five_corp/ad/a;->c:Ljava/lang/Integer;

    if-eqz p1, :cond_0

    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3
    iget-object v0, p0, Lcom/five_corp/ad/a;->b:Ljava/lang/String;

    .line 4
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/a;->c:Ljava/lang/Integer;

    .line 6
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/five_corp/ad/a;->b:Ljava/lang/String;

    .line 8
    :goto_0
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    .line 9
    iget-object p0, p0, Lcom/five_corp/ad/a;->a:Ljava/lang/String;

    .line 10
    invoke-virtual {v0, p0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Landroid/net/Uri$Builder;

    invoke-direct {p0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v0, "https"

    invoke-virtual {p0, v0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/five_corp/ad/internal/cache/r;)V
    .locals 1

    .line 11
    iget-object p1, p1, Lcom/five_corp/ad/internal/cache/r;->a:Lcom/five_corp/ad/internal/media_config/a;

    iget-object p1, p1, Lcom/five_corp/ad/internal/media_config/a;->f:Lcom/five_corp/ad/internal/media_config/b;

    iget-object v0, p1, Lcom/five_corp/ad/internal/media_config/b;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "adchk.fivecdm.com"

    :goto_0
    iput-object v0, p0, Lcom/five_corp/ad/internal/base_url/a;->a:Ljava/lang/String;

    iget-object v0, p1, Lcom/five_corp/ad/internal/media_config/b;->b:Ljava/lang/String;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "bc2.fivecdm.com"

    :goto_1
    iput-object v0, p0, Lcom/five_corp/ad/internal/base_url/a;->b:Ljava/lang/String;

    iget-object p1, p1, Lcom/five_corp/ad/internal/media_config/b;->c:Ljava/lang/String;

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const-string p1, "er.fivecdm.com"

    :goto_2
    iput-object p1, p0, Lcom/five_corp/ad/internal/base_url/a;->c:Ljava/lang/String;

    return-void
.end method
