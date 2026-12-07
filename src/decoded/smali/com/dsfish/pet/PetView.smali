.class public Lcom/dsfish/pet/PetView;
.super Landroid/view/View;
.source "PetView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dsfish/pet/PetView$Host;
    }
.end annotation


# static fields
.field public static final ST_DRAG:I = 0x2

.field public static final ST_FLOAT:I = 0x3

.field public static final ST_IDLE:I = 0x0

.field public static final ST_LIE:I = 0x4

.field public static final ST_VANISH:I = 0x5

.field public static final ST_WALK:I = 0x1


# instance fields
.field private alpha:F

.field private downRawX:F

.field private downRawY:F

.field private downTime:J

.field private dragging:Z

.field private facingLeft:Z

.field private floatBaseY:F

.field private floatT:F

.field private floorY:F

.field private gravity:F

.field private grounded:Z

.field private handler:Landroid/os/Handler;

.field private host:Lcom/dsfish/pet/PetView$Host;

.field private lieT:F

.field private frames:[Landroid/graphics/Bitmap;

.field private frameCount:I

.field private curGroup:I

.field private animStart:J

.field private final matrix:Landroid/graphics/Matrix;

.field private moved:Z

.field private final paint:Landroid/graphics/Paint;

.field private pose:I

.field private poses:[Landroid/graphics/Bitmap;

.field private startWinX:F

.field private startWinY:F

.field private state:I

.field private tick:Ljava/lang/Runnable;

.field private vanishPhase:I

.field private vanishT:F

.field private vx:F

.field private vy:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/dsfish/pet/PetView$Host;)V
    .locals 4

    .line 52
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    const/4 p1, 0x4

    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/dsfish/pet/PetView;->poses:[Landroid/graphics/Bitmap;

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/dsfish/pet/PetView;->paint:Landroid/graphics/Paint;

    .line 21
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    .line 22
    const/4 p1, 0x0

    iput p1, p0, Lcom/dsfish/pet/PetView;->state:I

    .line 23
    iput p1, p0, Lcom/dsfish/pet/PetView;->pose:I

    .line 24
    iput-boolean p1, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    .line 25
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/dsfish/pet/PetView;->alpha:F

    .line 27
    const v1, 0x3f0ccccd    # 0.55f

    iput v1, p0, Lcom/dsfish/pet/PetView;->gravity:F

    .line 28
    const/4 v1, 0x0

    iput v1, p0, Lcom/dsfish/pet/PetView;->vx:F

    iput v1, p0, Lcom/dsfish/pet/PetView;->vy:F

    .line 30
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    .line 32
    iput v1, p0, Lcom/dsfish/pet/PetView;->floatT:F

    .line 35
    iput v1, p0, Lcom/dsfish/pet/PetView;->lieT:F

    .line 37
    iput p1, p0, Lcom/dsfish/pet/PetView;->vanishPhase:I

    .line 38
    iput v1, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    .line 53
    iput-object p2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    .line 54
    const/4 p2, 0x0

    const/4 v1, 0x2

    invoke-virtual {p0, v1, p2}, Lcom/dsfish/pet/PetView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 55
    const/4 v0, -0x1

    iput v0, p0, Lcom/dsfish/pet/PetView;->curGroup:I

    .line 59
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/dsfish/pet/PetView;->handler:Landroid/os/Handler;

    .line 60
    new-instance p1, Lcom/dsfish/pet/PetView$1;

    invoke-direct {p1, p0}, Lcom/dsfish/pet/PetView$1;-><init>(Lcom/dsfish/pet/PetView;)V

    iput-object p1, p0, Lcom/dsfish/pet/PetView;->tick:Ljava/lang/Runnable;

    .line 67
    return-void
.end method

.method static synthetic access$000(Lcom/dsfish/pet/PetView;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/dsfish/pet/PetView;->step()V

    return-void
.end method

.method static synthetic access$100(Lcom/dsfish/pet/PetView;)Landroid/os/Handler;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/dsfish/pet/PetView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private clampX(II)I
    .locals 1

    .line 159
    if-gez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 160
    :cond_0
    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getWidth()I

    move-result v0

    sub-int/2addr p2, v0

    .line 161
    if-le p1, p2, :cond_1

    return p2

    .line 162
    :cond_1
    return p1
.end method

.method private loadGroup(I)V
    .locals 6

    if-eqz p1, :g0
    const/4 v0, 0x1
    if-eq p1, v0, :g1
    const/4 v0, 0x2
    if-eq p1, v0, :g2
    const/4 v0, 0x3
    if-eq p1, v0, :g3
    const/4 v0, 0x4
    if-eq p1, v0, :g4
    const/4 v0, 0x5
    if-eq p1, v0, :g5
    const/4 v0, 0x6
    if-eq p1, v0, :g6
    const/4 v0, 0x7
    if-eq p1, v0, :g7
    const/16 v0, 0x8
    if-eq p1, v0, :g8
    const/16 v0, 0x9
    if-eq p1, v0, :g9
    goto :g0

    :g0
    invoke-static {}, Lcom/dsfish/pet/PetView;->names0()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g1
    invoke-static {}, Lcom/dsfish/pet/PetView;->names1()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g2
    invoke-static {}, Lcom/dsfish/pet/PetView;->names2()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g3
    invoke-static {}, Lcom/dsfish/pet/PetView;->names3()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g4
    invoke-static {}, Lcom/dsfish/pet/PetView;->names4()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g5
    invoke-static {}, Lcom/dsfish/pet/PetView;->names5()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g6
    invoke-static {}, Lcom/dsfish/pet/PetView;->names6()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g7
    invoke-static {}, Lcom/dsfish/pet/PetView;->names7()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g8
    invoke-static {}, Lcom/dsfish/pet/PetView;->names8()[Ljava/lang/String;
    move-result-object v0
    goto :have

    :g9
    invoke-static {}, Lcom/dsfish/pet/PetView;->names9()[Ljava/lang/String;
    move-result-object v0

    :have
    if-eqz v0, :ret
    array-length v1, v0
    if-eqz v1, :ret

    new-array v2, v1, [Landroid/graphics/Bitmap;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v3
    iput-wide v3, p0, Lcom/dsfish/pet/PetView;->animStart:J
    iput v1, p0, Lcom/dsfish/pet/PetView;->frameCount:I

    const/4 v3, 0x0

    :loop
    if-ge v3, v1, :done
    aget-object v4, v0, v3
    invoke-direct {p0, v4}, Lcom/dsfish/pet/PetView;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v4
    aput-object v4, v2, v3
    add-int/lit8 v3, v3, 0x1
    goto :loop

    :done
    iput-object v2, p0, Lcom/dsfish/pet/PetView;->frames:[Landroid/graphics/Bitmap;

    :ret
    return-void
.end method

.method private curBmp()Landroid/graphics/Bitmap;
    .registers 9
    const/4 v5, 0x0
    iput v5, p0, Lcom/dsfish/pet/PetView;->curGroup:I
    invoke-direct {p0, v5}, Lcom/dsfish/pet/PetView;->loadGroup(I)V

    iget-object v0, p0, Lcom/dsfish/pet/PetView;->frames:[Landroid/graphics/Bitmap;
    if-eqz v0, :cond_40
    array-length v1, v0
    if-lez v1, :cond_40
    iget v2, p0, Lcom/dsfish/pet/PetView;->state:I
    if-gez v2, :cond_13
    const/4 v2, 0x0
    goto :goto_15
    :cond_13
    rem-int/lit8 v2, v2, 0xa
    :goto_15
    iget v3, p0, Lcom/dsfish/pet/PetView;->curGroup:I
    if-eq v3, v2, :cond_25
    iput v2, p0, Lcom/dsfish/pet/PetView;->curGroup:I
    invoke-direct {p0, v2}, Lcom/dsfish/pet/PetView;->loadGroup(I)V
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->frames:[Landroid/graphics/Bitmap;
    if-eqz v0, :cond_40
    array-length v1, v0
    if-lez v1, :cond_40
    :cond_25
    iget v2, p0, Lcom/dsfish/pet/PetView;->frameCount:I
    if-lez v2, :cond_40
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    iget-wide v6, p0, Lcom/dsfish/pet/PetView;->animStart:J
    sub-long/2addr v4, v6
    const-wide/16 v6, 0x40
    div-long/2addr v4, v6
    long-to-int v4, v4
    rem-int/2addr v4, v2
    if-gez v4, :cond_38
    const/4 v4, 0x0
    :cond_38
    if-lt v4, v1, :cond_3b
    const/4 v4, 0x0
    :cond_3b
    aget-object v0, v0, v4
    if-eqz v0, :cond_40
    return-object v0
    :cond_40
    const/4 v0, 0x0
    return-object v0
.end method


.method private load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 70
    :try_start_0
    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 71
    :catch_0
    move-exception p1

    .line 72
    const/4 p1, 0x0

    return-object p1
.end method

.method private setPetAlpha(F)V
    .locals 2

    .line 89
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/dsfish/pet/PetView;->alpha:F

    .line 90
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 91
    return-void
.end method

.method private step()V
    .locals 11

    .line 93
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v0}, Lcom/dsfish/pet/PetView$Host;->getScreen()[I

    move-result-object v0

    .line 94
    const/4 v1, 0x1

    aget v2, v0, v1

    .line 95
    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iput v2, p0, Lcom/dsfish/pet/PetView;->floorY:F

    .line 96
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v2}, Lcom/dsfish/pet/PetView$Host;->getWinPos()[I

    move-result-object v2

    .line 97
    iget-boolean v3, p0, Lcom/dsfish/pet/PetView;->dragging:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iput-boolean v4, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    return-void

    .line 98
    :cond_0
    iget v3, p0, Lcom/dsfish/pet/PetView;->state:I

    const/4 v5, 0x0

    packed-switch v3, :pswitch_data_0

    .line 136
    iget-boolean v6, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    if-nez v6, :cond_5

    .line 137
    iget v3, p0, Lcom/dsfish/pet/PetView;->vy:F

    iget v6, p0, Lcom/dsfish/pet/PetView;->gravity:F

    add-float/2addr v3, v6

    iput v3, p0, Lcom/dsfish/pet/PetView;->vy:F

    .line 138
    aget v6, v2, v1

    int-to-float v6, v6

    add-float/2addr v6, v3

    .line 139
    iget v3, p0, Lcom/dsfish/pet/PetView;->floorY:F

    cmpl-float v7, v6, v3

    if-ltz v7, :cond_4

    .line 140
    iput v5, p0, Lcom/dsfish/pet/PetView;->vy:F

    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    .line 141
    invoke-virtual {p0, v4}, Lcom/dsfish/pet/PetView;->setState(I)V

    move v6, v3

    goto/16 :goto_0

    .line 116
    :pswitch_0
    iget v2, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    const v3, 0x3da3d70a    # 0.08f

    add-float/2addr v2, v3

    iput v2, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    .line 117
    iget v3, p0, Lcom/dsfish/pet/PetView;->vanishPhase:I

    const/high16 v6, 0x3f800000    # 1.0f

    if-nez v3, :cond_1

    .line 118
    sub-float v2, v6, v2

    invoke-direct {p0, v2}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    .line 119
    iget v2, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    cmpl-float v2, v2, v6

    if-ltz v2, :cond_a

    .line 121
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    aget v0, v0, v4

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getWidth()I

    move-result v4

    sub-int/2addr v0, v4

    int-to-double v7, v0

    mul-double/2addr v2, v7

    double-to-int v0, v2

    .line 122
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    iget v4, p0, Lcom/dsfish/pet/PetView;->floorY:F

    const/high16 v7, 0x42700000    # 60.0f

    sub-float/2addr v4, v7

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v4, v7

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    float-to-double v6, v4

    mul-double/2addr v2, v6

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    add-double/2addr v2, v6

    double-to-int v2, v2

    .line 123
    iget-object v3, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v3, v0, v2}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 124
    iput v1, p0, Lcom/dsfish/pet/PetView;->vanishPhase:I

    iput v5, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    .line 125
    goto/16 :goto_2

    .line 127
    :cond_1
    invoke-direct {p0, v2}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    .line 128
    iget v0, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    cmpl-float v0, v0, v6

    if-ltz v0, :cond_a

    .line 129
    invoke-direct {p0, v6}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    .line 130
    invoke-virtual {p0, v4}, Lcom/dsfish/pet/PetView;->setState(I)V

    goto/16 :goto_2

    .line 110
    :pswitch_1
    iget v1, p0, Lcom/dsfish/pet/PetView;->lieT:F

    const v3, 0x3cf5c28f    # 0.03f

    add-float/2addr v1, v3

    iput v1, p0, Lcom/dsfish/pet/PetView;->lieT:F

    .line 111
    aget v2, v2, v4

    int-to-double v2, v2

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide v7, 0x3fe99999a0000000L    # 0.800000011920929

    mul-double/2addr v5, v7

    add-double/2addr v2, v5

    double-to-int v1, v2

    .line 112
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    aget v0, v0, v4

    invoke-direct {p0, v1, v0}, Lcom/dsfish/pet/PetView;->clampX(II)I

    move-result v0

    iget v1, p0, Lcom/dsfish/pet/PetView;->floorY:F

    float-to-int v1, v1

    invoke-interface {v2, v0, v1}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 113
    goto/16 :goto_2

    .line 100
    :pswitch_2
    iget v1, p0, Lcom/dsfish/pet/PetView;->floatT:F

    const v3, 0x3d0f5c29    # 0.035f

    add-float/2addr v1, v3

    iput v1, p0, Lcom/dsfish/pet/PetView;->floatT:F

    .line 101
    iget v3, p0, Lcom/dsfish/pet/PetView;->floatBaseY:F

    float-to-double v5, v3

    float-to-double v7, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4044000000000000L    # 40.0

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    double-to-int v1, v5

    .line 102
    aget v2, v2, v4

    int-to-double v2, v2

    iget v5, p0, Lcom/dsfish/pet/PetView;->floatT:F

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide v7, 0x3ff3333340000000L    # 1.2000000476837158

    mul-double/2addr v5, v7

    add-double/2addr v2, v5

    double-to-int v2, v2

    .line 103
    aget v0, v0, v4

    invoke-direct {p0, v2, v0}, Lcom/dsfish/pet/PetView;->clampX(II)I

    move-result v0

    .line 104
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_2

    move v1, v2

    .line 105
    :cond_2
    int-to-float v2, v1

    iget v3, p0, Lcom/dsfish/pet/PetView;->floorY:F

    const/high16 v4, 0x43480000    # 200.0f

    sub-float v4, v3, v4

    cmpl-float v2, v2, v4

    if-lez v2, :cond_3

    float-to-int v1, v3

    add-int/lit16 v1, v1, -0xc8

    .line 106
    :cond_3
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v2, v0, v1}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 107
    goto :goto_2

    .line 143
    :cond_4
    :goto_0
    aget v1, v2, v4

    int-to-float v1, v1

    iget v2, p0, Lcom/dsfish/pet/PetView;->vx:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 144
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    aget v0, v0, v4

    invoke-direct {p0, v1, v0}, Lcom/dsfish/pet/PetView;->clampX(II)I

    move-result v0

    float-to-int v1, v6

    invoke-interface {v2, v0, v1}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 145
    iget v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    const v1, 0x3f70a3d7    # 0.94f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 146
    return-void

    .line 148
    :cond_5
    if-ne v3, v1, :cond_a

    .line 149
    aget v2, v2, v4

    int-to-float v2, v2

    iget v3, p0, Lcom/dsfish/pet/PetView;->vx:F

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 150
    if-gez v2, :cond_6

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iput v2, p0, Lcom/dsfish/pet/PetView;->vx:F

    iput-boolean v4, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    move v2, v4

    .line 151
    :cond_6
    aget v3, v0, v4

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getWidth()I

    move-result v6

    sub-int/2addr v3, v6

    if-le v2, v3, :cond_7

    aget v0, v0, v4

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getWidth()I

    move-result v2

    sub-int v2, v0, v2

    iget v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    neg-float v0, v0

    iput v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    .line 152
    :cond_7
    iget v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    cmpg-float v3, v0, v5

    if-gez v3, :cond_8

    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    goto :goto_1

    :cond_8
    cmpl-float v0, v0, v5

    if-lez v0, :cond_9

    iput-boolean v4, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    .line 153
    :cond_9
    :goto_1
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    iget v1, p0, Lcom/dsfish/pet/PetView;->floorY:F

    float-to-int v1, v1

    invoke-interface {v0, v2, v1}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 157
    :cond_a
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public drop()V
    .locals 1

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dsfish/pet/PetView;->vy:F

    return-void
.end method

.method public idle()V
    .locals 1

    .line 181
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetView;->setState(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 185
    invoke-direct {p0}, Lcom/dsfish/pet/PetView;->curBmp()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 186
    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getHeight()I

    move-result v2

    .line 188
    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v1, v3

    .line 189
    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    .line 190
    iget-object v5, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 191
    iget v5, p0, Lcom/dsfish/pet/PetView;->state:I

    const/4 v6, 0x4

    if-ne v5, v6, :cond_1

    .line 193
    iget-object v5, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    div-float/2addr v2, v6

    const/high16 v6, -0x3f000000    # -8.0f

    invoke-virtual {v5, v6, v1, v2}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 194
    iget-object v1, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v4, v2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_0

    .line 195
    :cond_1
    iget-boolean v2, p0, Lcom/dsfish/pet/PetView;->facingLeft:Z

    if-eqz v2, :cond_2

    .line 196
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    neg-float v3, v3

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 197
    iget-object v2, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 199
    :cond_2
    iget-object v1, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 201
    :goto_0
    iget-object v1, p0, Lcom/dsfish/pet/PetView;->matrix:Landroid/graphics/Matrix;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v3

    long-to-float v3, v3

    const/high16 v4, 0x43960000    # 300.0f
    div-float/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f
    div-float/2addr v3, v4

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D
    move-result-wide v5

    double-to-float v3, v5

    const/high16 v4, 0x41000000    # 8.0f
    mul-float/2addr v3, v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    long-to-float v4, v4
    const/high16 v5, 0x44160000    # 600.0f
    div-float/2addr v4, v5
    float-to-double v5, v4
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D
    move-result-wide v5
    double-to-float v4, v5
    const/high16 v5, 0x41a00000    # 20.0f
    mul-float/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, p0, Lcom/dsfish/pet/PetView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 202
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 205
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 251
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 219
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v3, p0, Lcom/dsfish/pet/PetView;->downRawX:F

    sub-float/2addr v0, v3

    .line 220
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Lcom/dsfish/pet/PetView;->downRawY:F

    sub-float/2addr p1, v3

    .line 221
    iget-boolean v3, p0, Lcom/dsfish/pet/PetView;->moved:Z

    if-nez v3, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    .line 222
    :cond_0
    iput-boolean v2, p0, Lcom/dsfish/pet/PetView;->moved:Z

    .line 223
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lcom/dsfish/pet/PetView;->setState(I)V

    .line 225
    :cond_1
    iget-boolean v3, p0, Lcom/dsfish/pet/PetView;->moved:Z

    if-eqz v3, :cond_4

    .line 226
    iget-object v3, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v3}, Lcom/dsfish/pet/PetView$Host;->getScreen()[I

    move-result-object v3

    .line 227
    iget v4, p0, Lcom/dsfish/pet/PetView;->startWinX:F

    add-float/2addr v4, v0

    float-to-int v0, v4

    .line 228
    iget v4, p0, Lcom/dsfish/pet/PetView;->startWinY:F

    add-float/2addr v4, p1

    float-to-int p1, v4

    .line 229
    aget v4, v3, v1

    invoke-direct {p0, v0, v4}, Lcom/dsfish/pet/PetView;->clampX(II)I

    move-result v0

    .line 230
    if-gez p1, :cond_2

    goto :goto_0

    :cond_2
    move v1, p1

    .line 231
    :goto_0
    aget p1, v3, v2

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getHeight()I

    move-result v4

    sub-int/2addr p1, v4

    if-le v1, p1, :cond_3

    aget p1, v3, v2

    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->getHeight()I

    move-result v1

    sub-int v1, p1, v1

    .line 232
    :cond_3
    iget-object p1, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {p1, v0, v1}, Lcom/dsfish/pet/PetView$Host;->moveWin(II)V

    .line 234
    :cond_4
    return v2

    .line 237
    :pswitch_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/dsfish/pet/PetView;->downTime:J

    sub-long/2addr v3, v5

    .line 238
    iget-boolean v0, p0, Lcom/dsfish/pet/PetView;->moved:Z

    if-nez v0, :cond_5

    const-wide/16 v5, 0x104

    cmp-long v3, v3, v5

    if-gez v3, :cond_5

    .line 239
    iget-object p1, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {p1}, Lcom/dsfish/pet/PetView$Host;->onTap()V

    goto :goto_1

    .line 240
    :cond_5
    if-eqz v0, :cond_8

    .line 241
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/dsfish/pet/PetView;->downRawX:F

    sub-float/2addr p1, v0

    const v0, 0x3ca3d70a    # 0.02f

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 242
    const/high16 v0, 0x41900000    # 18.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_6

    iput v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 243
    :cond_6
    iget p1, p0, Lcom/dsfish/pet/PetView;->vx:F

    const/high16 v0, -0x3e700000    # -18.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_7

    iput v0, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 244
    :cond_7
    const/4 p1, 0x0

    iput p1, p0, Lcom/dsfish/pet/PetView;->vy:F

    .line 245
    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    .line 246
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    .line 248
    :cond_8
    :goto_1
    return v2

    .line 207
    :pswitch_2
    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->dragging:Z

    .line 208
    nop

    .line 209
    iput-boolean v1, p0, Lcom/dsfish/pet/PetView;->moved:Z

    .line 210
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/dsfish/pet/PetView;->downTime:J

    .line 211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/dsfish/pet/PetView;->downRawX:F

    .line 212
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/dsfish/pet/PetView;->downRawY:F

    .line 213
    iget-object p1, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {p1}, Lcom/dsfish/pet/PetView$Host;->getWinPos()[I

    move-result-object p1

    .line 214
    aget v0, p1, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/dsfish/pet/PetView;->startWinX:F

    .line 215
    aget p1, p1, v2

    int-to-float p1, p1

    iput p1, p0, Lcom/dsfish/pet/PetView;->startWinY:F

    .line 216
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setState(I)V
    .locals 6

    .line 165
    iget v0, p0, Lcom/dsfish/pet/PetView;->state:I

    if-ne v0, p1, :cond_0

    return-void

    .line 166
    :cond_0
    iput p1, p0, Lcom/dsfish/pet/PetView;->state:I

    .line 167
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    iget v2, p0, Lcom/dsfish/pet/PetView;->vx:F

    cmpl-float v2, v2, v1

    if-nez v2, :cond_2

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1

    const/high16 v2, -0x3fc00000    # -3.0f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x40400000    # 3.0f

    :goto_0
    iput v2, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 168
    :cond_2
    const/4 v2, 0x3

    if-ne p1, v2, :cond_3

    iput v1, p0, Lcom/dsfish/pet/PetView;->floatT:F

    iget-object v2, p0, Lcom/dsfish/pet/PetView;->host:Lcom/dsfish/pet/PetView$Host;

    invoke-interface {v2}, Lcom/dsfish/pet/PetView$Host;->getWinPos()[I

    move-result-object v2

    aget v0, v2, v0

    int-to-float v0, v0

    iput v0, p0, Lcom/dsfish/pet/PetView;->floatBaseY:F

    .line 169
    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    iput v1, p0, Lcom/dsfish/pet/PetView;->lieT:F

    .line 170
    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    const/4 p1, 0x0

    iput p1, p0, Lcom/dsfish/pet/PetView;->vanishPhase:I

    iput v1, p0, Lcom/dsfish/pet/PetView;->vanishT:F

    .line 171
    :cond_5
    invoke-virtual {p0}, Lcom/dsfish/pet/PetView;->invalidate()V

    .line 172
    return-void
.end method

.method public start()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsfish/pet/PetView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsfish/pet/PetView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 78
    return-void
.end method

.method public startFloat()V
    .locals 1

    .line 173
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetView;->setState(I)V

    return-void
.end method

.method public startLie()V
    .locals 1

    .line 174
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dsfish/pet/PetView;->grounded:Z

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetView;->setState(I)V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/dsfish/pet/PetView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsfish/pet/PetView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    return-void
.end method

.method public teleport()V
    .locals 1

    .line 175
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetView;->setState(I)V

    return-void
.end method

.method public walkTo(F)V
    .locals 1

    .line 177
    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    const/high16 p1, 0x40400000    # 3.0f

    goto :goto_0

    :cond_0
    const/high16 p1, -0x3fc00000    # -3.0f

    :goto_0
    iput p1, p0, Lcom/dsfish/pet/PetView;->vx:F

    .line 178
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/dsfish/pet/PetView;->setPetAlpha(F)V

    .line 179
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/dsfish/pet/PetView;->setState(I)V

    .line 180
    return-void
.end method

.method public static names0()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x37
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g00_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g00_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g00_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g00_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g00_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g00_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g00_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g00_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g00_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g00_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g00_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g00_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g00_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g00_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g00_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g00_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g00_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g00_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g00_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g00_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g00_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g00_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g00_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g00_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g00_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g00_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g00_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g00_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g00_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g00_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g00_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g00_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g00_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g00_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g00_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g00_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g00_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g00_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g00_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g00_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g00_040.png"
    aput-object v2, v0, v1
    const/16 v1, 0x29
    const-string v2, "g00_041.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2a
    const-string v2, "g00_042.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2b
    const-string v2, "g00_043.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2c
    const-string v2, "g00_044.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2d
    const-string v2, "g00_045.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2e
    const-string v2, "g00_046.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2f
    const-string v2, "g00_047.png"
    aput-object v2, v0, v1
    const/16 v1, 0x30
    const-string v2, "g00_048.png"
    aput-object v2, v0, v1
    const/16 v1, 0x31
    const-string v2, "g00_049.png"
    aput-object v2, v0, v1
    const/16 v1, 0x32
    const-string v2, "g00_050.png"
    aput-object v2, v0, v1
    const/16 v1, 0x33
    const-string v2, "g00_051.png"
    aput-object v2, v0, v1
    const/16 v1, 0x34
    const-string v2, "g00_052.png"
    aput-object v2, v0, v1
    const/16 v1, 0x35
    const-string v2, "g00_053.png"
    aput-object v2, v0, v1
    const/16 v1, 0x36
    const-string v2, "g00_054.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names1()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x2d
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g01_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g01_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g01_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g01_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g01_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g01_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g01_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g01_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g01_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g01_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g01_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g01_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g01_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g01_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g01_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g01_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g01_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g01_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g01_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g01_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g01_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g01_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g01_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g01_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g01_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g01_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g01_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g01_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g01_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g01_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g01_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g01_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g01_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g01_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g01_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g01_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g01_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g01_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g01_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g01_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g01_040.png"
    aput-object v2, v0, v1
    const/16 v1, 0x29
    const-string v2, "g01_041.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2a
    const-string v2, "g01_042.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2b
    const-string v2, "g01_043.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2c
    const-string v2, "g01_044.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names2()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x4b
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g02_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g02_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g02_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g02_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g02_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g02_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g02_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g02_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g02_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g02_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g02_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g02_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g02_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g02_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g02_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g02_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g02_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g02_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g02_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g02_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g02_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g02_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g02_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g02_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g02_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g02_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g02_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g02_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g02_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g02_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g02_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g02_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g02_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g02_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g02_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g02_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g02_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g02_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g02_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g02_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g02_040.png"
    aput-object v2, v0, v1
    const/16 v1, 0x29
    const-string v2, "g02_041.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2a
    const-string v2, "g02_042.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2b
    const-string v2, "g02_043.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2c
    const-string v2, "g02_044.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2d
    const-string v2, "g02_045.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2e
    const-string v2, "g02_046.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2f
    const-string v2, "g02_047.png"
    aput-object v2, v0, v1
    const/16 v1, 0x30
    const-string v2, "g02_048.png"
    aput-object v2, v0, v1
    const/16 v1, 0x31
    const-string v2, "g02_049.png"
    aput-object v2, v0, v1
    const/16 v1, 0x32
    const-string v2, "g02_050.png"
    aput-object v2, v0, v1
    const/16 v1, 0x33
    const-string v2, "g02_051.png"
    aput-object v2, v0, v1
    const/16 v1, 0x34
    const-string v2, "g02_052.png"
    aput-object v2, v0, v1
    const/16 v1, 0x35
    const-string v2, "g02_053.png"
    aput-object v2, v0, v1
    const/16 v1, 0x36
    const-string v2, "g02_054.png"
    aput-object v2, v0, v1
    const/16 v1, 0x37
    const-string v2, "g02_055.png"
    aput-object v2, v0, v1
    const/16 v1, 0x38
    const-string v2, "g02_056.png"
    aput-object v2, v0, v1
    const/16 v1, 0x39
    const-string v2, "g02_057.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3a
    const-string v2, "g02_058.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3b
    const-string v2, "g02_059.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3c
    const-string v2, "g02_060.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3d
    const-string v2, "g02_061.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3e
    const-string v2, "g02_062.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3f
    const-string v2, "g02_063.png"
    aput-object v2, v0, v1
    const/16 v1, 0x40
    const-string v2, "g02_064.png"
    aput-object v2, v0, v1
    const/16 v1, 0x41
    const-string v2, "g02_065.png"
    aput-object v2, v0, v1
    const/16 v1, 0x42
    const-string v2, "g02_066.png"
    aput-object v2, v0, v1
    const/16 v1, 0x43
    const-string v2, "g02_067.png"
    aput-object v2, v0, v1
    const/16 v1, 0x44
    const-string v2, "g02_068.png"
    aput-object v2, v0, v1
    const/16 v1, 0x45
    const-string v2, "g02_069.png"
    aput-object v2, v0, v1
    const/16 v1, 0x46
    const-string v2, "g02_070.png"
    aput-object v2, v0, v1
    const/16 v1, 0x47
    const-string v2, "g02_071.png"
    aput-object v2, v0, v1
    const/16 v1, 0x48
    const-string v2, "g02_072.png"
    aput-object v2, v0, v1
    const/16 v1, 0x49
    const-string v2, "g02_073.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4a
    const-string v2, "g02_074.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names3()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x24
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g03_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g03_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g03_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g03_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g03_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g03_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g03_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g03_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g03_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g03_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g03_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g03_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g03_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g03_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g03_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g03_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g03_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g03_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g03_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g03_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g03_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g03_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g03_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g03_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g03_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g03_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g03_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g03_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g03_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g03_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g03_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g03_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g03_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g03_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g03_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g03_035.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names4()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x23
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g04_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g04_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g04_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g04_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g04_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g04_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g04_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g04_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g04_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g04_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g04_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g04_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g04_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g04_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g04_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g04_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g04_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g04_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g04_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g04_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g04_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g04_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g04_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g04_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g04_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g04_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g04_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g04_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g04_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g04_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g04_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g04_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g04_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g04_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g04_034.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names5()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x31
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g05_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g05_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g05_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g05_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g05_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g05_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g05_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g05_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g05_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g05_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g05_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g05_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g05_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g05_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g05_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g05_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g05_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g05_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g05_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g05_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g05_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g05_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g05_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g05_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g05_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g05_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g05_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g05_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g05_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g05_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g05_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g05_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g05_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g05_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g05_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g05_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g05_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g05_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g05_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g05_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g05_040.png"
    aput-object v2, v0, v1
    const/16 v1, 0x29
    const-string v2, "g05_041.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2a
    const-string v2, "g05_042.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2b
    const-string v2, "g05_043.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2c
    const-string v2, "g05_044.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2d
    const-string v2, "g05_045.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2e
    const-string v2, "g05_046.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2f
    const-string v2, "g05_047.png"
    aput-object v2, v0, v1
    const/16 v1, 0x30
    const-string v2, "g05_048.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names6()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x21
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g06_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g06_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g06_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g06_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g06_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g06_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g06_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g06_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g06_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g06_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g06_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g06_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g06_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g06_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g06_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g06_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g06_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g06_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g06_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g06_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g06_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g06_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g06_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g06_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g06_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g06_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g06_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g06_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g06_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g06_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g06_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g06_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g06_032.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names7()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x26
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g07_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g07_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g07_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g07_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g07_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g07_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g07_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g07_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g07_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g07_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g07_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g07_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g07_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g07_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g07_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g07_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g07_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g07_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g07_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g07_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g07_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g07_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g07_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g07_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g07_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g07_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g07_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g07_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g07_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g07_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g07_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g07_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g07_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g07_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g07_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g07_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g07_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g07_037.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names8()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x31
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g08_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g08_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g08_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g08_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g08_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g08_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g08_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g08_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g08_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g08_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g08_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g08_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g08_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g08_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g08_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g08_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g08_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g08_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g08_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g08_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g08_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g08_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g08_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g08_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g08_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g08_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g08_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g08_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g08_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g08_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g08_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g08_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g08_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g08_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g08_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g08_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g08_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g08_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g08_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g08_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g08_040.png"
    aput-object v2, v0, v1
    const/16 v1, 0x29
    const-string v2, "g08_041.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2a
    const-string v2, "g08_042.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2b
    const-string v2, "g08_043.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2c
    const-string v2, "g08_044.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2d
    const-string v2, "g08_045.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2e
    const-string v2, "g08_046.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2f
    const-string v2, "g08_047.png"
    aput-object v2, v0, v1
    const/16 v1, 0x30
    const-string v2, "g08_048.png"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static names9()[Ljava/lang/String;
    .locals 3
    const/16 v0, 0x29
    new-array v0, v0, [Ljava/lang/String;
    const/16 v1, 0x0
    const-string v2, "g09_000.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1
    const-string v2, "g09_001.png"
    aput-object v2, v0, v1
    const/16 v1, 0x2
    const-string v2, "g09_002.png"
    aput-object v2, v0, v1
    const/16 v1, 0x3
    const-string v2, "g09_003.png"
    aput-object v2, v0, v1
    const/16 v1, 0x4
    const-string v2, "g09_004.png"
    aput-object v2, v0, v1
    const/16 v1, 0x5
    const-string v2, "g09_005.png"
    aput-object v2, v0, v1
    const/16 v1, 0x6
    const-string v2, "g09_006.png"
    aput-object v2, v0, v1
    const/16 v1, 0x7
    const-string v2, "g09_007.png"
    aput-object v2, v0, v1
    const/16 v1, 0x8
    const-string v2, "g09_008.png"
    aput-object v2, v0, v1
    const/16 v1, 0x9
    const-string v2, "g09_009.png"
    aput-object v2, v0, v1
    const/16 v1, 0xa
    const-string v2, "g09_010.png"
    aput-object v2, v0, v1
    const/16 v1, 0xb
    const-string v2, "g09_011.png"
    aput-object v2, v0, v1
    const/16 v1, 0xc
    const-string v2, "g09_012.png"
    aput-object v2, v0, v1
    const/16 v1, 0xd
    const-string v2, "g09_013.png"
    aput-object v2, v0, v1
    const/16 v1, 0xe
    const-string v2, "g09_014.png"
    aput-object v2, v0, v1
    const/16 v1, 0xf
    const-string v2, "g09_015.png"
    aput-object v2, v0, v1
    const/16 v1, 0x10
    const-string v2, "g09_016.png"
    aput-object v2, v0, v1
    const/16 v1, 0x11
    const-string v2, "g09_017.png"
    aput-object v2, v0, v1
    const/16 v1, 0x12
    const-string v2, "g09_018.png"
    aput-object v2, v0, v1
    const/16 v1, 0x13
    const-string v2, "g09_019.png"
    aput-object v2, v0, v1
    const/16 v1, 0x14
    const-string v2, "g09_020.png"
    aput-object v2, v0, v1
    const/16 v1, 0x15
    const-string v2, "g09_021.png"
    aput-object v2, v0, v1
    const/16 v1, 0x16
    const-string v2, "g09_022.png"
    aput-object v2, v0, v1
    const/16 v1, 0x17
    const-string v2, "g09_023.png"
    aput-object v2, v0, v1
    const/16 v1, 0x18
    const-string v2, "g09_024.png"
    aput-object v2, v0, v1
    const/16 v1, 0x19
    const-string v2, "g09_025.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1a
    const-string v2, "g09_026.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1b
    const-string v2, "g09_027.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1c
    const-string v2, "g09_028.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1d
    const-string v2, "g09_029.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1e
    const-string v2, "g09_030.png"
    aput-object v2, v0, v1
    const/16 v1, 0x1f
    const-string v2, "g09_031.png"
    aput-object v2, v0, v1
    const/16 v1, 0x20
    const-string v2, "g09_032.png"
    aput-object v2, v0, v1
    const/16 v1, 0x21
    const-string v2, "g09_033.png"
    aput-object v2, v0, v1
    const/16 v1, 0x22
    const-string v2, "g09_034.png"
    aput-object v2, v0, v1
    const/16 v1, 0x23
    const-string v2, "g09_035.png"
    aput-object v2, v0, v1
    const/16 v1, 0x24
    const-string v2, "g09_036.png"
    aput-object v2, v0, v1
    const/16 v1, 0x25
    const-string v2, "g09_037.png"
    aput-object v2, v0, v1
    const/16 v1, 0x26
    const-string v2, "g09_038.png"
    aput-object v2, v0, v1
    const/16 v1, 0x27
    const-string v2, "g09_039.png"
    aput-object v2, v0, v1
    const/16 v1, 0x28
    const-string v2, "g09_040.png"
    aput-object v2, v0, v1
    return-object v0
.end method
