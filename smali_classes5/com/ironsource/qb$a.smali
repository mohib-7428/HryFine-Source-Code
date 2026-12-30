.class public final Lcom/ironsource/qb$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/z0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/qb;->a(Lcom/ironsource/H7;)Lcom/ironsource/qb$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/H7;


# direct methods
.method constructor <init>(Lcom/ironsource/H7;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/qb$a;->a:Lcom/ironsource/H7;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ZLcom/ironsource/h0;)Lcom/ironsource/y0;
    .locals 2

    const-string v0, "adProperties"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/ironsource/ie;->z:Lcom/ironsource/ie$a;

    .line 2
    iget-object v1, p0, Lcom/ironsource/qb$a;->a:Lcom/ironsource/H7;

    invoke-interface {v1}, Lcom/ironsource/H7;->f()Lcom/ironsource/H8;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/H8;->a()Lcom/ironsource/Wa;

    move-result-object v1

    .line 3
    invoke-virtual {v0, p2, v1, p1}, Lcom/ironsource/ie$a;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;Z)Lcom/ironsource/ie;

    move-result-object p1

    return-object p1
.end method
