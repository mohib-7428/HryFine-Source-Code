.class Lcom/ironsource/yb$b;
.super Ljava/util/TimerTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/yb;->b(J)V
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
    iput-object p1, p0, Lcom/ironsource/yb$b;->a:Lcom/ironsource/yb;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/yb$b;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgeta(Lcom/ironsource/yb;)Lcom/ironsource/lifecycle/b;

    move-result-object v1

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetf(Lcom/ironsource/yb;)Lcom/ironsource/ma;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ironsource/lifecycle/b;->b(Lcom/ironsource/ma;)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/yb$b;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetc(Lcom/ironsource/yb;)Lcom/ironsource/og;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/og;->b()V

    .line 3
    iget-object v0, p0, Lcom/ironsource/yb$b;->a:Lcom/ironsource/yb;

    invoke-static {v0}, Lcom/ironsource/yb;->-$$Nest$fgetb(Lcom/ironsource/yb;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
