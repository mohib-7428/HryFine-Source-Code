.class public Lme/panpf/sketch/request/RequestFactory;
.super Ljava/lang/Object;
.source "RequestFactory.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "RequestFactory"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newDisplayRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/DisplayRequest;
    .locals 11

    .line 35
    new-instance v10, Lme/panpf/sketch/request/FreeRideDisplayRequest;

    new-instance v5, Lme/panpf/sketch/request/DisplayOptions;

    move-object/from16 v0, p5

    invoke-direct {v5, v0}, Lme/panpf/sketch/request/DisplayOptions;-><init>(Lme/panpf/sketch/request/DisplayOptions;)V

    new-instance v6, Lme/panpf/sketch/request/ViewInfo;

    move-object/from16 v0, p6

    invoke-direct {v6, v0}, Lme/panpf/sketch/request/ViewInfo;-><init>(Lme/panpf/sketch/request/ViewInfo;)V

    move-object v0, v10

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lme/panpf/sketch/request/FreeRideDisplayRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DisplayOptions;Lme/panpf/sketch/request/ViewInfo;Lme/panpf/sketch/request/RequestAndViewBinder;Lme/panpf/sketch/request/DisplayListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    return-object v10
.end method

.method public newDownloadRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/DownloadRequest;
    .locals 9

    .line 46
    new-instance v8, Lme/panpf/sketch/request/FreeRideDownloadRequest;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/request/FreeRideDownloadRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/DownloadOptions;Lme/panpf/sketch/request/DownloadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    return-object v8
.end method

.method public newLoadRequest(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/LoadOptions;Lme/panpf/sketch/request/LoadListener;Lme/panpf/sketch/request/DownloadProgressListener;)Lme/panpf/sketch/request/LoadRequest;
    .locals 9

    .line 41
    new-instance v8, Lme/panpf/sketch/request/LoadRequest;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lme/panpf/sketch/request/LoadRequest;-><init>(Lme/panpf/sketch/Sketch;Ljava/lang/String;Lme/panpf/sketch/uri/UriModel;Ljava/lang/String;Lme/panpf/sketch/request/LoadOptions;Lme/panpf/sketch/request/LoadListener;Lme/panpf/sketch/request/DownloadProgressListener;)V

    return-object v8
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 52
    const-string v0, "RequestFactory"

    return-object v0
.end method
