.class Lcom/litesuits/orm/LiteOrm$2;
.super Ljava/lang/Object;
.source "LiteOrm.java"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/LiteOrm;->deleteDatabase(Ljava/io/File;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/litesuits/orm/LiteOrm;

.field final synthetic val$prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/litesuits/orm/LiteOrm;Ljava/lang/String;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/litesuits/orm/LiteOrm$2;->this$0:Lcom/litesuits/orm/LiteOrm;

    iput-object p2, p0, Lcom/litesuits/orm/LiteOrm$2;->val$prefix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 1

    .line 364
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/litesuits/orm/LiteOrm$2;->val$prefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
