.class public final Lcom/ironsource/g4$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/g4;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ironsource/g4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private final a:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/ironsource/g4$a;->a:Z

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    new-instance v0, Lcom/ironsource/q8;

    invoke-direct {v0}, Lcom/ironsource/q8;-><init>()V

    iget-boolean v1, p0, Lcom/ironsource/g4$a;->a:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "generalmessage"

    invoke-virtual {v0, v2, v1}, Lcom/ironsource/q8;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/ironsource/q8;

    move-result-object v0

    .line 3
    sget-object v1, Lcom/ironsource/ne;->x:Lcom/ironsource/ne$a;

    invoke-virtual {v0}, Lcom/ironsource/q8;->a()Ljava/util/HashMap;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ironsource/v8;->a(Lcom/ironsource/ne$a;Ljava/util/Map;)V

    return-void
.end method
