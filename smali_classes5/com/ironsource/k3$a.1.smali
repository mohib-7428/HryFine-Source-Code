.class Lcom/ironsource/k3$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/k3;->a(Landroid/content/Context;Lcom/ironsource/ea;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/k3;


# direct methods
.method constructor <init>(Lcom/ironsource/k3;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/k3$a;->a:Lcom/ironsource/k3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/k3$a;->a:Lcom/ironsource/k3;

    invoke-static {v0}, Lcom/ironsource/k3;->-$$Nest$ma(Lcom/ironsource/k3;)V

    return-void
.end method
