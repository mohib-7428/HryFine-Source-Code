.class Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "SportDataLineListConverter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/List<",
        "Lcom/lhzl/sportmodule/database/converter/bean/SportPathLineBean;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;


# direct methods
.method constructor <init>(Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter$1;->this$0:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
