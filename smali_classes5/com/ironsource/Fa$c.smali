.class public final Lcom/ironsource/Fa$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/A0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/Fa;-><init>(Lcom/ironsource/q0;Lcom/ironsource/W2;JJLcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/Kf;Lcom/ironsource/o4;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/Fa;


# direct methods
.method constructor <init>(Lcom/ironsource/Fa;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/Fa$c;->a:Lcom/ironsource/Fa;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 1

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$c;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ironsource/Ca;->onAdDisplayed(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    return-void
.end method

.method public c(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$c;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ironsource/Ca;->d(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-void
.end method
