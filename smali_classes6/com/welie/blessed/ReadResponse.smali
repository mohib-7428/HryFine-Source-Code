.class public Lcom/welie/blessed/ReadResponse;
.super Ljava/lang/Object;
.source "ReadResponse.java"


# instance fields
.field public final status:Lcom/welie/blessed/GattStatus;

.field public final value:[B


# direct methods
.method public constructor <init>(Lcom/welie/blessed/GattStatus;[B)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/welie/blessed/ReadResponse;->status:Lcom/welie/blessed/GattStatus;

    .line 12
    iput-object p2, p0, Lcom/welie/blessed/ReadResponse;->value:[B

    return-void
.end method
