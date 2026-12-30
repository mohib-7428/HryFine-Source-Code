.class Lcom/ironsource/i3$g;
.super Lcom/ironsource/environment/thread/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/i3;->onAdClicked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/ironsource/i3;


# direct methods
.method constructor <init>(Lcom/ironsource/i3;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/i3$g;->b:Lcom/ironsource/i3;

    invoke-direct {p0}, Lcom/ironsource/environment/thread/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/i3$g;->b:Lcom/ironsource/i3;

    invoke-static {v0}, Lcom/ironsource/i3;->-$$Nest$mH(Lcom/ironsource/i3;)V

    return-void
.end method
