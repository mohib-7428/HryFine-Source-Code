.class public final synthetic Lcom/ironsource/Bc$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/Bc;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/Bc;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/Bc$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/Bc;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ironsource/Bc$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/Bc;

    invoke-static {v0}, Lcom/ironsource/Bc;->$r8$lambda$cH6y-shBbXNM4Svics3xTpgSqxU(Lcom/ironsource/Bc;)Lcom/ironsource/mediationsdk/model/NetworkSettings;

    move-result-object v0

    return-object v0
.end method
