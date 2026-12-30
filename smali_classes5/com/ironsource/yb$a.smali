.class Lcom/ironsource/yb$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/ma;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/yb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/yb;


# direct methods
.method constructor <init>(Lcom/ironsource/yb;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/yb$a;->a:Lcom/ironsource/yb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/yb$a;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetc(Lcom/ironsource/yb;)Lcom/ironsource/og;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ironsource/og;->c(J)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/yb$a;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$mc(Lcom/ironsource/yb;)V

    return-void
.end method

.method public b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/yb$a;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetc(Lcom/ironsource/yb;)Lcom/ironsource/og;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ironsource/og;->b(J)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/yb$a;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetc(Lcom/ironsource/yb;)Lcom/ironsource/og;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/og;->a()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/ironsource/yb;->-$$Nest$mb(Lcom/ironsource/yb;J)V

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public d()V
    .locals 0

    return-void
.end method
