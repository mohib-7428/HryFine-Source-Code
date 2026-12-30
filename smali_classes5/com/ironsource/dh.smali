.class public final Lcom/ironsource/dh;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/fh;


# instance fields
.field private final a:Lcom/ironsource/Yg;

.field private b:I


# direct methods
.method public constructor <init>(Lcom/ironsource/Yg;)V
    .locals 1

    const-string/jumbo v0, "waterfallOperations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/dh;->a:Lcom/ironsource/Yg;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 3
    iget-object v0, p0, Lcom/ironsource/dh;->a:Lcom/ironsource/Yg;

    sget-object v1, Lcom/ironsource/U4$c;->b:Lcom/ironsource/U4$c;

    invoke-interface {v0, v1}, Lcom/ironsource/Yg;->a(Lcom/ironsource/U4;)V

    return-void
.end method

.method public a(Lcom/ironsource/B;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget v0, p0, Lcom/ironsource/dh;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ironsource/dh;->b:I

    .line 2
    iget-object v0, p0, Lcom/ironsource/dh;->a:Lcom/ironsource/Yg;

    invoke-interface {v0, p1}, Lcom/ironsource/Yg;->a(Lcom/ironsource/B;)V

    return-void
.end method

.method public b()Lcom/ironsource/Rd;
    .locals 2

    .line 1
    iget v0, p0, Lcom/ironsource/dh;->b:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 2
    sget-object v0, Lcom/ironsource/Rd;->d:Lcom/ironsource/Rd;

    return-object v0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/ironsource/dh;->a:Lcom/ironsource/Yg;

    invoke-interface {v0}, Lcom/ironsource/Yg;->a()Z

    move-result v0

    if-nez v0, :cond_1

    .line 6
    sget-object v0, Lcom/ironsource/Rd;->c:Lcom/ironsource/Rd;

    return-object v0

    .line 8
    :cond_1
    sget-object v0, Lcom/ironsource/Rd;->b:Lcom/ironsource/Rd;

    return-object v0
.end method

.method public c()Lcom/ironsource/B;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/dh;->a:Lcom/ironsource/Yg;

    iget v1, p0, Lcom/ironsource/dh;->b:I

    invoke-interface {v0, v1}, Lcom/ironsource/Yg;->a(I)Lcom/ironsource/B;

    move-result-object v0

    return-object v0
.end method
