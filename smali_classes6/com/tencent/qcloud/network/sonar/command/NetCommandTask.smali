.class public abstract Lcom/tencent/qcloud/network/sonar/command/NetCommandTask;
.super Lcom/tencent/qcloud/network/sonar/command/CommandTask;
.source "NetCommandTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/tencent/qcloud/network/sonar/command/CommandTask<",
        "TT;>;"
    }
.end annotation


# static fields
.field protected static final MATCH_PING_IP:Ljava/lang/String; = "(?<=from ).*(?=: icmp_seq=1 ttl=)"

.field protected static final MATCH_PING_TIME:Ljava/lang/String; = "(?<=time=).*?ms"

.field protected static final MATCH_PING_TTL:Ljava/lang/String; = "(?<=ttl=).*(?= time)"

.field protected static final MATCH_TRACE_IP:Ljava/lang/String; = "(?<=From )(?:[0-9]{1,3}\\.){3}[0-9]{1,3}"

.field protected static final MATCH_TTL_EXCEEDED:Ljava/lang/String; = "Time to live exceeded"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected getIpFromMatcher(Ljava/util/regex/Matcher;)Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x28

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 44
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method protected getPingDelayFromMatcher(Ljava/util/regex/Matcher;)Ljava/lang/String;
    .locals 2

    .line 51
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p1

    .line 53
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 54
    const-string v0, " ms"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 51
    :cond_0
    const-string p1, "0"

    .line 57
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getPingTTLFromMatcher(Ljava/util/regex/Matcher;)Ljava/lang/String;
    .locals 1

    .line 62
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 62
    :cond_0
    const-string p1, "0"

    .line 65
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected matcherIp(Ljava/lang/String;)Ljava/util/regex/Matcher;
    .locals 1

    .line 31
    const-string v0, "(?<=from ).*(?=: icmp_seq=1 ttl=)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method

.method protected matcherRouteNode(Ljava/lang/String;)Ljava/util/regex/Matcher;
    .locals 1

    .line 16
    const-string v0, "(?<=From )(?:[0-9]{1,3}\\.){3}[0-9]{1,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 17
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method

.method protected matcherTTL(Ljava/lang/String;)Ljava/util/regex/Matcher;
    .locals 1

    .line 26
    const-string v0, "(?<=ttl=).*(?= time)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 27
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method

.method protected matcherTTLExceeded(Ljava/lang/String;)Ljava/util/regex/Matcher;
    .locals 1

    .line 36
    const-string v0, "Time to live exceeded"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 37
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method

.method protected matcherTime(Ljava/lang/String;)Ljava/util/regex/Matcher;
    .locals 1

    .line 21
    const-string v0, "(?<=time=).*?ms"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 22
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    return-object p1
.end method
