.class Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;
.super Ljava/lang/Object;
.source "PowerManagerUtil.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lhzl/sportmodule/utils/PowerManagerUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InnerThreadFactory"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;


# direct methods
.method private constructor <init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;->this$0:Lcom/lhzl/sportmodule/utils/PowerManagerUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;Lcom/lhzl/sportmodule/utils/PowerManagerUtil$1;)V
    .locals 0

    .line 119
    invoke-direct {p0, p1}, Lcom/lhzl/sportmodule/utils/PowerManagerUtil$InnerThreadFactory;-><init>(Lcom/lhzl/sportmodule/utils/PowerManagerUtil;)V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 1

    .line 123
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    return-object v0
.end method
