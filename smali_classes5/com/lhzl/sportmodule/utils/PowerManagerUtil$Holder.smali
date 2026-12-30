.class Lcom/lhzl/sportmodule/utils/PowerManagerUtil$Holder;
.super Ljava/lang/Object;
.source "PowerManagerUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/utils/PowerManagerUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field public static instance:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-direct {v0}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil;-><init>()V

    sput-object v0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$Holder;->instance:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
