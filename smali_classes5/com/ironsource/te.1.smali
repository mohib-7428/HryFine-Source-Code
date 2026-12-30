.class public final Lcom/ironsource/te;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/H8;
.implements Lcom/ironsource/H8$a;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSdkConfigService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SdkConfigService.kt\ncom/ironsource/services/SdkConfigService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,28:1\n1#2:29\n*E\n"
.end annotation


# instance fields
.field private a:Lcom/ironsource/se;

.field private b:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/ironsource/Wa;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/te;->a:Lcom/ironsource/se;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ironsource/Wa;

    invoke-direct {v1, v0}, Lcom/ironsource/Wa;-><init>(Lcom/ironsource/se;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public a(Lcom/ironsource/se;)V
    .locals 1

    const-string v0, "sdkConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lcom/ironsource/te;->a:Lcom/ironsource/se;

    return-void
.end method

.method public b()Lcom/ironsource/P9;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/te;->a:Lcom/ironsource/se;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ironsource/P9;

    invoke-direct {v1, v0}, Lcom/ironsource/P9;-><init>(Lcom/ironsource/se;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public c()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/ironsource/te;->b:Z

    return v0
.end method

.method public d()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/te;->b:Z

    return-void
.end method
