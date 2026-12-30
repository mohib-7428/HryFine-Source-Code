.class public final Lcom/ironsource/ee$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/ng$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/ee;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/ee;


# direct methods
.method constructor <init>(Lcom/ironsource/ee;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/ee$a;->a:Lcom/ironsource/ee;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/ee$a;->a:Lcom/ironsource/ee;

    sget-object v1, Lcom/ironsource/u5;->a:Lcom/ironsource/u5;

    invoke-virtual {v1}, Lcom/ironsource/u5;->s()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/ee;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-void
.end method
