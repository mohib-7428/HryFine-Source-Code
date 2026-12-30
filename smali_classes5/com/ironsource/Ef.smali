.class Lcom/ironsource/Ef;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/os/Handler;

.field private final b:Lcom/ironsource/b5;


# direct methods
.method constructor <init>(Lcom/ironsource/b5;Landroid/os/Handler;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Ef;->a:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method a()Landroid/os/Message;
    .locals 1

    .line 2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    return-object v0
.end method

.method a(Lcom/ironsource/b5;Ljava/lang/String;J)Lcom/ironsource/Y5;
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/Y5;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/ironsource/Y5;-><init>(Lcom/ironsource/b5;Ljava/lang/String;J)V

    return-object v0
.end method

.method a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 3
    invoke-static {p1}, Lcom/ironsource/sdk/utils/IronSourceStorageUtils;->makeDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public run()V
    .locals 10

    .line 1
    new-instance v1, Lcom/ironsource/y8;

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/b5;->b()Lcom/ironsource/y8;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    invoke-virtual {v2}, Lcom/ironsource/b5;->b()Lcom/ironsource/y8;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/ironsource/y8;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-virtual {p0}, Lcom/ironsource/Ef;->a()Landroid/os/Message;

    move-result-object v7

    .line 6
    iput-object v1, v7, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 7
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ironsource/Ef;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_0

    const/16 v0, 0x3fc

    .line 11
    iput v0, v7, Landroid/os/Message;->what:I

    .line 12
    iget-object v0, p0, Lcom/ironsource/Ef;->a:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 17
    :cond_0
    new-instance v9, Lcom/ironsource/b5;

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 20
    invoke-virtual {v0}, Lcom/ironsource/b5;->e()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 21
    invoke-virtual {v0}, Lcom/ironsource/b5;->a()I

    move-result v3

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 22
    invoke-virtual {v0}, Lcom/ironsource/b5;->c()I

    move-result v4

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 23
    invoke-virtual {v0}, Lcom/ironsource/b5;->f()Z

    move-result v5

    iget-object v0, p0, Lcom/ironsource/Ef;->b:Lcom/ironsource/b5;

    .line 24
    invoke-virtual {v0}, Lcom/ironsource/b5;->d()Ljava/lang/String;

    move-result-object v6

    move-object v0, v9

    invoke-direct/range {v0 .. v6}, Lcom/ironsource/b5;-><init>(Lcom/ironsource/y8;Ljava/lang/String;IIZLjava/lang/String;)V

    const-wide/16 v0, 0x3

    .line 27
    invoke-virtual {p0, v9, v8, v0, v1}, Lcom/ironsource/Ef;->a(Lcom/ironsource/b5;Ljava/lang/String;J)Lcom/ironsource/Y5;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Lcom/ironsource/Y5;->a()Lcom/ironsource/c5;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Lcom/ironsource/c5;->b()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_1

    const/16 v0, 0x3f8

    goto :goto_0

    .line 33
    :cond_1
    invoke-virtual {v0}, Lcom/ironsource/c5;->b()I

    move-result v0

    :goto_0
    iput v0, v7, Landroid/os/Message;->what:I

    .line 35
    iget-object v0, p0, Lcom/ironsource/Ef;->a:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
