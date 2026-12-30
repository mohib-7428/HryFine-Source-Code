.class public final Lme/panpf/sketch/util/DiskLruCache$Snapshot;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Snapshot"
.end annotation


# instance fields
.field private final ins:[Ljava/io/InputStream;

.field private final key:Ljava/lang/String;

.field private final sequenceNumber:J

.field final synthetic this$0:Lme/panpf/sketch/util/DiskLruCache;


# direct methods
.method private constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;)V
    .locals 0

    .line 798
    iput-object p1, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 799
    iput-object p2, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->key:Ljava/lang/String;

    .line 800
    iput-wide p3, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->sequenceNumber:J

    .line 801
    iput-object p5, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;Lme/panpf/sketch/util/DiskLruCache$1;)V
    .locals 0

    .line 793
    invoke-direct/range {p0 .. p5}, Lme/panpf/sketch/util/DiskLruCache$Snapshot;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 829
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 830
    invoke-static {v3}, Lme/panpf/sketch/util/DiskLruCache;->closeQuietly(Ljava/io/Closeable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public edit()Lme/panpf/sketch/util/DiskLruCache$Editor;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 810
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->this$0:Lme/panpf/sketch/util/DiskLruCache;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->key:Ljava/lang/String;

    iget-wide v2, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->sequenceNumber:J

    invoke-static {v0, v1, v2, v3}, Lme/panpf/sketch/util/DiskLruCache;->access$1600(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream(I)Ljava/io/InputStream;
    .locals 1

    .line 817
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 824
    invoke-virtual {p0, p1}, Lme/panpf/sketch/util/DiskLruCache$Snapshot;->getInputStream(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/util/DiskLruCache;->access$1700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
