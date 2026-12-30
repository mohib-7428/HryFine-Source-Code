.class public abstract Lcom/ironsource/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/H8;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->f()Lcom/ironsource/H8;

    move-result-object v0

    iput-object v0, p0, Lcom/ironsource/m;->a:Lcom/ironsource/H8;

    return-void
.end method


# virtual methods
.method public final l()Lcom/ironsource/H8;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/m;->a:Lcom/ironsource/H8;

    return-object v0
.end method
