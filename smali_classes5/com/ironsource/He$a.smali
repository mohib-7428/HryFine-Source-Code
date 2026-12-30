.class public final Lcom/ironsource/He$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/ye;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/He;->a(Landroid/content/Context;Lcom/ironsource/Ae;Lcom/ironsource/ye;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/ye;


# direct methods
.method public static synthetic $r8$lambda$jf6-5bISWOTflw4wfIWDmG6J5vw(Lcom/ironsource/ye;Lcom/ironsource/ue;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/He$a;->a(Lcom/ironsource/ye;Lcom/ironsource/ue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zvHPAstADtn-RzJbG3JfuqKb-Fo(Lcom/ironsource/se;Lcom/ironsource/ye;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/He$a;->a(Lcom/ironsource/se;Lcom/ironsource/ye;)V

    return-void
.end method

.method constructor <init>(Lcom/ironsource/ye;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/He$a;->a:Lcom/ironsource/ye;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final a(Lcom/ironsource/se;Lcom/ironsource/ye;)V
    .locals 1

    .line 2
    sget-object v0, Lcom/ironsource/He;->a:Lcom/ironsource/He;

    invoke-static {v0, p0, p1}, Lcom/ironsource/He;->a(Lcom/ironsource/He;Lcom/ironsource/se;Lcom/ironsource/ye;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/ye;Lcom/ironsource/ue;)V
    .locals 0

    .line 4
    invoke-interface {p0, p1}, Lcom/ironsource/ye;->a(Lcom/ironsource/ue;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/se;)V
    .locals 3

    const-string v0, "sdkConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Lcom/ironsource/He;->a()Lcom/ironsource/Le;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/He$a;->a:Lcom/ironsource/ye;

    new-instance v2, Lcom/ironsource/He$a$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, v1}, Lcom/ironsource/He$a$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/se;Lcom/ironsource/ye;)V

    invoke-interface {v0, v2}, Lcom/ironsource/Le;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/ironsource/ue;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-static {}, Lcom/ironsource/He;->a()Lcom/ironsource/Le;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/He$a;->a:Lcom/ironsource/ye;

    new-instance v2, Lcom/ironsource/He$a$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/ironsource/He$a$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/ye;Lcom/ironsource/ue;)V

    invoke-interface {v0, v2}, Lcom/ironsource/Le;->b(Ljava/lang/Runnable;)V

    return-void
.end method
