.class public Lcom/dsfish/pet/PetService;
.super Landroid/app/Service;
.source "PetService.java"

# interfaces
.implements Lcom/dsfish/pet/PetView$Host;


# static fields
.field public static final CH_ID:Ljava/lang/String; = "dspet_pet"

.field public static final NOTIF_ID:I = 0x3ea


# instance fields
.field private brain:Ljava/lang/Runnable;

.field private dead:Z

.field private handler:Landroid/os/Handler;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private petSize:I

.field private petView:Lcom/dsfish/pet/PetView;

.field private sh:I

.field private soundPool:Landroid/media/SoundPool;

.field private sw:I

.field private tapSoundId:I

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dsfish/pet/PetService;->handler:Landroid/os/Handler;

    .line 30
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dsfish/pet/PetService;->dead:Z

    .line 33
    iput v0, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    return-void
.end method

.method static synthetic access$000(Lcom/dsfish/pet/PetService;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lcom/dsfish/pet/PetService;->dead:Z

    return p0
.end method

.method static synthetic access$100(Lcom/dsfish/pet/PetService;)Lcom/dsfish/pet/PetView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/dsfish/pet/PetService;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/dsfish/pet/PetService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private initSound()V
    .locals 9

    .line 70
    const-string v0, "tap.wav"

    const-string v1, "DSPetTap"

    .line 72
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 73
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 74
    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 75
    invoke-virtual {v3}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 76
    new-instance v5, Landroid/media/SoundPool$Builder;

    invoke-direct {v5}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v3

    iput-object v3, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 78
    :try_start_1
    invoke-virtual {p0}, Lcom/dsfish/pet/PetService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v5

    invoke-virtual {v3, v5, v4}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I

    move-result v3

    iput v3, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    .line 79
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "openFd OK id="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 92
    goto :goto_1

    .line 80
    :catchall_0
    move-exception v3

    .line 81
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "openFd failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {p0}, Lcom/dsfish/pet/PetService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 83
    :try_start_3
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lcom/dsfish/pet/PetService;->getCacheDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 85
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 87
    :goto_0
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v0, v6, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 88
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 89
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 90
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v4}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cache OK id="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v2, v3

    .line 97
    :goto_1
    if-eqz v2, :cond_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 93
    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v3, v2

    .line 94
    :goto_2
    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initSound fatal: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iput-object v2, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 97
    if-eqz v3, :cond_1

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 98
    nop

    .line 99
    :cond_1
    :goto_3
    return-void

    .line 97
    :catchall_3
    move-exception v0

    if-eqz v3, :cond_2

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_4

    :catch_1
    move-exception v1

    .line 98
    :cond_2
    :goto_4
    throw v0
.end method

.method private playTap()V
    .locals 7

    .line 101
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/dsfish/pet/PetService;->tapSoundId:I

    if-eqz v1, :cond_0

    .line 102
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    :try_start_0
    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 104
    :cond_0
    :goto_0
    return-void
.end method

.method private startBrain()V
    .locals 4

    .line 130
    new-instance v0, Lcom/dsfish/pet/PetService$1;

    invoke-direct {v0, p0}, Lcom/dsfish/pet/PetService$1;-><init>(Lcom/dsfish/pet/PetService;)V

    iput-object v0, p0, Lcom/dsfish/pet/PetService;->brain:Ljava/lang/Runnable;

    .line 151
    iget-object v1, p0, Lcom/dsfish/pet/PetService;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 152
    return-void
.end method

.method private startForegroundCompat()V
    .locals 5

    .line 106
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 107
    nop

    .line 108
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "DS_pet"

    const-string v3, "dspet_pet"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v2, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 109
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 110
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 113
    nop

    .line 114
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    const-string v1, "DS_pet \u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 119
    const-string v2, "\u70b9\u51fb\u56fe\u6807\u53ef\u56de\u5230\u5e94\u7528"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 120
    const v2, 0x1080039

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 121
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 122
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const/16 v3, 0x3ea

    if-lt v1, v2, :cond_0

    .line 123
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v3, v0, v1}, Lcom/dsfish/pet/PetService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/dsfish/pet/PetService;->startForeground(ILandroid/app/Notification;)V

    .line 127
    :goto_0
    return-void
.end method


