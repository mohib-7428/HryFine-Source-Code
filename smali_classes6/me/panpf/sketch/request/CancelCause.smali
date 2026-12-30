.class public final enum Lme/panpf/sketch/request/CancelCause;
.super Ljava/lang/Enum;
.source "CancelCause.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lme/panpf/sketch/request/CancelCause;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lme/panpf/sketch/request/CancelCause;

.field public static final enum BE_CANCELLED:Lme/panpf/sketch/request/CancelCause;

.field public static final enum BE_REPLACED:Lme/panpf/sketch/request/CancelCause;

.field public static final enum BE_REPLACED_ON_HELPER:Lme/panpf/sketch/request/CancelCause;

.field public static final enum BE_REPLACED_ON_SET_DRAWABLE:Lme/panpf/sketch/request/CancelCause;

.field public static final enum BIND_DISCONNECT:Lme/panpf/sketch/request/CancelCause;

.field public static final enum ON_DETACHED_FROM_WINDOW:Lme/panpf/sketch/request/CancelCause;

.field public static final enum PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

.field public static final enum PAUSE_LOAD:Lme/panpf/sketch/request/CancelCause;

.field public static final enum USERS_NOT_VISIBLE:Lme/panpf/sketch/request/CancelCause;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 26
    new-instance v0, Lme/panpf/sketch/request/CancelCause;

    const-string v1, "BE_CANCELLED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lme/panpf/sketch/request/CancelCause;->BE_CANCELLED:Lme/panpf/sketch/request/CancelCause;

    .line 31
    new-instance v1, Lme/panpf/sketch/request/CancelCause;

    const-string v2, "PAUSE_DOWNLOAD"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lme/panpf/sketch/request/CancelCause;->PAUSE_DOWNLOAD:Lme/panpf/sketch/request/CancelCause;

    .line 36
    new-instance v2, Lme/panpf/sketch/request/CancelCause;

    const-string v3, "PAUSE_LOAD"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lme/panpf/sketch/request/CancelCause;->PAUSE_LOAD:Lme/panpf/sketch/request/CancelCause;

    .line 41
    new-instance v3, Lme/panpf/sketch/request/CancelCause;

    const-string v4, "ON_DETACHED_FROM_WINDOW"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lme/panpf/sketch/request/CancelCause;->ON_DETACHED_FROM_WINDOW:Lme/panpf/sketch/request/CancelCause;

    .line 46
    new-instance v4, Lme/panpf/sketch/request/CancelCause;

    const-string v5, "BE_REPLACED"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lme/panpf/sketch/request/CancelCause;->BE_REPLACED:Lme/panpf/sketch/request/CancelCause;

    .line 51
    new-instance v5, Lme/panpf/sketch/request/CancelCause;

    const-string v6, "BE_REPLACED_ON_HELPER"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lme/panpf/sketch/request/CancelCause;->BE_REPLACED_ON_HELPER:Lme/panpf/sketch/request/CancelCause;

    .line 56
    new-instance v6, Lme/panpf/sketch/request/CancelCause;

    const-string v7, "BE_REPLACED_ON_SET_DRAWABLE"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lme/panpf/sketch/request/CancelCause;->BE_REPLACED_ON_SET_DRAWABLE:Lme/panpf/sketch/request/CancelCause;

    .line 61
    new-instance v7, Lme/panpf/sketch/request/CancelCause;

    const-string v8, "USERS_NOT_VISIBLE"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lme/panpf/sketch/request/CancelCause;->USERS_NOT_VISIBLE:Lme/panpf/sketch/request/CancelCause;

    .line 66
    new-instance v8, Lme/panpf/sketch/request/CancelCause;

    const-string v9, "BIND_DISCONNECT"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lme/panpf/sketch/request/CancelCause;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lme/panpf/sketch/request/CancelCause;->BIND_DISCONNECT:Lme/panpf/sketch/request/CancelCause;

    .line 22
    filled-new-array/range {v0 .. v8}, [Lme/panpf/sketch/request/CancelCause;

    move-result-object v0

    sput-object v0, Lme/panpf/sketch/request/CancelCause;->$VALUES:[Lme/panpf/sketch/request/CancelCause;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lme/panpf/sketch/request/CancelCause;
    .locals 1

    .line 22
    const-class v0, Lme/panpf/sketch/request/CancelCause;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lme/panpf/sketch/request/CancelCause;

    return-object p0
.end method

.method public static values()[Lme/panpf/sketch/request/CancelCause;
    .locals 1

    .line 22
    sget-object v0, Lme/panpf/sketch/request/CancelCause;->$VALUES:[Lme/panpf/sketch/request/CancelCause;

    invoke-virtual {v0}, [Lme/panpf/sketch/request/CancelCause;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lme/panpf/sketch/request/CancelCause;

    return-object v0
.end method
