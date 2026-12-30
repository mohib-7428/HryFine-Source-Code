.class public final Lcom/ironsource/Xe;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/O3;

.field private final b:Lcom/ironsource/Kd;

.field private final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ironsource/O3;Lcom/ironsource/Kd;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/O3;",
            "Lcom/ironsource/Kd;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;)V"
        }
    .end annotation

    const-string v0, "configurations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerOrder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerSettings"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    .line 4
    iput-object p3, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Lcom/ironsource/Xe;Lcom/ironsource/O3;Lcom/ironsource/Kd;Ljava/util/Map;ILjava/lang/Object;)Lcom/ironsource/Xe;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 3
    iget-object p1, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/ironsource/Xe;->a(Lcom/ironsource/O3;Lcom/ironsource/Kd;Ljava/util/Map;)Lcom/ironsource/Xe;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/ironsource/O3;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    return-object v0
.end method

.method public final a(Lcom/ironsource/O3;Lcom/ironsource/Kd;Ljava/util/Map;)Lcom/ironsource/Xe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/O3;",
            "Lcom/ironsource/Kd;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;)",
            "Lcom/ironsource/Xe;"
        }
    .end annotation

    .line 2
    const-string v0, "configurations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerOrder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerSettings"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/ironsource/Xe;

    invoke-direct {v0, p1, p2, p3}, Lcom/ironsource/Xe;-><init>(Lcom/ironsource/O3;Lcom/ironsource/Kd;Ljava/util/Map;)V

    return-object v0
.end method

.method public final b()Lcom/ironsource/Kd;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    return-object v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    return-object v0
.end method

.method public final d()Lcom/ironsource/O3;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    return-object v0
.end method

.method public final e()Lcom/ironsource/Kd;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 1
    :cond_0
    instance-of v1, p1, Lcom/ironsource/Xe;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ironsource/Xe;

    iget-object v1, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    iget-object v3, p1, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    iget-object v3, p1, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    iget-object p1, p1, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final f()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    invoke-virtual {v0}, Lcom/ironsource/O3;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    invoke-virtual {v1}, Lcom/ironsource/Kd;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/Xe;->a:Lcom/ironsource/O3;

    iget-object v1, p0, Lcom/ironsource/Xe;->b:Lcom/ironsource/Kd;

    iget-object v2, p0, Lcom/ironsource/Xe;->c:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ServerResponse2(configurations="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", providerOrder="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", providerSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
