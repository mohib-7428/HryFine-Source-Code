.class public final Lcom/ironsource/Za$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/Za;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field private final a:Lcom/ironsource/q0;

.field private final b:Lcom/ironsource/e6;

.field private final c:Lcom/ironsource/H7;

.field private final d:Lcom/ironsource/o4;

.field private final e:Lcom/ironsource/u7;

.field private final f:Lcom/ironsource/Za$b;

.field private final g:Lcom/ironsource/Y0;


# direct methods
.method public constructor <init>(Lcom/ironsource/q0;Lcom/ironsource/e6;Lcom/ironsource/H7;Lcom/ironsource/o4;Lcom/ironsource/u7;Lcom/ironsource/Za$b;Lcom/ironsource/Y0;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adControllerFactory"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentTimeProvider"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "idFactory"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitValidator"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Za$c;->a:Lcom/ironsource/q0;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Za$c;->b:Lcom/ironsource/e6;

    .line 4
    iput-object p3, p0, Lcom/ironsource/Za$c;->c:Lcom/ironsource/H7;

    .line 5
    iput-object p4, p0, Lcom/ironsource/Za$c;->d:Lcom/ironsource/o4;

    .line 6
    iput-object p5, p0, Lcom/ironsource/Za$c;->e:Lcom/ironsource/u7;

    .line 7
    iput-object p6, p0, Lcom/ironsource/Za$c;->f:Lcom/ironsource/Za$b;

    .line 8
    iput-object p7, p0, Lcom/ironsource/Za$c;->g:Lcom/ironsource/Y0;

    return-void
.end method


# virtual methods
.method public final a()Lcom/ironsource/e6;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->b:Lcom/ironsource/e6;

    return-object v0
.end method

.method public final b()Lcom/ironsource/q0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->a:Lcom/ironsource/q0;

    return-object v0
.end method

.method public final c()Lcom/ironsource/Y0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->g:Lcom/ironsource/Y0;

    return-object v0
.end method

.method public final d()Lcom/ironsource/Za$b;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->f:Lcom/ironsource/Za$b;

    return-object v0
.end method

.method public final e()Lcom/ironsource/o4;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->d:Lcom/ironsource/o4;

    return-object v0
.end method

.method public final f()Lcom/ironsource/u7;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->e:Lcom/ironsource/u7;

    return-object v0
.end method

.method public final g()Lcom/ironsource/H7;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Za$c;->c:Lcom/ironsource/H7;

    return-object v0
.end method
