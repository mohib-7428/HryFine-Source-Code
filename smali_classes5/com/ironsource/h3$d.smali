.class Lcom/ironsource/h3$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/h3;->A()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/h3;


# direct methods
.method constructor <init>(Lcom/ironsource/h3;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/h3$d;->a:Lcom/ironsource/h3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/h3$d;->a:Lcom/ironsource/h3;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, v0, Lcom/ironsource/h3;->g:Lorg/json/JSONObject;

    .line 4
    iget-object v0, p0, Lcom/ironsource/h3$d;->a:Lcom/ironsource/h3;

    iget-object v0, v0, Lcom/ironsource/h3;->s:Lcom/ironsource/F0;

    iget-object v0, v0, Lcom/ironsource/F0;->h:Lcom/ironsource/T1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ironsource/T1;->a(Ljava/lang/Double;)V

    .line 7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 12
    iget-object v4, p0, Lcom/ironsource/h3$d;->a:Lcom/ironsource/h3;

    invoke-static {v4, v0, v1, v2, v3}, Lcom/ironsource/h3;->-$$Nest$mb(Lcom/ironsource/h3;Ljava/util/Map;Ljava/util/List;Ljava/lang/StringBuilder;Ljava/util/List;)V

    .line 15
    iget-object v4, p0, Lcom/ironsource/h3$d;->a:Lcom/ironsource/h3;

    invoke-static {v4, v0, v1, v2, v3}, Lcom/ironsource/h3;->-$$Nest$ma(Lcom/ironsource/h3;Ljava/util/Map;Ljava/util/List;Ljava/lang/StringBuilder;Ljava/util/List;)V

    return-void
.end method