# virtual methods
.method public getScreen()[I
    .locals 2

    .line 155
    iget v0, p0, Lcom/dsfish/pet/PetService;->sw:I

    iget v1, p0, Lcom/dsfish/pet/PetService;->sh:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method public getWinPos()[I
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method public getWinSizeH()I
    .locals 1

    .line 170
    iget v0, p0, Lcom/dsfish/pet/PetService;->petSize:I

    return v0
.end method

.method public getWinSizeW()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/dsfish/pet/PetService;->petSize:I

    return v0
.end method

.method public moveWin(II)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 164
    iget-object p1, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 165
    iget-object p1, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dsfish/pet/PetView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 166
    :try_start_0
    iget-object p1, p0, Lcom/dsfish/pet/PetService;->wm:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    iget-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 168
    :cond_0
    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 203
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 7

    .line 36
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 37
    invoke-direct {p0}, Lcom/dsfish/pet/PetService;->startForegroundCompat()V

    .line 38
    invoke-direct {p0}, Lcom/dsfish/pet/PetService;->initSound()V

    .line 39
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/dsfish/pet/PetService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/dsfish/pet/PetService;->wm:Landroid/view/WindowManager;

    .line 40
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 41
    iget-object v1, p0, Lcom/dsfish/pet/PetService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 42
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/dsfish/pet/PetService;->sw:I

    .line 43
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/dsfish/pet/PetService;->sh:I

    .line 44
    iget v0, p0, Lcom/dsfish/pet/PetService;->sw:I

    int-to-float v0, v0

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/dsfish/pet/PetService;->petSize:I

    .line 45
    new-instance v0, Lcom/dsfish/pet/PetView;

    invoke-direct {v0, p0, p0}, Lcom/dsfish/pet/PetView;-><init>(Landroid/content/Context;Lcom/dsfish/pet/PetView$Host;)V

    iput-object v0, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    .line 46
    nop

    .line 47
    const/16 v4, 0x7f6

    .line 49
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/dsfish/pet/PetService;->petSize:I

    const/16 v5, 0x208

    const/4 v6, -0x3

    move-object v1, v0

    move v2, v3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 55
    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 56
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/dsfish/pet/PetService;->sw:I

    iget v2, p0, Lcom/dsfish/pet/PetService;->petSize:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x14

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 57
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/dsfish/pet/PetService;->sh:I

    iget v2, p0, Lcom/dsfish/pet/PetService;->petSize:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    iget-object v2, p0, Lcom/dsfish/pet/PetService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    nop

    .line 66
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->start()V

    .line 67
    invoke-direct {p0}, Lcom/dsfish/pet/PetService;->startBrain()V

    .line 68
    return-void

    .line 60
    :catch_0
    move-exception v0

    .line 61
    const-string v0, "\u6d6e\u7a97\u6743\u9650\u4e0d\u53ef\u7528"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 62
    invoke-virtual {p0}, Lcom/dsfish/pet/PetService;->stopSelf()V

    .line 63
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 189
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dsfish/pet/PetService;->dead:Z

    .line 190
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 191
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {v0}, Lcom/dsfish/pet/PetView;->stop()V

    .line 193
    :try_start_0
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 194
    :goto_0
    iput-object v1, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_1

    .line 197
    :try_start_1
    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 198
    :goto_1
    iput-object v1, p0, Lcom/dsfish/pet/PetService;->soundPool:Landroid/media/SoundPool;

    .line 200
    :cond_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 201
    return-void
.end method

.method public onLongPress()V
    .locals 0

    .line 181
    invoke-virtual {p0}, Lcom/dsfish/pet/PetService;->stopSelf()V

    .line 182
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 185
    const/4 p1, 0x1

    return p1
.end method

.method public onTap()V
    .locals 5

    .line 173
    invoke-direct {p0}, Lcom/dsfish/pet/PetService;->playTap()V

    .line 174
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->petView:Lcom/dsfish/pet/PetView;

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    const/high16 v1, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {v0, v1}, Lcom/dsfish/pet/PetView;->walkTo(F)V

    .line 175
    iget-object v0, p0, Lcom/dsfish/pet/PetService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dsfish/pet/PetService$2;

    invoke-direct {v1, p0}, Lcom/dsfish/pet/PetService$2;-><init>(Lcom/dsfish/pet/PetService;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 178
    return-void
.end method
