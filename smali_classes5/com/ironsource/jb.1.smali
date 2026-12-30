.class public final Lcom/ironsource/jb;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/jb$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/ironsource/lb;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Lcom/ironsource/lb;

    sget-object v1, Lcom/ironsource/u7;->a:Lcom/ironsource/u7;

    invoke-virtual {v1}, Lcom/ironsource/u7;->a()Ljava/util/UUID;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/ironsource/lb;-><init>(Ljava/util/UUID;Lcom/ironsource/jb;)V

    iput-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/jb;-><init>()V

    return-void
.end method

.method public static final synthetic a(Lcom/ironsource/jb;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/ironsource/jb;->a(Ljava/lang/String;)V

    return-void
.end method

.method private final a(Ljava/lang/String;)V
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0, p1}, Lcom/ironsource/ya;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic b(Lcom/ironsource/jb;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/ironsource/jb;->b(Ljava/lang/String;)V

    return-void
.end method

.method private final b(Ljava/lang/String;)V
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0, p1}, Lcom/ironsource/lb;->b(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->f()V

    return-void
.end method

.method public final a(Lcom/ironsource/nb;)V
    .locals 1

    .line 4
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0, p1}, Lcom/ironsource/lb;->a(Lcom/ironsource/nb;)V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->h()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->i()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->j()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final e()Lcom/ironsource/kb$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->k()Lcom/ironsource/kb$a;

    move-result-object v0

    return-object v0
.end method

.method public final f()Lcom/ironsource/mediationsdk/adunit/adapter/internal/nativead/AdapterNativeAdViewBinder;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->l()Lcom/ironsource/mediationsdk/adunit/adapter/internal/nativead/AdapterNativeAdViewBinder;

    move-result-object v0

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->m()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final h()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/jb;->a:Lcom/ironsource/lb;

    invoke-virtual {v0}, Lcom/ironsource/lb;->n()V

    return-void
.end method
