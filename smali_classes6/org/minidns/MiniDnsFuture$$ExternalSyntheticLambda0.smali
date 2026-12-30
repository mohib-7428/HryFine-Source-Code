.class public final synthetic Lorg/minidns/MiniDnsFuture$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/minidns/MiniDnsFuture$ExceptionsWrapper;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final wrap(Ljava/util/List;)Ljava/lang/Exception;
    .locals 0

    .line 0
    invoke-static {p1}, Lorg/minidns/MiniDnsFuture;->lambda$anySuccessfulOf$0(Ljava/util/List;)Ljava/io/IOException;

    move-result-object p1

    return-object p1
.end method
