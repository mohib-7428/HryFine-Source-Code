.class public interface abstract Lme/panpf/sketch/http/HttpStack;
.super Ljava/lang/Object;
.source "HttpStack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/http/HttpStack$Response;
    }
.end annotation


# static fields
.field public static final DEFAULT_CONNECT_TIMEOUT:I = 0x1b58

.field public static final DEFAULT_MAX_RETRY_COUNT:I = 0x0

.field public static final DEFAULT_READ_TIMEOUT:I = 0x1b58


# virtual methods
.method public abstract addExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HttpStack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lme/panpf/sketch/http/HttpStack;"
        }
    .end annotation
.end method

.method public abstract canRetry(Ljava/lang/Throwable;)Z
.end method

.method public abstract getAddExtraHeaders()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getConnectTimeout()I
.end method

.method public abstract getExtraHeaders()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMaxRetryCount()I
.end method

.method public abstract getReadTimeout()I
.end method

.method public abstract getResponse(Ljava/lang/String;)Lme/panpf/sketch/http/HttpStack$Response;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getUserAgent()Ljava/lang/String;
.end method

.method public abstract setConnectTimeout(I)Lme/panpf/sketch/http/HttpStack;
.end method

.method public abstract setExtraHeaders(Ljava/util/Map;)Lme/panpf/sketch/http/HttpStack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lme/panpf/sketch/http/HttpStack;"
        }
    .end annotation
.end method

.method public abstract setMaxRetryCount(I)Lme/panpf/sketch/http/HttpStack;
.end method

.method public abstract setReadTimeout(I)Lme/panpf/sketch/http/HttpStack;
.end method

.method public abstract setUserAgent(Ljava/lang/String;)Lme/panpf/sketch/http/HttpStack;
.end method
