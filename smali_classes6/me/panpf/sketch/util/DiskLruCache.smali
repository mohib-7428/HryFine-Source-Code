.class public final Lme/panpf/sketch/util/DiskLruCache;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/util/DiskLruCache$ClosedException;,
        Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;,
        Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
        Lme/panpf/sketch/util/DiskLruCache$Entry;,
        Lme/panpf/sketch/util/DiskLruCache$Editor;,
        Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;,
        Lme/panpf/sketch/util/DiskLruCache$Snapshot;
    }
.end annotation


# static fields
.field static final ANY_SEQUENCE_NUMBER:J = -0x1L

.field private static final CLEAN:Ljava/lang/String; = "CLEAN"

.field private static final DIRTY:Ljava/lang/String; = "DIRTY"

.field private static final IO_BUFFER_SIZE:I = 0x2000

.field public static final JOURNAL_FILE:Ljava/lang/String; = "journal"

.field static final JOURNAL_FILE_TMP:Ljava/lang/String; = "journal.tmp"

.field static final MAGIC:Ljava/lang/String; = "libcore.io.DiskLruCache"

.field private static final READ:Ljava/lang/String; = "READ"

.field private static final REMOVE:Ljava/lang/String; = "REMOVE"

.field private static final UTF_8:Ljava/nio/charset/Charset;

.field static final VERSION_1:Ljava/lang/String; = "1"


# instance fields
.field private final appVersion:I

.field private final cleanupCallable:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private final directory:Ljava/io/File;

.field private final executorService:Ljava/util/concurrent/ExecutorService;

.field private final journalFile:Ljava/io/File;

.field private final journalFileTmp:Ljava/io/File;

.field private journalWriter:Ljava/io/Writer;

.field private final lruEntries:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lme/panpf/sketch/util/DiskLruCache$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final maxSize:J

.field private nextSequenceNumber:J

.field private redundantOpCount:I

.field private size:J

.field private final valueCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 107
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/util/DiskLruCache;->UTF_8:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>(Ljava/io/File;IIJ)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v2, 0x0

    .line 156
    iput-wide v2, v0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    .line 158
    new-instance v4, Ljava/util/LinkedHashMap;

    const/high16 v5, 0x3f400000    # 0.75f

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct {v4, v7, v5, v6}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v4, v0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    .line 167
    iput-wide v2, v0, Lme/panpf/sketch/util/DiskLruCache;->nextSequenceNumber:J

    .line 267
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v13, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v14, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v14}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-wide/16 v11, 0x3c

    move-object v8, v2

    invoke-direct/range {v8 .. v14}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v2, v0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 269
    new-instance v2, Lme/panpf/sketch/util/DiskLruCache$1;

    invoke-direct {v2, p0}, Lme/panpf/sketch/util/DiskLruCache$1;-><init>(Lme/panpf/sketch/util/DiskLruCache;)V

    iput-object v2, v0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    .line 287
    iput-object v1, v0, Lme/panpf/sketch/util/DiskLruCache;->directory:Ljava/io/File;

    move/from16 v2, p2

    .line 288
    iput v2, v0, Lme/panpf/sketch/util/DiskLruCache;->appVersion:I

    .line 289
    new-instance v2, Ljava/io/File;

    const-string v3, "journal"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, v0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    .line 290
    new-instance v2, Ljava/io/File;

    const-string v3, "journal.tmp"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, v0, Lme/panpf/sketch/util/DiskLruCache;->journalFileTmp:Ljava/io/File;

    move/from16 v1, p3

    .line 291
    iput v1, v0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    move-wide/from16 v1, p4

    .line 292
    iput-wide v1, v0, Lme/panpf/sketch/util/DiskLruCache;->maxSize:J

    return-void
.end method

.method static synthetic access$000(Lme/panpf/sketch/util/DiskLruCache;)Ljava/io/Writer;
    .locals 0

    .line 96
    iget-object p0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    return-object p0
.end method

