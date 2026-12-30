.class final Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/ioy/twf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ahm"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

.field private final rz:Lcom/bytedance/sdk/openadsdk/ioy/fpp;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ioy/twf;Lcom/bytedance/sdk/openadsdk/ioy/fpp;Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)V
    .locals 12

    .line 444
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 441
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-eqz p3, :cond_7

    .line 450
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v4

    add-int v10, v1, v4

    .line 451
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ct(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;

    move-result-object v1

    .line 453
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object v4

    sget-object v5, Lcom/bytedance/sdk/openadsdk/ioy/kus;->rz:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-ne v4, v5, :cond_0

    if-nez v1, :cond_0

    .line 454
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    if-eqz v1, :cond_2

    .line 455
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v4

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v5

    if-eq v4, v5, :cond_2

    :cond_1
    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    if-eqz v4, :cond_3

    move v2, v3

    :cond_3
    if-eqz v1, :cond_4

    .line 461
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object v3

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object v5

    if-ne v3, v5, :cond_4

    if-eqz v4, :cond_5

    .line 462
    :cond_4
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    new-instance v11, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object v7

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->noq(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v8

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v9

    move-object v5, v11

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;Lcom/bytedance/sdk/openadsdk/ioy/kus;III)V

    invoke-interface {v3, v0, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v10, v0

    :cond_5
    if-eqz v4, :cond_6

    .line 467
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    new-instance v11, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    sget-object v6, Lcom/bytedance/sdk/openadsdk/ioy/kus;->uq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->noq(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v7

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I

    move-result v8

    const/4 v9, 0x0

    move-object v4, v11

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;Lcom/bytedance/sdk/openadsdk/ioy/kus;III)V

    invoke-interface {v3, v0, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_6
    move-object p3, v1

    move v1, v10

    goto :goto_0

    .line 474
    :cond_7
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->rz(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 475
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    if-eqz p3, :cond_8

    .line 476
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object p3

    sget-object v1, Lcom/bytedance/sdk/openadsdk/ioy/kus;->uq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-eq p3, v1, :cond_8

    if-eqz v2, :cond_8

    .line 478
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    sget-object v6, Lcom/bytedance/sdk/openadsdk/ioy/kus;->uq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v4, v1

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;Lcom/bytedance/sdk/openadsdk/ioy/kus;III)V

    invoke-interface {p3, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 480
    :cond_8
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    .line 482
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;

    move-result-object p3

    sget-object v2, Lcom/bytedance/sdk/openadsdk/ioy/kus;->uq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-eq p3, v2, :cond_9

    goto :goto_2

    :cond_9
    move v0, v3

    :goto_2
    new-instance p3, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    sget-object v6, Lcom/bytedance/sdk/openadsdk/ioy/kus;->noq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v4, p3

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;Lcom/bytedance/sdk/openadsdk/ioy/kus;III)V

    invoke-interface {v1, v0, p3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 486
    :cond_a
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/ioy/fpp;->kgy()I

    move-result p3

    .line 489
    sget-object v0, Lcom/bytedance/sdk/openadsdk/ioy/twf$1;->kgy:[I

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)Lcom/bytedance/sdk/openadsdk/ioy/twf$rz;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$rz;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v3, :cond_c

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    const/16 v3, 0x1b

    const/16 v0, 0x28

    goto :goto_3

    :cond_b
    const/16 v3, 0xa

    const/16 v0, 0x1a

    goto :goto_3

    :cond_c
    const/16 v0, 0x9

    .line 504
    :goto_3
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result p2

    :goto_4
    if-ge p3, v0, :cond_d

    .line 506
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/fpp;->kgy(I)Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    move-result-object v1

    .line 507
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->uq(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/fi;

    move-result-object v2

    .line 506
    invoke-static {p2, v1, v2}, Lcom/bytedance/sdk/openadsdk/ioy/yo;->kgy(ILcom/bytedance/sdk/openadsdk/ioy/fpp;Lcom/bytedance/sdk/openadsdk/ioy/fi;)Z

    move-result v1

    if-nez v1, :cond_d

    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_d
    :goto_5
    if-le p3, v3, :cond_e

    add-int/lit8 v0, p3, -0x1

    .line 511
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ioy/fpp;->kgy(I)Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    move-result-object v0

    .line 512
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->uq(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/fi;

    move-result-object v1

    .line 511
    invoke-static {p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/yo;->kgy(ILcom/bytedance/sdk/openadsdk/ioy/fpp;Lcom/bytedance/sdk/openadsdk/ioy/fi;)Z

    move-result v0

    if-eqz v0, :cond_e

    add-int/lit8 p3, p3, -0x1

    goto :goto_5

    .line 515
    :cond_e
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/ioy/fpp;->kgy(I)Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->rz:Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I
    .locals 3

    .line 527
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    .line 528
    invoke-static {v2, p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;)Lcom/bytedance/sdk/openadsdk/ioy/fpp;
    .locals 0

    .line 439
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->rz:Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    return-object p0
.end method


# virtual methods
.method ahm()Lcom/bytedance/sdk/openadsdk/ioy/fpp;
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->rz:Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    return-object v0
.end method

.method kgy()I
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->rz:Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result v0

    return v0
.end method

.method kgy(Lcom/bytedance/sdk/openadsdk/ioy/kgy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/bytedance/sdk/openadsdk/ioy/sx;
        }
    .end annotation

    .line 537
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->ahm:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;

    .line 538
    invoke-static {v1, p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;Lcom/bytedance/sdk/openadsdk/ioy/kgy;)V

    goto :goto_0

    :cond_0
    return-void
.end method
