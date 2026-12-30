.class public final Lcom/five_corp/ad/internal/http/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/http/connection/b;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/http/connection/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/http/d;->a:Lcom/five_corp/ad/internal/http/connection/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;
    .locals 12

    move-object v0, p3

    if-eqz v0, :cond_0

    const-string v1, " with body "

    invoke-virtual {v1, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    :cond_0
    move-object v11, p0

    iget-object v1, v11, Lcom/five_corp/ad/internal/http/d;->a:Lcom/five_corp/ad/internal/http/connection/b;

    const/16 v9, 0x2710

    const/16 v10, 0x2710

    const/4 v5, 0x0

    const-string v6, "gzip, deflate"

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-virtual/range {v1 .. v10}, Lcom/five_corp/ad/internal/http/connection/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 1
    iget-boolean v1, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-nez v1, :cond_1

    .line 2
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 3
    new-instance v1, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v1, v8, v0, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    return-object v1

    .line 4
    :cond_1
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 5
    move-object v1, v0

    check-cast v1, Lcom/five_corp/ad/internal/http/connection/a;

    invoke-virtual {v1}, Lcom/five_corp/ad/internal/http/connection/a;->a()Lcom/five_corp/ad/internal/util/c;

    move-result-object v0

    .line 6
    iget-boolean v2, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v2, :cond_2

    .line 7
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 8
    new-instance v1, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v1, v8, v0, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    return-object v1

    .line 9
    :cond_2
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/http/connection/a;->c()Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 10
    iget-boolean v2, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v2, :cond_3

    .line 11
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    iget-object v2, v0, Lcom/five_corp/ad/internal/l;->a:Lcom/five_corp/ad/internal/m;

    .line 12
    iget v2, v2, Lcom/five_corp/ad/internal/m;->a:I

    .line 13
    new-instance v2, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v2, v8, v0, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 14
    :cond_3
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 15
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0xc8

    const/16 v3, 0x12c

    const/4 v4, 0x1

    if-gt v2, v0, :cond_8

    if-ge v0, v3, :cond_8

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x4000

    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v1, v3}, Lcom/five_corp/ad/internal/http/connection/a;->a([B)Lcom/five_corp/ad/internal/util/b;

    move-result-object v5

    .line 16
    iget-boolean v6, v5, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v6, :cond_4

    .line 17
    iget-object v0, v5, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 18
    new-instance v2, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v2, v8, v0, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 19
    :cond_4
    iget-object v5, v5, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 20
    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_5

    invoke-virtual {v2, v3, v8, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_5
    :try_start_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 21
    :try_start_1
    iget-object v3, v1, Lcom/five_corp/ad/internal/http/connection/a;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-object v3, v9

    :goto_1
    if-eqz v3, :cond_7

    .line 22
    const-string v5, "text/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "javascript"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "ecmascript"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "application/json"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_6
    new-instance v3, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v2, Lcom/five_corp/ad/internal/http/c;

    invoke-direct {v2, v0, v3}, Lcom/five_corp/ad/internal/http/c;-><init>(ILjava/lang/String;)V

    .line 23
    new-instance v0, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v0, v4, v9, v2}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 24
    :cond_7
    new-instance v3, Lcom/five_corp/ad/internal/http/c;

    invoke-direct {v3, v0, v2}, Lcom/five_corp/ad/internal/http/c;-><init>(I[B)V

    .line 25
    new-instance v0, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v0, v4, v9, v3}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 26
    new-instance v0, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->s5:Lcom/five_corp/ad/internal/m;

    .line 27
    invoke-direct {v0, v3, v9, v2}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 28
    new-instance v2, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v2, v8, v0, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_4

    :cond_8
    if-gt v3, v0, :cond_a

    const/16 v2, 0x190

    if-ge v0, v2, :cond_a

    .line 29
    const-string v2, "Location"

    .line 30
    :try_start_2
    iget-object v3, v1, Lcom/five_corp/ad/internal/http/connection/a;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v3, v2}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-object v2, v9

    :goto_2
    if-nez v2, :cond_9

    .line 31
    new-instance v2, Lcom/five_corp/ad/internal/http/c;

    invoke-direct {v2, v0}, Lcom/five_corp/ad/internal/http/c;-><init>(I)V

    .line 32
    new-instance v0, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v0, v4, v9, v2}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_3

    .line 33
    :cond_9
    :try_start_3
    new-instance v0, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    move-object v4, p1

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    .line 34
    const-string v4, "GET"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object/from16 v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/five_corp/ad/internal/http/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;

    move-result-object v2
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 35
    new-instance v2, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->t5:Lcom/five_corp/ad/internal/m;

    .line 36
    invoke-direct {v2, v3, v9, v0}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 37
    new-instance v0, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v0, v8, v2, v9}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    goto :goto_3

    .line 38
    :cond_a
    new-instance v2, Lcom/five_corp/ad/internal/http/c;

    invoke-direct {v2, v0}, Lcom/five_corp/ad/internal/http/c;-><init>(I)V

    .line 39
    new-instance v0, Lcom/five_corp/ad/internal/util/b;

    invoke-direct {v0, v4, v9, v2}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    :goto_3
    move-object v2, v0

    .line 40
    :goto_4
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/http/connection/a;->b()V

    return-object v2
.end method
