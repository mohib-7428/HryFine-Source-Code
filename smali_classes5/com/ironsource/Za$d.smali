.class public final Lcom/ironsource/Za$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/r6;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/Za;->b()Lcom/ironsource/d6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/Za;

.field final synthetic b:Lcom/ironsource/h0;


# direct methods
.method constructor <init>(Lcom/ironsource/Za;Lcom/ironsource/h0;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/Za$d;->a:Lcom/ironsource/Za;

    iput-object p2, p0, Lcom/ironsource/Za$d;->b:Lcom/ironsource/h0;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ZLcom/ironsource/t6;)Lcom/ironsource/q6;
    .locals 14

    move-object v0, p0

    const-string v1, "listener"

    move-object/from16 v6, p2

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v1, v0, Lcom/ironsource/Za$d;->a:Lcom/ironsource/Za;

    invoke-virtual {v1}, Lcom/ironsource/Za;->g()Lcom/ironsource/z0;

    move-result-object v1

    iget-object v2, v0, Lcom/ironsource/Za$d;->b:Lcom/ironsource/h0;

    move v3, p1

    invoke-interface {v1, p1, v2}, Lcom/ironsource/z0;->a(ZLcom/ironsource/h0;)Lcom/ironsource/y0;

    move-result-object v5

    .line 2
    new-instance v4, Lcom/ironsource/U0;

    iget-object v1, v0, Lcom/ironsource/Za$d;->a:Lcom/ironsource/Za;

    invoke-virtual {v1}, Lcom/ironsource/Za;->f()Lcom/ironsource/q0;

    move-result-object v1

    sget-object v2, Lcom/ironsource/F0$b;->a:Lcom/ironsource/F0$b;

    invoke-direct {v4, v1, v5, v2}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V

    .line 3
    new-instance v1, Lcom/ironsource/q6;

    .line 4
    sget-object v2, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v2}, Lcom/ironsource/Mb$a;->c()Lcom/ironsource/Mb;

    move-result-object v3

    .line 8
    iget-object v2, v0, Lcom/ironsource/Za$d;->a:Lcom/ironsource/Za;

    invoke-static {v2}, Lcom/ironsource/Za;->b(Lcom/ironsource/Za;)Lcom/ironsource/Y8;

    move-result-object v7

    const/16 v12, 0x1e0

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, v1

    .line 9
    invoke-direct/range {v2 .. v13}, Lcom/ironsource/q6;-><init>(Lcom/ironsource/Mb;Lcom/ironsource/U0;Lcom/ironsource/y0;Lcom/ironsource/t6;Lcom/ironsource/Y8;Lcom/ironsource/Qg;Lkotlin/jvm/functions/Function2;Lcom/ironsource/Kf;Lcom/ironsource/o4;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method