.method static synthetic access$100(Lme/panpf/sketch/util/DiskLruCache;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->trimToSize()V

    return-void
.end method

.method static synthetic access$1600(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 96
    invoke-direct {p0, p1, p2, p3}, Lme/panpf/sketch/util/DiskLruCache;->edit(Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-static {p0}, Lme/panpf/sketch/util/DiskLruCache;->inputStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900()Ljava/nio/charset/Charset;
    .locals 1

    .line 96
    sget-object v0, Lme/panpf/sketch/util/DiskLruCache;->UTF_8:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method static synthetic access$200(Lme/panpf/sketch/util/DiskLruCache;)Z
    .locals 0

    .line 96
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation

    .line 96
    invoke-direct {p0, p1, p2}, Lme/panpf/sketch/util/DiskLruCache;->completeEdit(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V

    return-void
.end method

.method static synthetic access$2200(Lme/panpf/sketch/util/DiskLruCache;)I
    .locals 0

    .line 96
    iget p0, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    return p0
.end method

.method static synthetic access$2300(Lme/panpf/sketch/util/DiskLruCache;)Ljava/io/File;
    .locals 0

    .line 96
    iget-object p0, p0, Lme/panpf/sketch/util/DiskLruCache;->directory:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$300(Lme/panpf/sketch/util/DiskLruCache;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->rebuildJournal()V

    return-void
.end method

.method static synthetic access$402(Lme/panpf/sketch/util/DiskLruCache;I)I
    .locals 0

    .line 96
    iput p1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    return p1
.end method

.method private checkNotClosed()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 720
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    if-eqz v0, :cond_0

    return-void

    .line 721
    :cond_0
    new-instance v0, Lme/panpf/sketch/util/DiskLruCache$ClosedException;

    const-string v1, "cache is closed"

    invoke-direct {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static closeQuietly(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 236
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 238
    throw p0

    :catch_1
    :cond_0
    :goto_0
    return-void
.end method

.method private declared-synchronized completeEdit(Lme/panpf/sketch/util/DiskLruCache$Editor;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;,
            Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;
        }
    .end annotation

    monitor-enter p0

    .line 617
    :try_start_0
    invoke-static {p1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->access$1500(Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Entry;

    move-result-object v0

    .line 618
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v1

    if-ne v1, p1, :cond_9

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 623
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result v2

    if-nez v2, :cond_1

    move v2, v1

    .line 624
    :goto_0
    iget v3, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v2, v3, :cond_1

    .line 625
    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 626
    :cond_0
    invoke-virtual {p1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->abort()V

    .line 627
    new-instance p1, Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "edit didn\'t create file "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 632
    :cond_1
    :goto_1
    iget p1, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v1, p1, :cond_4

    .line 633
    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;

    move-result-object p1

    if-eqz p2, :cond_2

    .line 635
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 636
    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object v2

    .line 637
    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 638
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1000(Lme/panpf/sketch/util/DiskLruCache$Entry;)[J

    move-result-object p1

    aget-wide v3, p1, v1

    .line 639
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 640
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1000(Lme/panpf/sketch/util/DiskLruCache$Entry;)[J

    move-result-object p1

    aput-wide v5, p1, v1

    .line 641
    iget-wide v7, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    sub-long/2addr v7, v3

    add-long/2addr v7, v5

    iput-wide v7, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    goto :goto_2

    .line 644
    :cond_2
    invoke-static {p1}, Lme/panpf/sketch/util/DiskLruCache;->deleteIfExists(Ljava/io/File;)V

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 648
    :cond_4
    iget p1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    iput p1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    const/4 p1, 0x0

    .line 649
    invoke-static {v0, p1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$702(Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    .line 650
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result p1

    or-int/2addr p1, p2

    const/16 v2, 0xa

    if-eqz p1, :cond_5

    .line 651
    invoke-static {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$602(Lme/panpf/sketch/util/DiskLruCache$Entry;Z)Z

    .line 652
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLEAN "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getLengths()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 653
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    if-eqz p2, :cond_6

    .line 655
    iget-wide p1, p0, Lme/panpf/sketch/util/DiskLruCache;->nextSequenceNumber:J

    const-wide/16 v1, 0x1

    add-long/2addr v1, p1

    iput-wide v1, p0, Lme/panpf/sketch/util/DiskLruCache;->nextSequenceNumber:J

    invoke-static {v0, p1, p2}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1202(Lme/panpf/sketch/util/DiskLruCache$Entry;J)J

    goto :goto_3

    .line 658
    :cond_5
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "REMOVE "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 660
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    .line 663
    :cond_6
    :goto_3
    iget-wide p1, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    iget-wide v0, p0, Lme/panpf/sketch/util/DiskLruCache;->maxSize:J

    cmp-long p1, p1, v0

    if-gtz p1, :cond_7

    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 664
    :cond_7
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    iget-object p2, p0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 666
    :cond_8
    monitor-exit p0

    return-void

    .line 619
    :cond_9
    :try_start_1
    new-instance p1, Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;

    invoke-direct {p1}, Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private static copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;II)[TT;"
        }
    .end annotation

    .line 172
    array-length v0, p0

    if-gt p1, p2, :cond_1

    if-ltz p1, :cond_0

    if-gt p1, v0, :cond_0

    sub-int/2addr p2, p1

    sub-int/2addr v0, p1

    .line 180
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 182
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/Object;

    check-cast p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 183
    invoke-static {p0, p1, p2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2

    .line 177
    :cond_0
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0

    .line 174
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static deleteContents(Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 253
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 254
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 255
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->deleteContents(Ljava/io/File;)V

    .line 257
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_2

    .line 259
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "DiskLruCache"

    const-string v4, "failed to delete file: %s"

    invoke-static {v3, v4, v2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static deleteIfExists(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 461
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private declared-synchronized edit(Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    const-string v0, "DIRTY "

    monitor-enter p0

    .line 569
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 570
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DiskLruCache;->validateKey(Ljava/lang/String;)V

    .line 571
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/util/DiskLruCache$Entry;

    const-wide/16 v2, -0x1

    cmp-long v2, p2, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    if-eqz v1, :cond_0

    .line 573
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1200(Lme/panpf/sketch/util/DiskLruCache$Entry;)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long p2, v4, p2

    if-eqz p2, :cond_1

    .line 574
    :cond_0
    monitor-exit p0

    return-object v3

    :cond_1
    if-nez v1, :cond_2

    .line 577
    :try_start_1
    new-instance v1, Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-direct {v1, p0, p1, v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;Lme/panpf/sketch/util/DiskLruCache$1;)V

    .line 578
    iget-object p2, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {p2, p1, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 579
    :cond_2
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_3

    .line 580
    monitor-exit p0

    return-object v3

    .line 583
    :cond_3
    :goto_0
    :try_start_2
    new-instance p2, Lme/panpf/sketch/util/DiskLruCache$Editor;

    invoke-direct {p2, p0, v1, v3}, Lme/panpf/sketch/util/DiskLruCache$Editor;-><init>(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$1;)V

    .line 584
    invoke-static {v1, p2}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$702(Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    .line 587
    iget-object p3, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 588
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 589
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private static inputStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 787
    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Lme/panpf/sketch/util/DiskLruCache;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache;->readFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private journalRebuildRequired()Z
    .locals 2

    .line 674
    iget v0, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_0

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    .line 675
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static open(Ljava/io/File;IIJ)Lme/panpf/sketch/util/DiskLruCache;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-lez v0, :cond_2

    if-lez p2, :cond_1

    .line 315
    new-instance v0, Lme/panpf/sketch/util/DiskLruCache;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lme/panpf/sketch/util/DiskLruCache;-><init>(Ljava/io/File;IIJ)V

    .line 316
    iget-object v1, v0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 318
    :try_start_0
    invoke-direct {v0}, Lme/panpf/sketch/util/DiskLruCache;->readJournal()V

    .line 319
    invoke-direct {v0}, Lme/panpf/sketch/util/DiskLruCache;->processJournal()V

    .line 320
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    iget-object v3, v0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    const/16 v3, 0x2000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    iput-object v1, v0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 326
    :catch_0
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache;->delete()V

    .line 331
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 332
    new-instance v0, Lme/panpf/sketch/util/DiskLruCache;

    move-object v4, v0

    move-object v5, p0

    move v6, p1

    move v7, p2

    move-wide v8, p3

    invoke-direct/range {v4 .. v9}, Lme/panpf/sketch/util/DiskLruCache;-><init>(Ljava/io/File;IIJ)V

    .line 333
    invoke-direct {v0}, Lme/panpf/sketch/util/DiskLruCache;->rebuildJournal()V

    return-object v0

    .line 311
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "valueCount <= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 308
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "maxSize <= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private processJournal()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFileTmp:Ljava/io/File;

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache;->deleteIfExists(Ljava/io/File;)V

    .line 403
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 404
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/util/DiskLruCache$Entry;

    .line 405
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 406
    :goto_1
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v3, v2, :cond_0

    .line 407
    iget-wide v4, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1000(Lme/panpf/sketch/util/DiskLruCache$Entry;)[J

    move-result-object v2

    aget-wide v6, v2, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 410
    invoke-static {v1, v2}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$702(Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    .line 411
    :goto_2
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v3, v2, :cond_2

    .line 412
    invoke-virtual {v1, v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->deleteIfExists(Ljava/io/File;)V

    .line 413
    invoke-virtual {v1, v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getDirtyFile(I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->deleteIfExists(Ljava/io/File;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 415
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 214
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_0

    add-int/lit8 p0, p0, -0x1

    .line 224
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 225
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 227
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    int-to-char v1, v1

    .line 221
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 216
    :cond_2
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/Reader;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    const/16 v1, 0x400

    .line 193
    new-array v1, v1, [C

    .line 195
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    .line 196
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/StringWriter;->write([CII)V

    goto :goto_0

    .line 198
    :cond_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    invoke-virtual {p0}, Ljava/io/Reader;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/io/Reader;->close()V

    throw v0
.end method

.method private readJournal()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 338
    const-string v0, ", "

    .line 0
    const-string v1, "unexpected journal header: ["

    .line 338
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v4, 0x2000

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 340
    :try_start_0
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    .line 341
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    .line 342
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v5

    .line 343
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v6

    .line 344
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    .line 345
    const-string v8, "libcore.io.DiskLruCache"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v8, "1"

    .line 346
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget v8, p0, Lme/panpf/sketch/util/DiskLruCache;->appVersion:I

    .line 347
    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget v5, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    .line 348
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, ""

    .line 349
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_0

    .line 356
    :goto_0
    :try_start_1
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->readAsciiLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lme/panpf/sketch/util/DiskLruCache;->readJournalLine(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 362
    :catch_0
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    .line 350
    :cond_0
    :try_start_2
    new-instance v5, Ljava/io/IOException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    .line 362
    invoke-static {v2}, Lme/panpf/sketch/util/DiskLruCache;->closeQuietly(Ljava/io/Closeable;)V

    throw v0
.end method

.method private readJournalLine(Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 367
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 368
    array-length v1, v0

    const-string v2, "unexpected journal line: "

    const/4 v3, 0x2

    if-lt v1, v3, :cond_5

    const/4 v1, 0x1

    .line 372
    aget-object v4, v0, v1

    const/4 v5, 0x0

    .line 373
    aget-object v6, v0, v5

    const-string v7, "REMOVE"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    array-length v6, v0

    if-ne v6, v3, :cond_0

    .line 374
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 378
    :cond_0
    iget-object v6, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lme/panpf/sketch/util/DiskLruCache$Entry;

    const/4 v7, 0x0

    if-nez v6, :cond_1

    .line 380
    new-instance v6, Lme/panpf/sketch/util/DiskLruCache$Entry;

    invoke-direct {v6, p0, v4, v7}, Lme/panpf/sketch/util/DiskLruCache$Entry;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;Lme/panpf/sketch/util/DiskLruCache$1;)V

    .line 381
    iget-object v8, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v4, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    :cond_1
    aget-object v4, v0, v5

    const-string v8, "CLEAN"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    array-length v4, v0

    iget v8, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    add-int/2addr v8, v3

    if-ne v4, v8, :cond_2

    .line 385
    invoke-static {v6, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$602(Lme/panpf/sketch/util/DiskLruCache$Entry;Z)Z

    .line 386
    invoke-static {v6, v7}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$702(Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    .line 387
    array-length p1, v0

    invoke-static {v0, v3, p1}, Lme/panpf/sketch/util/DiskLruCache;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-static {v6, p1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$800(Lme/panpf/sketch/util/DiskLruCache$Entry;[Ljava/lang/String;)V

    goto :goto_0

    .line 388
    :cond_2
    aget-object v1, v0, v5

    const-string v4, "DIRTY"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    array-length v1, v0

    if-ne v1, v3, :cond_3

    .line 389
    new-instance p1, Lme/panpf/sketch/util/DiskLruCache$Editor;

    invoke-direct {p1, p0, v6, v7}, Lme/panpf/sketch/util/DiskLruCache$Editor;-><init>(Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$1;)V

    invoke-static {v6, p1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$702(Lme/panpf/sketch/util/DiskLruCache$Entry;Lme/panpf/sketch/util/DiskLruCache$Editor;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    goto :goto_0

    .line 390
    :cond_3
    aget-object v1, v0, v5

    const-string v4, "READ"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    array-length v0, v0

    if-ne v0, v3, :cond_4

    :goto_0
    return-void

    .line 393
    :cond_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 369
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private declared-synchronized rebuildJournal()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 425
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    if-eqz v0, :cond_0

    .line 426
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 429
    :cond_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    iget-object v2, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFileTmp:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    const/16 v2, 0x2000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    .line 430
    const-string v1, "libcore.io.DiskLruCache"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 431
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 432
    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 433
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 434
    iget v1, p0, Lme/panpf/sketch/util/DiskLruCache;->appVersion:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 435
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 436
    iget v1, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 437
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 438
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 440
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lme/panpf/sketch/util/DiskLruCache$Entry;

    .line 441
    invoke-static {v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v4

    const/16 v5, 0xa

    if-eqz v4, :cond_1

    .line 442
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DIRTY "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 444
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CLEAN "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1100(Lme/panpf/sketch/util/DiskLruCache$Entry;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getLengths()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 448
    :cond_2
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 449
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFileTmp:Ljava/io/File;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 450
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    iget-object v3, p0, Lme/panpf/sketch/util/DiskLruCache;->journalFile:Ljava/io/File;

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    iput-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 451
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private trimToSize()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    .line 762
    :goto_0
    iget-wide v0, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    iget-wide v2, p0, Lme/panpf/sketch/util/DiskLruCache;->maxSize:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 764
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 765
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lme/panpf/sketch/util/DiskLruCache;->remove(Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private validateKey(Ljava/lang/String;)V
    .locals 3

    .line 780
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\r"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 781
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "keys must not contain spaces or newlines: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 738
    :try_start_0
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 739
    monitor-exit p0

    return-void

    .line 741
    :cond_0
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/util/DiskLruCache$Entry;

    .line 742
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    .line 744
    :try_start_2
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v1

    invoke-virtual {v1}, Lme/panpf/sketch/util/DiskLruCache$Editor;->abort()V
    :try_end_2
    .catch Lme/panpf/sketch/util/DiskLruCache$EditorChangedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lme/panpf/sketch/util/DiskLruCache$FileNotExistException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 748
    :try_start_3
    invoke-virtual {v1}, Lme/panpf/sketch/util/DiskLruCache$FileNotExistException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 746
    invoke-virtual {v1}, Lme/panpf/sketch/util/DiskLruCache$EditorChangedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 753
    :cond_2
    :try_start_4
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->trimToSize()V
    :try_end_4
    .catch Lme/panpf/sketch/util/DiskLruCache$ClosedException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catch_2
    move-exception v0

    .line 755
    :try_start_5
    invoke-virtual {v0}, Lme/panpf/sketch/util/DiskLruCache$ClosedException;->printStackTrace()V

    .line 757
    :goto_1
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    const/4 v0, 0x0

    .line 758
    iput-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 759
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public delete()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 775
    invoke-virtual {p0}, Lme/panpf/sketch/util/DiskLruCache;->close()V

    .line 776
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->directory:Ljava/io/File;

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache;->deleteContents(Ljava/io/File;)V

    return-void
.end method

.method public edit(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$Editor;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    .line 565
    invoke-direct {p0, p1, v0, v1}, Lme/panpf/sketch/util/DiskLruCache;->edit(Ljava/lang/String;J)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized exist(Ljava/lang/String;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "READ "

    monitor-enter p0

    .line 547
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 548
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DiskLruCache;->validateKey(Ljava/lang/String;)V

    .line 549
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/util/DiskLruCache$Entry;

    .line 551
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    .line 552
    iget-object v2, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 553
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 554
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    :cond_0
    if-eqz v1, :cond_1

    .line 557
    invoke-static {v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    monitor-enter p0

    .line 729
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 730
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->trimToSize()V

    .line 731
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 732
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized get(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$Snapshot;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    monitor-enter p0

    .line 472
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 473
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DiskLruCache;->validateKey(Ljava/lang/String;)V

    .line 474
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/util/DiskLruCache$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 476
    monitor-exit p0

    return-object v1

    .line 479
    :cond_0
    :try_start_1
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 480
    monitor-exit p0

    return-object v1

    .line 488
    :cond_1
    :try_start_2
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    new-array v8, v2, [Ljava/io/InputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x0

    .line 490
    :goto_0
    :try_start_3
    iget v3, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v2, v3, :cond_2

    .line 491
    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {v0, v2}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    aput-object v3, v8, v2
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 498
    :cond_2
    :try_start_4
    iget v1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    .line 499
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "READ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 500
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 501
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    iget-object v2, p0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 504
    :cond_3
    new-instance v1, Lme/panpf/sketch/util/DiskLruCache$Snapshot;

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1200(Lme/panpf/sketch/util/DiskLruCache$Entry;)J

    move-result-wide v6

    const/4 v9, 0x0

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v9}, Lme/panpf/sketch/util/DiskLruCache$Snapshot;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;Lme/panpf/sketch/util/DiskLruCache$1;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v1

    .line 495
    :catch_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public getDirectory()Ljava/io/File;
    .locals 1

    .line 596
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->directory:Ljava/io/File;

    return-object v0
.end method

.method public declared-synchronized getSimpleSnapshot(Ljava/lang/String;)Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    monitor-enter p0

    .line 513
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 514
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DiskLruCache;->validateKey(Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/util/DiskLruCache$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 517
    monitor-exit p0

    return-object v1

    .line 520
    :cond_0
    :try_start_1
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$600(Lme/panpf/sketch/util/DiskLruCache$Entry;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 521
    monitor-exit p0

    return-object v1

    .line 529
    :cond_1
    :try_start_2
    iget v1, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    new-array v7, v1, [Ljava/io/File;

    const/4 v1, 0x0

    .line 530
    :goto_0
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v1, v2, :cond_2

    .line 531
    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object v2

    aput-object v2, v7, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 534
    :cond_2
    iget v1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    .line 535
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "READ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 536
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 537
    iget-object v1, p0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    iget-object v2, p0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 540
    :cond_3
    new-instance v1, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1200(Lme/panpf/sketch/util/DiskLruCache$Entry;)J

    move-result-wide v5

    const/4 v9, 0x0

    move-object v2, v1

    move-object v3, p0

    move-object v4, p1

    move-object v8, p0

    invoke-direct/range {v2 .. v9}, Lme/panpf/sketch/util/DiskLruCache$SimpleSnapshot;-><init>(Lme/panpf/sketch/util/DiskLruCache;Ljava/lang/String;J[Ljava/io/File;Lme/panpf/sketch/util/DiskLruCache;Lme/panpf/sketch/util/DiskLruCache$1;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public isClosed()Z
    .locals 1

    .line 716
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public maxSize()J
    .locals 2

    .line 604
    iget-wide v0, p0, Lme/panpf/sketch/util/DiskLruCache;->maxSize:J

    return-wide v0
.end method

.method public declared-synchronized remove(Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lme/panpf/sketch/util/DiskLruCache$ClosedException;
        }
    .end annotation

    monitor-enter p0

    .line 685
    :try_start_0
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->checkNotClosed()V

    .line 686
    invoke-direct {p0, p1}, Lme/panpf/sketch/util/DiskLruCache;->validateKey(Ljava/lang/String;)V

    .line 687
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/panpf/sketch/util/DiskLruCache$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 688
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$700(Lme/panpf/sketch/util/DiskLruCache$Entry;)Lme/panpf/sketch/util/DiskLruCache$Editor;

    move-result-object v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 692
    :cond_0
    :goto_0
    iget v2, p0, Lme/panpf/sketch/util/DiskLruCache;->valueCount:I

    if-ge v1, v2, :cond_3

    .line 693
    invoke-virtual {v0, v1}, Lme/panpf/sketch/util/DiskLruCache$Entry;->getCleanFile(I)Ljava/io/File;

    move-result-object v2

    .line 694
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 695
    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed to delete "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 697
    :cond_2
    :goto_1
    iget-wide v2, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1000(Lme/panpf/sketch/util/DiskLruCache$Entry;)[J

    move-result-object v4

    aget-wide v5, v4, v1

    sub-long/2addr v2, v5

    iput-wide v2, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J

    .line 698
    invoke-static {v0}, Lme/panpf/sketch/util/DiskLruCache$Entry;->access$1000(Lme/panpf/sketch/util/DiskLruCache$Entry;)[J

    move-result-object v2

    const-wide/16 v3, 0x0

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 701
    :cond_3
    iget v0, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lme/panpf/sketch/util/DiskLruCache;->redundantOpCount:I

    .line 702
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->journalWriter:Ljava/io/Writer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "REMOVE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 703
    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->lruEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    invoke-direct {p0}, Lme/panpf/sketch/util/DiskLruCache;->journalRebuildRequired()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 706
    iget-object p1, p0, Lme/panpf/sketch/util/DiskLruCache;->executorService:Ljava/util/concurrent/ExecutorService;

    iget-object v0, p0, Lme/panpf/sketch/util/DiskLruCache;->cleanupCallable:Ljava/util/concurrent/Callable;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 709
    :cond_4
    monitor-exit p0

    return v1

    .line 689
    :cond_5
    :goto_2
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized size()J
    .locals 2

    monitor-enter p0

    .line 613
    :try_start_0
    iget-wide v0, p0, Lme/panpf/sketch/util/DiskLruCache;->size:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
