.class public Lme/panpf/sketch/http/RedirectsException;
.super Ljava/lang/Exception;
.source "RedirectsException.java"


# instance fields
.field private newUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 25
    iput-object p1, p0, Lme/panpf/sketch/http/RedirectsException;->newUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getNewUrl()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lme/panpf/sketch/http/RedirectsException;->newUrl:Ljava/lang/String;

    return-object v0
.end method
