.class public Lcom/tencent/qcloud/core/logger/channel/FileChannel;
.super Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;
.source "FileChannel.java"


# static fields
.field private static final ALGORITHM:Ljava/lang/String; = "AES/CBC/PKCS5Padding"

.field private static final BUFFER_SIZE:J = 0x8000L

.field private static final LOG_DIR:Ljava/lang/String; = "QCloudLogs"

.field private static final LOG_FLUSH_DURATION:J = 0x2710L

.field private static final MAX_FILE_COUNT:I = 0x1e

.field private static final MAX_FILE_SIZE:I = 0x300000

.field private static final MSG_FLUSH_ALL:I = 0x0

.field private static final MSG_FLUSH_CONTENT:I = 0x1

.field private static instance:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

.field private static final object:[B


# instance fields
.field private final bufferRecord:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/core/logger/LogEntity;",
            ">;"
        }
    .end annotation
.end field

.field private encryptionKey:[B

.field private final handler:Landroid/os/Handler;

.field private ivParameter:[B

.field private latestLogFile:Ljava/io/File;

.field private final logRootDir:Ljava/io/File;

.field private volatile mBufferSize:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    new-array v0, v0, [B

    sput-object v0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->object:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;-><init>()V

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->bufferRecord:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 69
    iput-wide v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    .line 74
    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->ivParameter:[B

    .line 98
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "QCloudLogs"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    .line 100
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "log_handlerThread"

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 101
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 102
    new-instance v0, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel$1;-><init>(Lcom/tencent/qcloud/core/logger/channel/FileChannel;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->handler:Landroid/os/Handler;

    .line 116
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p1

    const/4 v1, 0x0

    .line 117
    iput v1, p1, Landroid/os/Message;->what:I

    .line 118
    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->flush()V

    return-void
.end method

.method static synthetic access$100(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->input()V

    return-void
.end method

.method private cleanFilesIfNecessary([Ljava/io/File;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 224
    array-length v0, p1

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 225
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private encryptSingle([BLjavax/crypto/spec/SecretKeySpec;Ljavax/crypto/spec/IvParameterSpec;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 312
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x1

    .line 313
    invoke-virtual {v0, v1, p2, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 314
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    return-object p1
.end method

.method private declared-synchronized flush()V
    .locals 4

    monitor-enter p0

    .line 273
    :try_start_0
    iget-wide v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    monitor-exit p0

    return-void

    .line 274
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->bufferRecord:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->write(Ljava/util/List;)V

    .line 275
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->bufferRecord:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 276
    iput-wide v2, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 277
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private formatDateString(J)Ljava/lang/String;
    .locals 3

    .line 139
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd.HH-mm-ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 140
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/tencent/qcloud/core/logger/channel/FileChannel;
    .locals 2

    .line 84
    const-class v0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    monitor-enter v0

    .line 85
    :try_start_0
    sget-object v1, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->instance:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    if-nez v1, :cond_0

    .line 86
    new-instance v1, Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->instance:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    .line 88
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    sget-object p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->instance:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    return-object p0

    :catchall_0
    move-exception p0

    .line 88
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private getLogFile(J)Ljava/io/File;
    .locals 9

    .line 179
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 180
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    const-string v2, "_encrypt"

    if-nez v1, :cond_4

    .line 181
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    if-eqz v0, :cond_4

    .line 184
    array-length v1, v0

    if-lez v1, :cond_4

    .line 185
    new-instance v1, Lcom/tencent/qcloud/core/logger/channel/FileChannel$3;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel$3;-><init>(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 192
    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 193
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    .line 194
    iget-object v6, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    if-eqz v6, :cond_1

    if-nez v5, :cond_2

    :cond_1
    if-nez v6, :cond_3

    if-nez v5, :cond_3

    .line 196
    :cond_2
    iput-object v4, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 203
    :cond_4
    :goto_1
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    const-string v3, ".log"

    const-string v4, ""

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x300000

    cmp-long v1, v5, v7

    if-gez v1, :cond_7

    .line 204
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 205
    const-string v5, "_encrypt.log"

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 206
    invoke-direct {p0, v5, p1, p2}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->isSameDay(Ljava/lang/String;J)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 207
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 208
    iget-object v5, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    if-eqz v5, :cond_5

    if-nez v1, :cond_6

    :cond_5
    if-nez v5, :cond_7

    if-nez v1, :cond_7

    .line 210
    :cond_6
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    return-object p1

    .line 216
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->formatDateString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    if-eqz p2, :cond_8

    goto :goto_2

    :cond_8
    move-object v2, v4

    :goto_2
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 217
    new-instance p2, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    .line 219
    invoke-direct {p0, v0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->cleanFilesIfNecessary([Ljava/io/File;)V

    .line 220
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->latestLogFile:Ljava/io/File;

    return-object p1
.end method

.method private declared-synchronized input()V
    .locals 4

    monitor-enter p0

    .line 280
    :try_start_0
    iget-wide v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J

    const-wide/32 v2, 0x8000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 281
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    :cond_0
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

.method private isSameDay(Ljava/lang/String;J)Z
    .locals 4

    .line 144
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd.HH-mm-ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 145
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 147
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 148
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 149
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 151
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method private write(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/core/logger/LogEntity;",
            ">;)V"
        }
    .end annotation

    .line 231
    sget-object v0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->object:[B

    monitor-enter v0

    if-nez p1, :cond_0

    .line 232
    :try_start_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    goto/16 :goto_9

    :cond_0
    const/4 v1, 0x0

    .line 235
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->getLogFile(J)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 238
    new-instance v3, Ljava/io/DataOutputStream;

    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    const/4 v6, 0x1

    invoke-direct {v5, v2, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/16 v2, 0x2000

    invoke-direct {v4, v5, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v1, 0x0

    .line 240
    :goto_0
    :try_start_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 241
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/qcloud/core/logger/LogEntity;

    invoke-virtual {v2}, Lcom/tencent/qcloud/core/logger/LogEntity;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 242
    iget-object v4, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v4, :cond_1

    .line 244
    :try_start_3
    invoke-virtual {p0, v3, v2}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->appendEncryptedLog(Ljava/io/DataOutputStream;[B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catch_0
    move-exception v2

    .line 246
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 250
    :cond_1
    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->write([B)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 254
    :cond_2
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v1, v3

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v1, v3

    goto :goto_7

    :catch_1
    move-exception p1

    move-object v1, v3

    goto :goto_4

    :catch_2
    move-exception p1

    move-object v1, v3

    goto :goto_5

    :cond_3
    :goto_2
    if-eqz v1, :cond_4

    .line 263
    :try_start_5
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_6

    :catch_3
    move-exception p1

    .line 265
    :goto_3
    :try_start_6
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_6

    :catchall_2
    move-exception p1

    goto :goto_7

    :catch_4
    move-exception p1

    .line 259
    :goto_4
    :try_start_7
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v1, :cond_4

    .line 263
    :try_start_8
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_6

    :catch_5
    move-exception p1

    goto :goto_3

    :catch_6
    move-exception p1

    .line 257
    :goto_5
    :try_start_9
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v1, :cond_4

    .line 263
    :try_start_a
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_6

    :catch_7
    move-exception p1

    goto :goto_3

    .line 269
    :cond_4
    :goto_6
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    return-void

    :goto_7
    if-eqz v1, :cond_5

    .line 263
    :try_start_c
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_8

    :catch_8
    move-exception v1

    .line 265
    :try_start_d
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 268
    :cond_5
    :goto_8
    throw p1

    .line 269
    :goto_9
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    throw p1
.end method


# virtual methods
.method public appendEncryptedLog(Ljava/io/DataOutputStream;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 300
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->ivParameter:[B

    invoke-direct {v0, v1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 301
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    iget-object v2, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    const-string v3, "AES"

    invoke-direct {v1, v2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 303
    invoke-direct {p0, p2, v1, v0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptSingle([BLjavax/crypto/spec/SecretKeySpec;Ljavax/crypto/spec/IvParameterSpec;)[B

    move-result-object p2

    .line 306
    array-length v0, p2

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 307
    invoke-virtual {p1, p2}, Ljava/io/DataOutputStream;->write([B)V

    return-void
.end method

.method public getLogFilesDesc(I)[Ljava/io/File;
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 160
    new-instance v1, Lcom/tencent/qcloud/core/logger/channel/FileChannel$2;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel$2;-><init>(Lcom/tencent/qcloud/core/logger/channel/FileChannel;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 166
    array-length v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array v1, p1, [Ljava/io/File;

    const/4 v2, 0x0

    .line 167
    invoke-static {v0, v2, v1, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLogRootDir()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->logRootDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z
    .locals 1

    .line 134
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->getMinLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/logger/LogLevel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogLevel;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized log(Lcom/tencent/qcloud/core/logger/LogEntity;)V
    .locals 4

    monitor-enter p0

    .line 123
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 124
    monitor-exit p0

    return-void

    .line 126
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->bufferRecord:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    iget-wide v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J

    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getLength()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->mBufferSize:J

    .line 129
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->handler:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 130
    iget-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 131
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public setEncryptionKey([B[B)V
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 292
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->encryptionKey:[B

    if-eqz p2, :cond_1

    .line 293
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, [B

    :cond_1
    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->ivParameter:[B

    return-void
.end method
