.class public final Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SimpleSnapshot"
.end annotation


# instance fields
.field private final cleanFiles:[Ljava/io/File;

.field private final diskLruCache:Lme/panpf/sketch/util/DiskLruCache;

.field private final key:Ljava/lang/String;

.field private final sequenceNumber:J

.field final synthetic this$0:Lme/panpf/sketch/util/DiskLruCache;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/File;Lme/panpf/sketch/util/DiskLruCache;)V
    .locals 0

    .line 844
    iput-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 845
    iput-object p2, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->key:Ljava/lang/String;

    .line 846
    iput-wide p3, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->sequenceNumber:J

    .line 847
    iput-object p5, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->cleanFiles:[Ljava/io/File;

    .line 848
    iput-object p6, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->diskLruCache:Lme/panpf/sketch/util/DiskLruCache;

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/File;Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$1;)V
    .locals 0

    .line 838
    invoke-direct/range {p0 .. p6}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/File;Lme/panpf/sketch/util/DiskLruCache;)V

    return-void
.end method


# virtual methods
.method public edit()Lme/panpf/sketch/util/DiskLruCache$Editor;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 857
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->key:Ljava/lang/String;

    iget-wide v2, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->sequenceNumber:J

    invoke-static {v0, v1, v2, v3}, Lme/panpf/sketch/util/DiskLruCache;->access$1600(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v0

    return-object v0
.end method

.method public getDiskLruCache()Lme/panpf/sketch/util/DiskLruCache;
    .locals 1

    .line 886
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->diskLruCache:Lme/panpf/sketch/util/DiskLruCache;

    return-object v0
.end method

.method public getFile(I)Ljava/io/File;
    .locals 1

    .line 878
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->cleanFiles:[Ljava/io/File;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 882
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 871
    invoke-virtual {p0, p1}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->newInputStream(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/util/DiskLruCache;->access$1700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public newInputStream(I)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 864
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;->cleanFiles:[Ljava/io/File;

    aget-object p1, v1, p1

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method
