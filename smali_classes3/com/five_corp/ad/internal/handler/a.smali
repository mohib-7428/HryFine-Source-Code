.class public final Lcom/five_corp/ad/internal/handler/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/five_corp/ad/internal/q;

.field public final c:Lcom/five_corp/ad/internal/ad/g;

.field public final d:Lcom/five_corp/ad/internal/hub/ad_instance/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/five_corp/ad/internal/q;Lcom/five_corp/ad/internal/ad/g;Lcom/five_corp/ad/internal/hub/ad_instance/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/handler/a;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    iput-object p3, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iput-object p4, p0, Lcom/five_corp/ad/internal/handler/a;->d:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    return-void
.end method


# virtual methods
.method public final a(ID)V
    .locals 12

    const-string v0, "android.intent.action.VIEW"

    iget-object v1, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    invoke-virtual {v1}, Lcom/five_corp/ad/internal/q;->d()V

    iget-object v1, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iget v1, v1, Lcom/five_corp/ad/internal/ad/g;->a:I

    invoke-static {v1}, Lcom/five_corp/ad/e;->a(I)I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v0, 0x4

    if-eq v1, v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v2, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    int-to-long v4, p1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x3

    move-wide v6, p2

    .line 1
    invoke-virtual/range {v2 .. v9}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    goto :goto_0

    .line 2
    :cond_1
    iget-object v1, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/g;->b:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    int-to-long v10, p1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x3

    move-wide v4, v10

    move-wide v6, p2

    .line 3
    invoke-virtual/range {v2 .. v9}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    const/high16 p1, 0x10000000

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/g;->b:Ljava/lang/String;

    .line 5
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/five_corp/ad/internal/handler/a;->a:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 6
    iget-object v2, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iget-object v2, v2, Lcom/five_corp/ad/internal/ad/g;->c:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/16 v4, 0x15

    move-wide v5, v10

    move-wide v7, p2

    move-object v10, v1

    .line 7
    invoke-virtual/range {v3 .. v10}, Lcom/five_corp/ad/internal/q;->a(IJDLcom/five_corp/ad/internal/ad/beacon/a;Ljava/util/HashMap;)V

    .line 8
    iget-object p2, p0, Lcom/five_corp/ad/internal/handler/a;->c:Lcom/five_corp/ad/internal/ad/g;

    iget-object p2, p2, Lcom/five_corp/ad/internal/ad/g;->c:Ljava/lang/String;

    .line 9
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p3, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/five_corp/ad/internal/handler/a;->a:Landroid/content/Context;

    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 10
    :cond_2
    throw v1

    :cond_3
    iget-object p1, p0, Lcom/five_corp/ad/internal/handler/a;->d:Lcom/five_corp/ad/internal/hub/ad_instance/e;

    const-string p2, "missing redirect URL"

    invoke-static {p2}, Lcom/five_corp/ad/internal/logger/b;->a(Ljava/lang/String;)Lcom/five_corp/ad/internal/logger/b;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/five_corp/ad/internal/hub/ad_instance/e;->a(Lcom/five_corp/ad/internal/logger/b;)V

    .line 11
    :goto_0
    iget-object p1, p0, Lcom/five_corp/ad/internal/handler/a;->b:Lcom/five_corp/ad/internal/q;

    invoke-virtual {p1}, Lcom/five_corp/ad/internal/q;->c()V

    return-void
.end method
