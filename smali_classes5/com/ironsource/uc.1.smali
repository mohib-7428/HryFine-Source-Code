.class public final Lcom/ironsource/uc;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/sf;

.field private final b:Ljava/lang/String;

.field private final c:Lcom/ironsource/R7;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ironsource/sf;Ljava/lang/String;Lcom/ironsource/R7;Ljava/lang/String;)V
    .locals 1

    const-string v0, "recordType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "advertiserBundleId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInstanceId"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/uc;->a:Lcom/ironsource/sf;

    .line 3
    iput-object p2, p0, Lcom/ironsource/uc;->b:Ljava/lang/String;

    .line 4
    iput-object p3, p0, Lcom/ironsource/uc;->c:Lcom/ironsource/R7;

    .line 5
    iput-object p4, p0, Lcom/ironsource/uc;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lcom/ironsource/Lb;)Lcom/ironsource/i1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/Lb<",
            "Lcom/ironsource/uc;",
            "Lcom/ironsource/i1;",
            ">;)",
            "Lcom/ironsource/i1;"
        }
    .end annotation

    const-string v0, "mapper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-interface {p1, p0}, Lcom/ironsource/Lb;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/i1;

    return-object p1
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/uc;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Lcom/ironsource/R7;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/uc;->c:Lcom/ironsource/R7;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/uc;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Lcom/ironsource/sf;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/uc;->a:Lcom/ironsource/sf;

    return-object v0
.end method
