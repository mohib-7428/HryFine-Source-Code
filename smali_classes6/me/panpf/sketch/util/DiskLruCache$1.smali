.class Lme/panpf/sketch/util/DiskLruCache$1;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lme/panpf/sketch/util/DiskLruCache;


# direct methods
.method constructor <init>(Lme/panpf/sketch/util/DiskLruCache;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lme/panpf/sketch/util/DiskLruCache$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 272
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    monitor-enter v0

    .line 273
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache;->access$000(Lme/panpf/sketch/util/DiskLruCache;)Ljava/io/Writer;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 274
    monitor-exit v0

    return-object v2

    .line 276
    :cond_0
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache;->access$100(Lme/panpf/sketch/util/DiskLruCache;)V

    .line 277
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache;->access$200(Lme/panpf/sketch/util/DiskLruCache;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 278
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache;->access$300(Lme/panpf/sketch/util/DiskLruCache;)V

    .line 279
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$1;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lme/panpf/sketch/util/DiskLruCache;->access$402(Lme/panpf/sketch/util/DiskLruCache;I)I

    .line 281
    :cond_1
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
