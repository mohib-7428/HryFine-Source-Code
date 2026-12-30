.class Lcom/ys/module/dialog/EditDialogUtils$1;
.super Ljava/lang/Object;
.source "EditDialogUtils.java"

# interfaces
.implements Landroid/text/InputFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ys/module/dialog/EditDialogUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ys/module/dialog/EditDialogUtils;


# direct methods
.method constructor <init>(Lcom/ys/module/dialog/EditDialogUtils;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/ys/module/dialog/EditDialogUtils$1;->this$0:Lcom/ys/module/dialog/EditDialogUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 0

    .line 87
    const-string p2, "[a-zA-Z0-9|\u4e00-\u9fa5]+"

    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    .line 88
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "typeFilter source\uff1a"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/ys/module/log/LogUtils;->w(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-nez p1, :cond_0

    .line 91
    const-string p1, "typeFilter !matches"

    invoke-static {p1}, Lcom/ys/module/log/LogUtils;->w(Ljava/lang/String;)V

    .line 92
    const-string p1, ""

    return-object p1

    .line 94
    :cond_0
    const-string p1, "typeFilter matches"

    invoke-static {p1}, Lcom/ys/module/log/LogUtils;->w(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method
