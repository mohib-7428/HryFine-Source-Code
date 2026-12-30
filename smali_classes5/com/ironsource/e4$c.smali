.class public final Lcom/ironsource/e4$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/e4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field static final synthetic a:Lcom/ironsource/e4$c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/e4$c;

    invoke-direct {v0}, Lcom/ironsource/e4$c;-><init>()V

    sput-object v0, Lcom/ironsource/e4$c;->a:Lcom/ironsource/e4$c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lcom/ironsource/e4;
    .locals 1

    .line 13
    sget-object v0, Lcom/ironsource/e4$b;->b:Lcom/ironsource/e4$b;

    return-object v0
.end method

.method public final a(Lcom/ironsource/X6;)Lcom/ironsource/e4;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "featureFlag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/X6;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Lcom/ironsource/U6;

    invoke-direct {v0, p1}, Lcom/ironsource/U6;-><init>(Lcom/ironsource/X6;)V

    .line 4
    new-instance p1, Lcom/ironsource/ng$b;

    invoke-direct {p1}, Lcom/ironsource/ng$b;-><init>()V

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/U6;->a()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/ironsource/ng$b;->b(J)V

    .line 6
    invoke-virtual {v0}, Lcom/ironsource/U6;->a()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/ironsource/ng$b;->a(J)V

    .line 9
    new-instance v1, Lcom/ironsource/ng$d;

    invoke-direct {v1}, Lcom/ironsource/ng$d;-><init>()V

    invoke-virtual {v1, p1}, Lcom/ironsource/ng$d;->a(Lcom/ironsource/ng$b;)Lcom/ironsource/ng;

    move-result-object p1

    .line 10
    new-instance v1, Lcom/ironsource/e4$a;

    invoke-direct {v1, v0, p1}, Lcom/ironsource/e4$a;-><init>(Lcom/ironsource/V6;Lcom/ironsource/ng;)V

    return-object v1

    .line 12
    :cond_0
    sget-object p1, Lcom/ironsource/e4$b;->b:Lcom/ironsource/e4$b;

    return-object p1
.end method
