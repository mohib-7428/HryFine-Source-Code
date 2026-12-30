.class public final Lcom/ironsource/S1$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/s3$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/S1;->b(Lcom/ironsource/S1$d;)Lcom/ironsource/s3$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/S1;

.field final synthetic b:Lcom/ironsource/S1$d;


# direct methods
.method public static synthetic $r8$lambda$5pVpCWscPc1KamDnn4MPBggLvUs(Lcom/ironsource/S1;Ljava/lang/String;Lcom/ironsource/S1$d;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/S1$c;->a(Lcom/ironsource/S1;Ljava/lang/String;Lcom/ironsource/S1$d;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NsJUkErl7D3majseNNbEVdZfmQ0(Lcom/ironsource/S1;JLjava/util/List;Ljava/util/List;Lcom/ironsource/S1$d;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/ironsource/S1$c;->a(Lcom/ironsource/S1;JLjava/util/List;Ljava/util/List;Lcom/ironsource/S1$d;)V

    return-void
.end method

.method constructor <init>(Lcom/ironsource/S1;Lcom/ironsource/S1$d;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/S1$c;->a:Lcom/ironsource/S1;

    iput-object p2, p0, Lcom/ironsource/S1$c;->b:Lcom/ironsource/S1$d;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final a(Lcom/ironsource/S1;JLjava/util/List;Ljava/util/List;Lcom/ironsource/S1$d;)V
    .locals 0

    .line 2
    invoke-static/range {p0 .. p5}, Lcom/ironsource/S1;->a(Lcom/ironsource/S1;JLjava/util/List;Ljava/util/List;Lcom/ironsource/S1$d;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/S1;Ljava/lang/String;Lcom/ironsource/S1$d;)V
    .locals 1

    .line 3
    invoke-static {p0}, Lcom/ironsource/S1;->a(Lcom/ironsource/S1;)Lcom/ironsource/U0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/z5;->g()Lcom/ironsource/qg;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/qg;->a(Ljava/lang/String;)V

    .line 4
    invoke-interface {p2, p0, p1}, Lcom/ironsource/S1$d;->a(Lcom/ironsource/S1;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;JLjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/ironsource/t3;",
            ">;J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "biddingDataList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reachedTimeout"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/S1$c;->a:Lcom/ironsource/S1;

    invoke-static {v0}, Lcom/ironsource/S1;->a(Lcom/ironsource/S1;)Lcom/ironsource/U0;

    move-result-object v0

    iget-object v2, p0, Lcom/ironsource/S1$c;->a:Lcom/ironsource/S1;

    iget-object v7, p0, Lcom/ironsource/S1$c;->b:Lcom/ironsource/S1$d;

    new-instance v8, Lcom/ironsource/S1$c$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-wide v3, p2

    move-object v5, p1

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/ironsource/S1$c$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/S1;JLjava/util/List;Ljava/util/List;Lcom/ironsource/S1$d;)V

    invoke-virtual {v0, v8}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFailure(Ljava/lang/String;)V
    .locals 4

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/S1$c;->a:Lcom/ironsource/S1;

    invoke-static {v0}, Lcom/ironsource/S1;->a(Lcom/ironsource/S1;)Lcom/ironsource/U0;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/S1$c;->a:Lcom/ironsource/S1;

    iget-object v2, p0, Lcom/ironsource/S1$c;->b:Lcom/ironsource/S1$d;

    new-instance v3, Lcom/ironsource/S1$c$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1, v2}, Lcom/ironsource/S1$c$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/S1;Ljava/lang/String;Lcom/ironsource/S1$d;)V

    invoke-virtual {v0, v3}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method
