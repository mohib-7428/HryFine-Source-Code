.class Lcom/ys/module/utils/cache/ACache$xFileOutputStream;
.super Ljava/io/FileOutputStream;
.source "ACache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ys/module/utils/cache/ACache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "xFileOutputStream"
.end annotation


# instance fields
.field file:Ljava/io/File;

.field final synthetic this$0:Lcom/ys/module/utils/cache/ACache;


# direct methods
.method public constructor <init>(Lcom/ys/module/utils/cache/ACache;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 98
    iput-object p1, p0, Lcom/ys/module/utils/cache/ACache$xFileOutputStream;->this$0:Lcom/ys/module/utils/cache/ACache;

    .line 99
    invoke-direct {p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 100
    iput-object p2, p0, Lcom/ys/module/utils/cache/ACache$xFileOutputStream;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-super {p0}, Ljava/io/FileOutputStream;->close()V

    .line 105
    iget-object v0, p0, Lcom/ys/module/utils/cache/ACache$xFileOutputStream;->this$0:Lcom/ys/module/utils/cache/ACache;

    invoke-static {v0}, Lcom/ys/module/utils/cache/ACache;->access$100(Lcom/ys/module/utils/cache/ACache;)Lcom/ys/module/utils/cache/ACache$ACacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/ys/module/utils/cache/ACache$xFileOutputStream;->file:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/ys/module/utils/cache/ACache$ACacheManager;->access$200(Lcom/ys/module/utils/cache/ACache$ACacheManager;Ljava/io/File;)V

    return-void
.end method
