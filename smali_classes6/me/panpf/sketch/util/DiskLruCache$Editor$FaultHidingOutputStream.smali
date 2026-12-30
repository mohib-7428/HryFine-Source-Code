.class Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;
.super Ljava/io/FilterOutputStream;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/DiskLruCache$Editor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FaultHidingOutputStream"
.end annotation


# instance fields
.field final synthetic this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/util/DiskLruCache$Editor;Ljava/io/OutputStream;)V
    .locals 0

    .line 977
    iput-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;

    .line 978
    invoke-direct {p0, p2}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/util/DiskLruCache$Editor;Ljava/io/OutputStream;Lme/panpf/sketch/util/DiskLruCache$1;)V
    .locals 0

    .line 976
    invoke-direct {p0, p1, p2}, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;-><init>(Lme/panpf/sketch/util/DiskLruCache$Editor;Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 1002
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1004
    :catch_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->access$2102(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)Z

    :goto_0
    return-void
.end method

.method public flush()V
    .locals 2

    .line 1011
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1013
    :catch_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->access$2102(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)Z

    :goto_0
    return-void
.end method

.method public write(I)V
    .locals 1

    .line 984
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 986
    :catch_0
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lme/panpf/sketch/util/DiskLruCache$Editor;->access$2102(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)Z

    :goto_0
    return-void
.end method

.method public write([BII)V
    .locals 1

    .line 993
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 995
    :catch_0
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;->this$1:Lme/panpf/sketch/util/DiskLruCache$Editor;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lme/panpf/sketch/util/DiskLruCache$Editor;->access$2102(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)Z

    :goto_0
    return-void
.end method
