.class public Lme/panpf/sketch/decode/DecodeException;
.super Ljava/lang/Exception;
.source "DecodeException.java"


# instance fields
.field private errorCause:Lme/panpf/sketch/request/ErrorCause;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 37
    iput-object p3, p0, Lme/panpf/sketch/decode/DecodeException;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 32
    iput-object p2, p0, Lme/panpf/sketch/decode/DecodeException;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;Lme/panpf/sketch/request/ErrorCause;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 27
    iput-object p2, p0, Lme/panpf/sketch/decode/DecodeException;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    return-void
.end method


# virtual methods
.method public getErrorCause()Lme/panpf/sketch/request/ErrorCause;
    .locals 1

    .line 41
    iget-object v0, p0, Lme/panpf/sketch/decode/DecodeException;->errorCause:Lme/panpf/sketch/request/ErrorCause;

    return-object v0
.end method
