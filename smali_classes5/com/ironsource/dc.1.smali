.class public final Lcom/ironsource/dc;
.super Lcom/ironsource/W;
.source "SourceFile"


# instance fields
.field private final s:Ljava/lang/String;

.field private final t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            ">;"
        }
    .end annotation
.end field

.field private final u:Lcom/ironsource/Tb;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Lcom/ironsource/Tb;)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            ">;",
            "Lcom/ironsource/Tb;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v15, p3

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v1, "configs"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v1, Lcom/ironsource/mediationsdk/IronSource$a;->e:Lcom/ironsource/mediationsdk/IronSource$a;

    .line 4
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->d()Lcom/ironsource/s2;

    move-result-object v4

    .line 5
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->b()I

    move-result v5

    .line 6
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->c()J

    move-result-wide v6

    const/16 v8, 0x3e8

    int-to-long v10, v8

    div-long/2addr v6, v10

    long-to-int v6, v6

    .line 7
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->a()Z

    move-result v7

    .line 8
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->f()I

    move-result v8

    .line 10
    new-instance v16, Lcom/ironsource/N0;

    move-object/from16 v10, v16

    .line 11
    sget-object v17, Lcom/ironsource/N0$a;->a:Lcom/ironsource/N0$a;

    .line 12
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->d()Lcom/ironsource/s2;

    move-result-object v11

    invoke-virtual {v11}, Lcom/ironsource/s2;->j()J

    move-result-wide v18

    .line 13
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->d()Lcom/ironsource/s2;

    move-result-object v11

    invoke-virtual {v11}, Lcom/ironsource/s2;->b()J

    move-result-wide v20

    const-wide/16 v22, -0x1

    .line 14
    invoke-direct/range {v16 .. v23}, Lcom/ironsource/N0;-><init>(Lcom/ironsource/N0$a;JJJ)V

    .line 19
    new-instance v12, Lcom/ironsource/J0;

    move-object v11, v12

    const-wide/16 v13, -0x1

    invoke-direct {v12, v13, v14}, Lcom/ironsource/J0;-><init>(J)V

    .line 20
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->h()J

    move-result-wide v12

    .line 21
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->i()Z

    move-result v14

    .line 22
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->k()Z

    move-result v16

    move/from16 v15, v16

    .line 23
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Tb;->j()Z

    move-result v16

    const v18, 0x8000

    const/16 v19, 0x0

    const/16 v17, -0x1

    move/from16 v9, v17

    const/16 v17, 0x0

    .line 24
    invoke-direct/range {v0 .. v19}, Lcom/ironsource/W;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Ljava/lang/String;Ljava/util/List;Lcom/ironsource/s2;IIZIILcom/ironsource/N0;Lcom/ironsource/J0;JZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v1, p1

    .line 25
    iput-object v1, v0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    move-object/from16 v1, p2

    .line 26
    iput-object v1, v0, Lcom/ironsource/dc;->t:Ljava/util/List;

    move-object/from16 v1, p3

    .line 27
    iput-object v1, v0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    return-void
.end method

.method public static synthetic a(Lcom/ironsource/dc;Ljava/lang/String;Ljava/util/List;Lcom/ironsource/Tb;ILjava/lang/Object;)Lcom/ironsource/dc;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 2
    iget-object p1, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/ironsource/dc;->a(Ljava/lang/String;Ljava/util/List;Lcom/ironsource/Tb;)Lcom/ironsource/dc;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/util/List;Lcom/ironsource/Tb;)Lcom/ironsource/dc;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            ">;",
            "Lcom/ironsource/Tb;",
            ")",
            "Lcom/ironsource/dc;"
        }
    .end annotation

    .line 1
    const-string v0, "configs"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/ironsource/dc;

    invoke-direct {v0, p1, p2, p3}, Lcom/ironsource/dc;-><init>(Ljava/lang/String;Ljava/util/List;Lcom/ironsource/Tb;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 1
    :cond_0
    instance-of v1, p1, Lcom/ironsource/dc;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ironsource/dc;

    iget-object v1, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    iget-object v3, p1, Lcom/ironsource/dc;->s:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    iget-object v3, p1, Lcom/ironsource/dc;->t:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    iget-object p1, p1, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public j()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    return-object v0
.end method

.method public final s()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    return-object v0
.end method

.method public final t()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->s:Ljava/lang/String;

    iget-object v1, p0, Lcom/ironsource/dc;->t:Ljava/util/List;

    iget-object v2, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "NativeAdManagerData(userId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", providerList="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", configs="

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

.method public final u()Lcom/ironsource/Tb;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    return-object v0
.end method

.method public final v()Lcom/ironsource/Tb;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/dc;->u:Lcom/ironsource/Tb;

    return-object v0
.end method
