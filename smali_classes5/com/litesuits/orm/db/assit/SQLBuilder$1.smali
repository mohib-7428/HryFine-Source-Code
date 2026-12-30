.class final Lcom/litesuits/orm/db/assit/SQLBuilder$1;
.super Ljava/lang/Object;
.source "SQLBuilder.java"

# interfaces
.implements Lcom/litesuits/orm/db/assit/CollSpliter$Spliter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/litesuits/orm/db/assit/SQLBuilder;->buildMappingToManySql(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/litesuits/orm/db/assit/CollSpliter$Spliter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$key1:Ljava/lang/Object;

.field final synthetic val$sqlList:Ljava/util/ArrayList;

.field final synthetic val$table1:Lcom/litesuits/orm/db/model/EntityTable;

.field final synthetic val$table2:Lcom/litesuits/orm/db/model/EntityTable;


# direct methods
.method constructor <init>(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/ArrayList;)V
    .locals 0

    .line 782
    iput-object p1, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$key1:Ljava/lang/Object;

    iput-object p2, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$table1:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p3, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    iput-object p4, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$sqlList:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public oneSplit(Ljava/util/ArrayList;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "TT;>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 785
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$key1:Ljava/lang/Object;

    iget-object v1, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$table1:Lcom/litesuits/orm/db/model/EntityTable;

    iget-object v2, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$table2:Lcom/litesuits/orm/db/model/EntityTable;

    invoke-static {v0, v1, v2, p1}, Lcom/litesuits/orm/db/assit/SQLBuilder;->access$000(Ljava/lang/Object;Lcom/litesuits/orm/db/model/EntityTable;Lcom/litesuits/orm/db/model/EntityTable;Ljava/util/Collection;)Lcom/litesuits/orm/db/assit/SQLStatement;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 787
    iget-object v0, p0, Lcom/litesuits/orm/db/assit/SQLBuilder$1;->val$sqlList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
