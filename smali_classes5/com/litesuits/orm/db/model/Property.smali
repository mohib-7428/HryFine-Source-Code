.class public Lcom/litesuits/orm/db/model/Property;
.super Ljava/lang/Object;
.source "Property.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x15695832d07e26deL


# instance fields
.field public classType:I

.field public column:Ljava/lang/String;

.field public field:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/reflect/Field;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    .line 25
    iput-object p1, p0, Lcom/litesuits/orm/db/model/Property;->column:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    .line 28
    invoke-static {p2}, Lcom/litesuits/orm/db/utils/DataUtil;->getFieldClassType(Ljava/lang/reflect/Field;)I

    move-result p1

    iput p1, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/reflect/Field;I)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    .line 33
    iput-object p1, p0, Lcom/litesuits/orm/db/model/Property;->column:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    if-gtz p3, :cond_0

    .line 36
    invoke-static {p2}, Lcom/litesuits/orm/db/utils/DataUtil;->getFieldClassType(Ljava/lang/reflect/Field;)I

    move-result p1

    iput p1, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    .line 38
    :cond_0
    iput p3, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Property{column=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/litesuits/orm/db/model/Property;->column:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', field="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/litesuits/orm/db/model/Property;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/litesuits/orm/db/model/Property;->classType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
