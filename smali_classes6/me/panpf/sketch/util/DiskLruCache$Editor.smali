.class public final Lme/panpf/sketch/util/DiskLruCache$Editor;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Editor"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;
    }
.end annotation


# instance fields
.field private final entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

.field private hasErrors:Z

.field final synthetic this$0:Lme/panpf/sketch/util/DiskLruCache;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Entry;)V
    .locals 0

    .line 897
    iput-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 898
    iput-object p2, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$1;)V
    .locals 0

    .line 893
    invoke-direct {p0, p1, p2}, Lme/panpf/sketch/util/DiskLruCache$Editor;-><init>(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Entry;)V

    return-void
.end method

.method static synthetic access$1500(Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Entry;
    .locals 0

    .line 893
    iget-object p0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    return-object p0
.end method

.method static synthetic access$2102(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)Z
    .locals 0

    .line 893
    iput-boolean p1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->hasErrors:Z

    return p1
.end method


# virtual methods
.method public abort()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation

    .line 973
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lme/panpf/sketch/util/DiskLruCache;->access$2000(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V

    return-void
.end method

.method public commit()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation

    .line 960
    iget-boolean v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->hasErrors:Z

    if-eqz v0, :cond_0

    .line 961
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lme/panpf/sketch/util/DiskLruCache;->access$2000(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V

    .line 962
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache;->remove(Ljava/lang/String;)Z

    goto :goto_0

    .line 964
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lme/panpf/sketch/util/DiskLruCache;->access$2000(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V

    :goto_0
    return-void
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 922
    invoke-virtual {p0, p1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->newInputStream(I)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 923
    invoke-static {p1}, Lme/panpf/sketch/util/DiskLruCache;->access$1700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public newInputStream(I)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 906
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    monitor-enter v0

    .line 907
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v1

    if-ne v1, p0, :cond_1

    .line 910
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 911
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    .line 913
    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-virtual {v2, p1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    monitor-exit v0

    return-object v1

    .line 908
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 914
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public newOutputStream(I)Ljava/io/OutputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 934
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    monitor-enter v0

    .line 935
    :try_start_0
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v1

    if-ne v1, p0, :cond_0

    .line 938
    new-instance v1, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lme/panpf/sketch/util/DiskLruCache$Editor;->entry:Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-virtual {v3, p1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-direct {v1, p0, v2, p1}, Lme/panpf/sketch/util/DiskLruCache$Editor$FaultHidingOutputStream;-><init>(Lme/panpf/sketch/util/DiskLruCache$Editor;Ljava/io/OutputStream;Lme/panpf/sketch/util/DiskLruCache$1;)V

    monitor-exit v0

    return-object v1

    .line 936
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 939
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public set(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 948
    :try_start_0
    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p0, p1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->newOutputStream(I)Ljava/io/OutputStream;

    move-result-object p1

    invoke-static {}, Lme/panpf/sketch/util/DiskLruCache;->access$1900()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 949
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 951
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method
