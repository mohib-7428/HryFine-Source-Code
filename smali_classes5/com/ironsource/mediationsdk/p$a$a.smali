.class Lcom/ironsource/mediationsdk/p$a$a;
.super Lcom/ironsource/environment/thread/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/mediationsdk/p$a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/Boolean;

.field final synthetic c:Ljava/lang/Boolean;

.field final synthetic d:Lcom/ironsource/mediationsdk/p$a;


# direct methods
.method constructor <init>(Lcom/ironsource/mediationsdk/p$a;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iput-object p2, p0, Lcom/ironsource/mediationsdk/p$a$a;->b:Ljava/lang/Boolean;

    iput-object p3, p0, Lcom/ironsource/mediationsdk/p$a$a;->c:Ljava/lang/Boolean;

    invoke-direct {p0}, Lcom/ironsource/environment/thread/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 10

    .line 1
    new-instance v0, Lcom/ironsource/Tf;

    invoke-direct {v0}, Lcom/ironsource/Tf;-><init>()V

    .line 2
    iget-object v1, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iget-object v2, v1, Lcom/ironsource/mediationsdk/p$a;->b:Landroid/content/Context;

    iget-object v1, v1, Lcom/ironsource/mediationsdk/p$a;->c:Lcom/ironsource/mediationsdk/p;

    .line 4
    invoke-virtual {v1}, Lcom/ironsource/mediationsdk/p;->h()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iget-object v1, v1, Lcom/ironsource/mediationsdk/p$a;->c:Lcom/ironsource/mediationsdk/p;

    invoke-static {v1}, Lcom/ironsource/mediationsdk/p;->-$$Nest$fgetl(Lcom/ironsource/mediationsdk/p;)Lcom/ironsource/af;

    move-result-object v1

    .line 5
    invoke-virtual {v1}, Lcom/ironsource/af;->j()Lorg/json/JSONObject;

    move-result-object v4

    .line 6
    invoke-static {}, Lcom/unity3d/mediation/LevelPlay;->getSdkVersion()Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iget-object v1, v1, Lcom/ironsource/mediationsdk/p$a;->c:Lcom/ironsource/mediationsdk/p;

    invoke-static {v1}, Lcom/ironsource/mediationsdk/p;->-$$Nest$fgetl(Lcom/ironsource/mediationsdk/p;)Lcom/ironsource/af;

    move-result-object v1

    .line 8
    invoke-virtual {v1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v1

    .line 9
    invoke-virtual {v1}, Lcom/ironsource/M3;->g()Lcom/ironsource/fg;

    move-result-object v1

    .line 10
    invoke-virtual {v1}, Lcom/ironsource/fg;->b()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/ironsource/mediationsdk/p$a$a;->b:Ljava/lang/Boolean;

    iget-object v8, p0, Lcom/ironsource/mediationsdk/p$a$a;->c:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iget-object v1, v1, Lcom/ironsource/mediationsdk/p$a;->c:Lcom/ironsource/mediationsdk/p;

    invoke-static {v1}, Lcom/ironsource/mediationsdk/p;->-$$Nest$fgetJ(Lcom/ironsource/mediationsdk/p;)Z

    move-result v9

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v9

    .line 11
    invoke-virtual/range {v0 .. v8}, Lcom/ironsource/Tf;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Z)V

    .line 23
    iget-object v0, p0, Lcom/ironsource/mediationsdk/p$a$a;->d:Lcom/ironsource/mediationsdk/p$a;

    iget-object v0, v0, Lcom/ironsource/mediationsdk/p$a;->c:Lcom/ironsource/mediationsdk/p;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ironsource/mediationsdk/p;->-$$Nest$fputV(Lcom/ironsource/mediationsdk/p;Z)V

    .line 24
    sget-object v0, Lcom/ironsource/Sf;->a:Lcom/ironsource/Sf;

    invoke-virtual {v0}, Lcom/ironsource/Sf;->c()V

    return-void
.end method
