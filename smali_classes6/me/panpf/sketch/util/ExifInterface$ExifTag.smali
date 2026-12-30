.class Lme/panpf/sketch/util/ExifInterface$ExifTag;
.super Ljava/lang/Object;
.source "ExifInterface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/panpf/sketch/util/ExifInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExifTag"
.end annotation


# instance fields
.field public final name:Ljava/lang/String;

.field public final number:I

.field public final primaryFormat:I

.field public final secondaryFormat:I


# direct methods
.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1166
    iput-object p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->name:Ljava/lang/String;

    .line 1167
    iput p2, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->number:I

    .line 1168
    iput p3, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->primaryFormat:I

    const/4 p1, -0x1

    .line 1169
    iput p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->secondaryFormat:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 1172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1173
    iput-object p1, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->name:Ljava/lang/String;

    .line 1174
    iput p2, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->number:I

    .line 1175
    iput p3, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->primaryFormat:I

    .line 1176
    iput p4, p0, Lme/panpf/sketch/util/ExifInterface$ExifTag;->secondaryFormat:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IIILme/panpf/sketch/util/ExifInterface$1;)V
    .locals 0

    .line 1159
    invoke-direct {p0, p1, p2, p3, p4}, Lme/panpf/sketch/util/ExifInterface$ExifTag;-><init>(Ljava/lang/String;III)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IILme/panpf/sketch/util/ExifInterface$1;)V
    .locals 0

    .line 1159
    invoke-direct {p0, p1, p2, p3}, Lme/panpf/sketch/util/ExifInterface$ExifTag;-><init>(Ljava/lang/String;II)V

    return-void
.end method
