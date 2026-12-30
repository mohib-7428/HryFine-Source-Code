.class public final Lcom/ironsource/t2$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/v2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/t2;->a(Lcom/ironsource/E;Lcom/ironsource/Sg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/t2;

.field final synthetic b:Lcom/ironsource/E;

.field final synthetic c:Lcom/ironsource/Sg;


# direct methods
.method public static synthetic $r8$lambda$V-f6OP8APA9KEp8E5nW9ZDxuuN8(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/ironsource/t2$a;->a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xisw-D9_8kyMMUJCLF5KFRrJ7XU(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V
    .locals 0

    invoke-static/range {p0 .. p14}, Lcom/ironsource/t2$a;->a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V

    return-void
.end method

.method constructor <init>(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/t2$a;->a:Lcom/ironsource/t2;

    iput-object p2, p0, Lcom/ironsource/t2$a;->b:Lcom/ironsource/E;

    iput-object p3, p0, Lcom/ironsource/t2$a;->c:Lcom/ironsource/Sg;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V
    .locals 1

    const/4 v0, 0x0

    .line 5
    invoke-static {p0, v0}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;Lcom/ironsource/v2;)V

    .line 6
    invoke-static/range {p0 .. p9}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V
    .locals 1

    const/4 v0, 0x0

    .line 2
    invoke-static {p0, v0}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;Lcom/ironsource/v2;)V

    .line 3
    invoke-static/range {p0 .. p14}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/String;)V
    .locals 1

    const-string v0, "errorReason"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iget-object v0, p0, Lcom/ironsource/t2$a;->c:Lcom/ironsource/Sg;

    invoke-interface {v0, p1, p2}, Lcom/ironsource/Sg;->a(ILjava/lang/String;)V

    return-void
.end method

.method public a(ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V
    .locals 14

    move-object v0, p0

    const-string v1, "auctionFallback"

    move-object/from16 v9, p4

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget-object v1, v0, Lcom/ironsource/t2$a;->a:Lcom/ironsource/t2;

    invoke-static {v1}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;)Lcom/ironsource/U0;

    move-result-object v1

    iget-object v3, v0, Lcom/ironsource/t2$a;->a:Lcom/ironsource/t2;

    iget-object v4, v0, Lcom/ironsource/t2$a;->b:Lcom/ironsource/E;

    iget-object v5, v0, Lcom/ironsource/t2$a;->c:Lcom/ironsource/Sg;

    new-instance v13, Lcom/ironsource/t2$a$$ExternalSyntheticLambda1;

    move-object v2, v13

    move v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    move-wide/from16 v10, p5

    move-object/from16 v12, p7

    invoke-direct/range {v2 .. v12}, Lcom/ironsource/t2$a$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;ILjava/lang/String;ILjava/lang/String;JLcom/ironsource/B;)V

    invoke-virtual {v1, v13}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ironsource/q2;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/I;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/ironsource/q2;",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "IJI",
            "Ljava/lang/String;",
            "Lcom/ironsource/B;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "newWaterfall"

    move-object/from16 v6, p1

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "adInstancePayloads"

    move-object/from16 v7, p2

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "auctionId"

    move-object/from16 v8, p3

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v1, v0, Lcom/ironsource/t2$a;->a:Lcom/ironsource/t2;

    invoke-static {v1}, Lcom/ironsource/t2;->a(Lcom/ironsource/t2;)Lcom/ironsource/U0;

    move-result-object v1

    iget-object v3, v0, Lcom/ironsource/t2$a;->a:Lcom/ironsource/t2;

    iget-object v4, v0, Lcom/ironsource/t2$a;->b:Lcom/ironsource/E;

    iget-object v5, v0, Lcom/ironsource/t2$a;->c:Lcom/ironsource/Sg;

    new-instance v15, Lcom/ironsource/t2$a$$ExternalSyntheticLambda0;

    move-object v2, v15

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move/from16 v12, p7

    move-wide/from16 v13, p8

    move-object v0, v15

    move/from16 v15, p10

    move-object/from16 v16, p11

    move-object/from16 v17, p12

    invoke-direct/range {v2 .. v17}, Lcom/ironsource/t2$a$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/t2;Lcom/ironsource/E;Lcom/ironsource/Sg;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Lcom/ironsource/q2;Lorg/json/JSONObject;Lorg/json/JSONObject;IJILjava/lang/String;Lcom/ironsource/B;)V

    invoke-virtual {v1, v0}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method
