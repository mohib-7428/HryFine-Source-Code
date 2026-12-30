.class public Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;
.super Ljava/lang/Object;
.source "QMUISkinLayoutInflaterFactory.java"

# interfaces
.implements Landroid/view/LayoutInflater$Factory2;


# static fields
.field private static final TAG:Ljava/lang/String; = "QMUISkin"

.field private static sCanUseCreateViewFourArguments:Z

.field private static final sClassPrefixList:[Ljava/lang/String;

.field private static sDidCheckLayoutInflaterCreateViewExitFourArgMethod:Z

.field private static final sSuccessClassNamePrefixMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mActivityWeakReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private mEmptyTheme:Landroid/content/res/Resources$Theme;

.field private mOriginLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x4

    .line 41
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.widget."

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "android.webkit."

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "android.app."

    aput-object v4, v0, v1

    const/4 v1, 0x3

    const-string v4, "android.view."

    aput-object v4, v0, v1

    sput-object v0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sClassPrefixList:[Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sSuccessClassNamePrefixMap:Ljava/util/HashMap;

    .line 52
    sput-boolean v3, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sCanUseCreateViewFourArguments:Z

    .line 53
    sput-boolean v2, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sDidCheckLayoutInflaterCreateViewExitFourArgMethod:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/view/LayoutInflater;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mActivityWeakReference:Ljava/lang/ref/WeakReference;

    .line 61
    iput-object p2, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private originCreateViewForLowSDK(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalAccessException;,
            Landroid/view/InflateException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 139
    const-class v0, Landroid/view/LayoutInflater;

    const-string v1, "mConstructorArgs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 140
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 141
    iget-object v1, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 142
    aget-object v2, v0, v1

    .line 143
    aput-object p2, v0, v1

    .line 144
    iget-object p2, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    const/4 v3, 0x0

    invoke-virtual {p2, p1, v3, p3}, Landroid/view/LayoutInflater;->createView(Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    .line 145
    aput-object v2, v0, v1

    return-object p1
.end method


# virtual methods
.method public cloneForLayoutInflaterIfNeeded(Landroid/view/LayoutInflater;)Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object p0

    .line 68
    :cond_0
    new-instance v0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;

    iget-object v1, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mActivityWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, v1, p1}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;-><init>(Landroid/app/Activity;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public getSkinValueFromAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V
    .locals 7

    .line 156
    iget-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mEmptyTheme:Landroid/content/res/Resources$Theme;

    if-nez v0, :cond_0

    .line 157
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mEmptyTheme:Landroid/content/res/Resources$Theme;

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mEmptyTheme:Landroid/content/res/Resources$Theme;

    sget-object v1, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 160
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v0

    :goto_0
    if-ge v2, v0, :cond_1a

    .line 162
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    .line 163
    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 164
    invoke-static {v3}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->isNullOrEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_1

    .line 167
    :cond_1
    const-string v4, "?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    .line 168
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 170
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "attr"

    .line 171
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 170
    invoke-virtual {v4, v3, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_1

    .line 175
    :cond_3
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_background:I

    if-ne v1, v4, :cond_4

    .line 176
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->background(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 177
    :cond_4
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_alpha:I

    if-ne v1, v4, :cond_5

    .line 178
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->alpha(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 179
    :cond_5
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_border:I

    if-ne v1, v4, :cond_6

    .line 180
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->border(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 181
    :cond_6
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_color:I

    if-ne v1, v4, :cond_7

    .line 182
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 183
    :cond_7
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_second_text_color:I

    if-ne v1, v4, :cond_8

    .line 184
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->secondTextColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 185
    :cond_8
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_src:I

    if-ne v1, v4, :cond_9

    .line 186
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->src(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 187
    :cond_9
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_tint_color:I

    if-ne v1, v4, :cond_a

    .line 188
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->tintColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 189
    :cond_a
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_separator_top:I

    if-ne v1, v4, :cond_b

    .line 190
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->topSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 191
    :cond_b
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_separator_right:I

    if-ne v1, v4, :cond_c

    .line 192
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->rightSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 193
    :cond_c
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_separator_bottom:I

    if-ne v1, v4, :cond_d

    .line 194
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->bottomSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto/16 :goto_1

    .line 195
    :cond_d
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_separator_left:I

    if-ne v1, v4, :cond_e

    .line 196
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->leftSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 197
    :cond_e
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_bg_tint_color:I

    if-ne v1, v4, :cond_f

    .line 198
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->bgTintColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 199
    :cond_f
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_progress_color:I

    if-ne v1, v4, :cond_10

    .line 200
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->progressColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 201
    :cond_10
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_underline:I

    if-ne v1, v4, :cond_11

    .line 202
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->underline(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 203
    :cond_11
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_more_bg_color:I

    if-ne v1, v4, :cond_12

    .line 204
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->moreBgColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 205
    :cond_12
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_more_text_color:I

    if-ne v1, v4, :cond_13

    .line 206
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->moreTextColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 207
    :cond_13
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_hint_color:I

    if-ne v1, v4, :cond_14

    .line 208
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->hintColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 209
    :cond_14
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_compound_tint_color:I

    if-ne v1, v4, :cond_15

    .line 210
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textCompoundTintColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 211
    :cond_15
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_compound_src_left:I

    if-ne v1, v4, :cond_16

    .line 212
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textCompoundLeftSrc(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 213
    :cond_16
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_compound_src_top:I

    if-ne v1, v4, :cond_17

    .line 214
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textCompoundTopSrc(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 215
    :cond_17
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_compound_src_right:I

    if-ne v1, v4, :cond_18

    .line 216
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textCompoundRightSrc(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    goto :goto_1

    .line 217
    :cond_18
    sget v4, Lcom/qmuiteam/qmui/R$styleable;->QMUISkinDef_qmui_skin_text_compound_src_bottom:I

    if-ne v1, v4, :cond_19

    .line 218
    invoke-virtual {p3, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textCompoundBottomSrc(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    :cond_19
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 221
    :cond_1a
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 8

    .line 73
    iget-object v0, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mActivityWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 75
    instance-of v1, v0, Landroidx/appcompat/app/AppCompatActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 76
    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getDelegate()Landroidx/appcompat/app/AppCompatDelegate;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Landroidx/appcompat/app/AppCompatDelegate;->createView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    if-nez p1, :cond_7

    const/4 v0, 0x0

    .line 81
    :try_start_0
    const-string v1, "."

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 82
    sget-object p3, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sSuccessClassNamePrefixMap:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    iget-object v1, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    .line 84
    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {v1, p2, p3, p4}, Landroid/view/LayoutInflater;->createView(Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    goto/16 :goto_3

    .line 86
    :cond_1
    sget-object p3, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sClassPrefixList:[Ljava/lang/String;

    array-length v1, p3

    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_7

    aget-object v3, p3, v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 88
    :try_start_1
    iget-object v4, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v4, p2, v3, p4}, Landroid/view/LayoutInflater;->createView(Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 90
    sget-object v4, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sSuccessClassNamePrefixMap:Ljava/util/HashMap;

    invoke-virtual {v4, p2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_3

    :catch_0
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 98
    :cond_3
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v1, v3, :cond_6

    .line 99
    sget-boolean v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sDidCheckLayoutInflaterCreateViewExitFourArgMethod:Z
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-nez v1, :cond_4

    const/4 v1, 0x1

    .line 101
    :try_start_3
    const-class v3, Landroid/view/LayoutInflater;

    const-string v4, "createView"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v0

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const-class v6, Landroid/util/AttributeSet;

    const/4 v7, 0x3

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    .line 104
    :catch_1
    :try_start_4
    sput-boolean v0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sCanUseCreateViewFourArguments:Z

    .line 106
    :goto_2
    sput-boolean v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sDidCheckLayoutInflaterCreateViewExitFourArgMethod:Z

    .line 108
    :cond_4
    sget-boolean v1, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->sCanUseCreateViewFourArguments:Z

    if-eqz v1, :cond_5

    .line 109
    iget-object v1, p0, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->mOriginLayoutInflater:Landroid/view/LayoutInflater;

    invoke-virtual {v1, p3, p2, v2, p4}, Landroid/view/LayoutInflater;->createView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 111
    :cond_5
    invoke-direct {p0, p2, p3, p4}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->originCreateViewForLowSDK(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 114
    :cond_6
    invoke-direct {p0, p2, p3, p4}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->originCreateViewForLowSDK(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception p3

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to inflate view "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "; error: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array p3, v0, [Ljava/lang/Object;

    const-string v0, "QMUISkin"

    invoke-static {v0, p2, p3}, Lcom/qmuiteam/qmui/QMUILog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :catch_3
    :cond_7
    :goto_3
    if-eqz p1, :cond_9

    .line 125
    invoke-static {}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->acquire()Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    move-result-object p2

    .line 126
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p0, p3, p4, p2}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->getSkinValueFromAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    .line 127
    invoke-virtual {p2}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_8

    .line 128
    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    .line 130
    :cond_8
    invoke-static {p2}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->release(Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    :cond_9
    return-object p1
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 151
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinLayoutInflaterFactory;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
