.class public final Lcom/ironsource/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Lb;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/ironsource/Lb<",
        "Lcom/ironsource/G0;",
        "Lcom/ironsource/uc;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/G0;)Lcom/ironsource/uc;
    .locals 4

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance v0, Lcom/ironsource/uc;

    .line 3
    invoke-virtual {p1}, Lcom/ironsource/G0;->e()Lcom/ironsource/sf;

    move-result-object v1

    .line 4
    invoke-virtual {p1}, Lcom/ironsource/G0;->c()Ljava/lang/String;

    move-result-object v2

    .line 5
    invoke-virtual {p1}, Lcom/ironsource/G0;->b()Lcom/ironsource/R7;

    move-result-object v3

    .line 6
    invoke-virtual {p1}, Lcom/ironsource/G0;->a()Ljava/lang/String;

    move-result-object p1

    .line 7
    invoke-direct {v0, v1, v2, v3, p1}, Lcom/ironsource/uc;-><init>(Lcom/ironsource/sf;Ljava/lang/String;Lcom/ironsource/R7;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/ironsource/G0;

    invoke-virtual {p0, p1}, Lcom/ironsource/H0;->a(Lcom/ironsource/G0;)Lcom/ironsource/uc;

    move-result-object p1

    return-object p1
.end method
