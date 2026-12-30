.class public final Lcom/ironsource/Mb$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/Mb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/Mb$a;-><init>()V

    return-void
.end method

.method public static synthetic b()V
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static synthetic e()V
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method


# virtual methods
.method public final a()Lcom/ironsource/G7;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Mb$a;->c()Lcom/ironsource/Mb;

    move-result-object v0

    return-object v0
.end method

.method public final c()Lcom/ironsource/Mb;
    .locals 1

    .line 1
    invoke-static {}, Lcom/ironsource/Mb;->K()Lkotlin/Lazy;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/Mb;

    return-object v0
.end method

.method public final d()Lcom/ironsource/H7;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Mb$a;->c()Lcom/ironsource/Mb;

    move-result-object v0

    return-object v0
.end method
