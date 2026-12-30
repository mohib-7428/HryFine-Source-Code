.class public final Lcom/ironsource/U6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/V6;


# instance fields
.field private final a:J

.field private final b:Lcom/ironsource/Y6;


# direct methods
.method public constructor <init>(JLcom/ironsource/Y6;)V
    .locals 1

    const-string v0, "recoveryStrategy"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-wide p1, p0, Lcom/ironsource/U6;->a:J

    .line 3
    iput-object p3, p0, Lcom/ironsource/U6;->b:Lcom/ironsource/Y6;

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/X6;)V
    .locals 2

    const-string v0, "feature"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-virtual {p1}, Lcom/ironsource/X6;->a()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/ironsource/X6;->c()Lcom/ironsource/Y6;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/ironsource/U6;-><init>(JLcom/ironsource/Y6;)V

    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/ironsource/U6;->a:J

    return-wide v0
.end method

.method public b()Lcom/ironsource/Y6;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/U6;->b:Lcom/ironsource/Y6;

    return-object v0
.end method
