.class public final Lcom/five_corp/ad/internal/bgtask/i;
.super Lcom/five_corp/ad/internal/bgtask/n;
.source "SourceFile"


# instance fields
.field public final c:Lcom/five_corp/ad/internal/beacon/a;

.field public final d:Lcom/five_corp/ad/internal/t;

.field public final e:Lcom/five_corp/ad/internal/http/d;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/beacon/a;Lcom/five_corp/ad/internal/t;Lcom/five_corp/ad/internal/http/d;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/five_corp/ad/internal/bgtask/n;-><init>(I)V

    iput-object p1, p0, Lcom/five_corp/ad/internal/bgtask/i;->c:Lcom/five_corp/ad/internal/beacon/a;

    iput-object p2, p0, Lcom/five_corp/ad/internal/bgtask/i;->d:Lcom/five_corp/ad/internal/t;

    iput-object p3, p0, Lcom/five_corp/ad/internal/bgtask/i;->e:Lcom/five_corp/ad/internal/http/d;

    return-void
.end method


# virtual methods
.method public final c()Z
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/bgtask/i;->d:Lcom/five_corp/ad/internal/t;

    iget-object v1, p0, Lcom/five_corp/ad/internal/bgtask/i;->c:Lcom/five_corp/ad/internal/beacon/a;

    invoke-virtual {v0, v1}, Lcom/five_corp/ad/internal/t;->a(Lcom/five_corp/ad/internal/beacon/a;)Ljava/lang/String;

    move-result-object v3

    iget-object v2, p0, Lcom/five_corp/ad/internal/bgtask/i;->e:Lcom/five_corp/ad/internal/http/d;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 1
    const-string v4, "GET"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/five_corp/ad/internal/http/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 2
    iget-boolean v1, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 3
    :cond_0
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 4
    check-cast v0, Lcom/five_corp/ad/internal/http/c;

    .line 5
    iget v0, v0, Lcom/five_corp/ad/internal/http/c;->a:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v2
.end method
