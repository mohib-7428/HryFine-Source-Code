.class Lcom/ironsource/W5$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Sc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/W5;->a(Lcom/ironsource/y8;Ljava/lang/String;IILcom/ironsource/Sc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/Sc;

.field final synthetic b:Lcom/ironsource/W5;


# direct methods
.method constructor <init>(Lcom/ironsource/W5;Lcom/ironsource/Sc;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/ironsource/W5$a;->b:Lcom/ironsource/W5;

    iput-object p2, p0, Lcom/ironsource/W5$a;->a:Lcom/ironsource/Sc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/y8;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/W5$a;->a:Lcom/ironsource/Sc;

    invoke-interface {v0, p1}, Lcom/ironsource/Sc;->a(Lcom/ironsource/y8;)V

    .line 3
    :try_start_0
    new-instance v0, Lcom/ironsource/W5$a$a;

    invoke-direct {v0, p0}, Lcom/ironsource/W5$a$a;-><init>(Lcom/ironsource/W5$a;)V

    .line 9
    iget-object v1, p0, Lcom/ironsource/W5$a;->b:Lcom/ironsource/W5;

    invoke-static {v1}, Lcom/ironsource/W5;->-$$Nest$fgetd(Lcom/ironsource/W5;)Lcom/ironsource/Rb;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Lcom/ironsource/Rb;->a(Ljava/lang/String;Lorg/json/JSONObject;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 11
    invoke-static {}, Lcom/ironsource/m4;->d()Lcom/ironsource/m4;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/m4;->a(Ljava/lang/Throwable;)V

    .line 12
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->error(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public a(Lcom/ironsource/y8;Lcom/ironsource/p8;)V
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/ironsource/W5$a;->a:Lcom/ironsource/Sc;

    invoke-interface {v0, p1, p2}, Lcom/ironsource/Sc;->a(Lcom/ironsource/y8;Lcom/ironsource/p8;)V

    return-void
.end method
