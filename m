Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272450;
	b=cHIgjqpM5aT9zwUs1do6ZCpNUFA9vgjd3PjW0/aagzoaYC4YmUuim0gySpICr+2D7Xbn
	 ytOFLqCSsPFB2ABntms/YDUglPkdrV9q8FREBU90JeOkU7wMuAMZEBG4zaDx8DXP0DlCp
	 zRVmCoMGvcLhgBRvuZLoxjOcrShojd848aA4NZLsLd0MeKvc7nfFPjwuRx/R4xSU98cu1
	 eBnD9Wg9k0mBmjMcF6lcJHxd0IG+MrPQiJvtw3pv4IxsLItR3Gy05hrQYEyoq5u02paAW
	 0BF0iQKxhYRn+7cTFk2d6olRAY43XM6cWsepzwcpKD0e0yYt1C8ugh+tJJnK3RnciUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
	b=cQjchwkjGK7Vzp6HTyg9kimE2MbKgl79pIiEHSvDQkCMWx1sgnpSbapAwUp5g2jt8e+i
	 NdcgqrmB1Ico/qh/ttl0C1nfxs8wyKpo40hdF2MTjKgHT/iiDJae2ak0mHQ2YgKkwnIAZ
	 LmJ1VWPsx2H9ZEGA8/iINrP6V2REoJEjMqzUvA4aNcWAdSMQjp1nauK6Ywn5QeTrkrHIu
	 SbSkhDcgnJGBltkchPVthbE/P1k8XQUXOthQaMFqSJR7QGbVMx4WbOXPO7pJo3CbNOZD9
	 MisrKd8IwRQ3izwh5GuEkJig+0FiAWP7m/0SzflqFRaU8hb4ylCj+LWbq4VAQtFrgxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOdcUeP6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BF3606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOdcUeP6
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so2315623e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272447; cv=none;
        d=google.com; s=arc-20260327;
        b=c4A/w8OYiGcRQEzq/AD8c1AG0KpPeEwZZ7xs9rmLQzmsgsUwSfrvKGdRkc15HvG7Fd
         EK4HjsI8AzOxArutFjeVeaHmHrf6goRMEGZ4ipidy+tdZD4QGViAiuxSIRIl4o5feIos
         4XlfWFKbY9WcGQPrfk44kslkqzVdAR1Ss2jUU1HjT2yvNf2+ycPAzLdAofRjGhLcBhZF
         xlgvNQ8ujd+A+WdGALdsFJWTfzqIR6dOavNus0bjXA0CexUL8ikDPqqgd1HF4Jm72MOS
         uKxaI0d1IUZ/pY5+vzs2hT1wanbbke+faehXYpzptLv8MLKJF85qRavnIugUTRwjlEaR
         UZQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        fh=uyJDSeh6fyV91w2HnMTwqhqQxsmqXbqo5bQR5jHkvNM=;
        b=srzk1GDlSs4pjWyH9MjHOfqRZugPYuYlmLZPObalbhY18O5yBah5aqe0jlwGzR3Hrp
         F46vvfbJRCtjS0+0Grs0XiXYaC3P2aw0AlY95JP8r+ZqrbLkDgW3mBiuoAUAaxHmXoaU
         EmidDw0nZcKIHOPPjDGTdAg3p5qIkRDbjQHXnjh4sHOMCdAyWElegABMHSX2+rM1cSGb
         lODKpZ1sVdhOAmzD1rIAVQTBP7s+eS8bTrFyV6hkO/Dv/7VBWViyYXQMDt6szgsaReuu
         ITzFPzUp4YyOUGOi5p4sI1KZkaivK8tdv051UrTOzcE38TnAz0Z2SOzjj0yt22GDbwXC
         pqMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272447; x=1797877247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        b=DOdcUeP6Jsuo/SPqPC46J3Uj9jf/IwG3pxDy7WC+VtK+75xYgl7tVRW8OS9G8lyuhc
         9+klAY3A4X5sjEkNBUdcPI3YTIh1S/wBJR35aw0cjgvbVuFfAa37es4/CqQlX7j/xh83
         o4/gW5lIicQSiy+KqjlpbT+ejVv1Ecmt8O7Rq8y1nbO3RE1WpUS2ABu1kRVR7TdQLH4A
         rHdfXHsVuEzk0AQKv2kTd8PDb2U2Igq8q4ookNRLTjRVWso8NfOs8zEP6+6g1hXwamJ0
         5A4Do22GWLPUxKbvQFOYk3ua8FrRxupjaP1N+nQ3lgqnG9LqiTA9T7VNfp4yLxiUNFpU
         YVYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272447; x=1797877247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        b=BPDUCi3ZtxE034cKXSB0JDlqkWNgcP6mSj2J0euTELwCgRhVUzaSNp8QDyEkc4qKF1
         tLyyKrYiAQ96gvsVZNP1O6zL+OK7ESqjxTD6nzoMLgY1VDzmneH4DV++ZXYW8W00d1u6
         dJ0wML8wb4g4ZJQ86DWJs/ga4eJfw0Tss8w0WdpFXwqk720Q07A/dYGVSwHJV5Pz+HF2
         sVRqj72bXLTMooTAnm8RfD3rTyeGzCF9czIuz/xHmhoon+NJNAkpJUzIeU7ZVSyR0vtg
         QTv3VU+IbISOyLUCejTYa/4VNYpxbUKcBA/wCEC1PEvg5me3uXKvBfh1ptYOlOIeyO48
         8+NQ==
X-Forwarded-Encrypted: i=1; AL+hErEh4n+jLuX6RIdMoEiPo5574xvttCAhMMxzSODigblkGBnehyN/E6yf5rCQRnoTLJvnTiDk6qx2evy58Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIGPKrK1EA64jbOu9KAJr9vddivksHL/se4B44EvBDCA2Qpm8N
	xkk4s6mGLHO1MwGcsOi44V5qOhsmlWmbt1n+fdoge5SevJ8CWWFcqFmzGj1GIX6mbN9ce4Vdtzn
	vWNFLpRF+EAYfQFKTDKYUiRDG5tUA5w==
X-Gm-Gg: AZFdTZcIAD961vsB8hjtyUb44bC5lgJgP0O4IiljngauO1+zXJogpG4cwd5IugrUJgd
	FDPmYts47qLVPIdpS+wactc62vEr2px+6MlCBuuoceShBXgK3jxjb4DMDK01cTAxLGEYCyoCbpU
	wvL+MTm+6pvEqmOKFwfJ801XiofwgcbakynM+22r/5VQwfVcUpf1aTu4h8fMMH6ZqxDs0w9UA46
	wZ05G54TmdN/CN2Mlev09nny1GowmeGOpt5fkuGlNHEeSAA7SVP0rKIM/EDhA+QVB1sh3WzSXBk
	A6MQL7A7AeE6Txn1NlK4Ix1vGEfD4PolyDfycl70JDyoZg+byHRX8LHeRHtozui2hGY6r9MisLO
	DyHnl2a2KsNdWZ5mXooDcdYlUCatl9ugAjxeqsXeElCZc062EaPdMpzbVPPWHz/79ApbRue8ovn
	ar5Wu+Ta6xNpeRXAnUKHYXvFjc84yze+xBHZg0nbpQK+ZM6gdza85VrmQTBKh8iKZDzFYM7w==
X-Received: by 2002:a05:6512:3707:b0:5c5:1bdc:eb65 with SMTP id
 2adb3069b0e04-5c51bdcec9cmr1207419e87.26.1797272447089; Mon, 14 Dec 2026
 10:20:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212190600.370177-1-denis@mfthesun.ru> <20261212190600.370177-3-denis@mfthesun.ru>
 <CAB3uXr59Avwvn-nDTk9_PTBoRq-o7f9nE1uHm73Fo1vNwsRrKg@mail.gmail.com> <bc355412-c904-d582-ccd4-36aee96c34db@linux.intel.com>
In-Reply-To: <bc355412-c904-d582-ccd4-36aee96c34db@linux.intel.com>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Mon, 14 Dec 2026 13:20:35 -0500
X-Gm-Features: Aa3M54ocqLcOkEEPE_4tAEbMPtOIq7GJfgPXXLWp7a_GxJZtWOVoCXb4JOUymuw
Message-ID: <CAB3uXr7i-JcH4u65uobpLHumT8BWsPt727H0FkDZWgAdafev=A@mail.gmail.com>
Subject: Re: [PATCH v8 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>, Hans de Goede <hansg@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, 
	Fuwei Xie <12313607@mail.sustech.edu.cn>, Nikita Dubrovskih <testname142@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Denis Yakovlev <mfthesun@vivaldi.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:41=E2=80=AFAM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Sat, 12 Dec 2026, Ayman Bagabas wrote:
>
> > Denis,
> >
> > Please ensure that the changes introduced here are compatible with the
> > out-of-tree module.
>
> Hi,
>
> What goal is that? This is upstream kernel driver development list,
> out-of-tree module compatibility is not among our concerns.

You're absolutely right. I'm just concerned about upstreaming the
out-of-tree module
and the work needed there.

>
> --
>  i.
>
> > On Sat, Dec 12, 2026 at 2:12=E2=80=AFPM Denis Yakovlev <denis@mfthesun.=
ru> wrote:
> > >
> > > From: Denis Yakovlev <mfthesun@vivaldi.net>
> > >
> > > HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
> > > control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
> > > (0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
> > > 0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).
> > >
> > > Register a platform::kbd_backlight LED class device with max_brightne=
ss=3D2
> > > (0=3Doff, 1=3Dlow, 2=3Dhigh) using LED_BRIGHT_HW_CHANGED when \GKBM/\=
SKBM
> > > are present and report a known mode, and expose stop_timeout when
> > > \GKBT/\SKBT are present.
> > >
> > > The driver has no PM callbacks and leaves the EC state untouched duri=
ng
> > > suspend/resume. The firmware preserves raw modes, including AUTO, acr=
oss
> > > s2idle. The stop_timeout ABI accepts decimal values with s/m/h/d suff=
ixes
> > > and reads back in seconds with an s suffix.
> > >
> > > Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
> > > across suspend/resume.
> > >
> > > Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
> > > ---
> > >  .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
> > >  drivers/platform/x86/huawei-wmi.c             | 280 ++++++++++++++++=
+-
> > >  2 files changed, 284 insertions(+), 8 deletions(-)
> > >  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-=
huawei-wmi
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-=
wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > > new file mode 100644
> > > index 000000000..11757daa7
> > > --- /dev/null
> > > +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > > @@ -0,0 +1,12 @@
> > > +What:          /sys/class/leds/platform::kbd_backlight/stop_timeout
> > > +Date:          December 2026
> > > +KernelVersion: 7.5
> > > +Contact:       platform-driver-x86@vger.kernel.org
> > > +Description:
> > > +               Read/write keyboard backlight auto-off timeout, provi=
ded by
> > > +               the huawei-wmi driver. Accepted values are 0..65535 s=
econds,
> > > +               with an optional suffix: 's' (seconds), 'm' (minutes)=
,
> > > +               'h' (hours), or 'd' (days). Values are parsed in deci=
mal.
> > > +               Writing 0 or 0s disables automatic turn-off. Reading =
returns
> > > +               the timeout in seconds followed by 's' (for example, =
"30s").
> > > +               Exposed only when the ACPI \GKBT and \SKBT methods ar=
e present.
> > > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86=
/huawei-wmi.c
> > > index 6671bdca1..13c820b41 100644
> > > --- a/drivers/platform/x86/huawei-wmi.c
> > > +++ b/drivers/platform/x86/huawei-wmi.c
> > > @@ -39,6 +39,10 @@ enum {
> > >         FN_LOCK_GET                     =3D 0x00000604, /* \GFRS */
> > >         FN_LOCK_SET                     =3D 0x00000704, /* \SFRS */
> > >         MICMUTE_LED_SET                 =3D 0x00000b04, /* \SMLS */
> > > +       KBDLIGHT_TIMEOUT_SET            =3D 0x00001106, /* \SKBT */
> > > +       KBDLIGHT_TIMEOUT_GET            =3D 0x00001206, /* \GKBT */
> > > +       KBDLIGHT_MODE_GET               =3D 0x00001306, /* \GKBM */
> > > +       KBDLIGHT_MODE_SET               =3D 0x00001406, /* \SKBM */
> > >  };
> > >
> > >  union hwmi_arg {
> > > @@ -65,6 +69,8 @@ struct huawei_wmi {
> > >
> > >         struct huawei_wmi_debug debug;
> > >         struct led_classdev cdev;
> > > +       struct led_classdev kbd_cdev;
> > > +       bool kbd_available;
> > >         struct device *dev;
> > >
> > >         struct mutex wmi_lock;
> > > @@ -94,6 +100,11 @@ static const struct key_entry huawei_wmi_keymap[]=
 =3D {
> > >         { KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
> > >         /* Touchpad disabled by the EC, see 0x283 */
> > >         { KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
> > > +       /* Keyboard backlight mode changed by the EC (Fn+Space) */
> > > +       { KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
> > >         // Ignore Ambient Light Sensoring
> > >         { KE_KEY,    0x2c1, { KEY_RESERVED } },
> > >         { KE_END,        0 }
> > > @@ -311,6 +322,236 @@ static int huawei_wmi_micmute_led_set(struct le=
d_classdev *led_cdev,
> > >         }
> > >  }
> > >
> > > +#define HWMI_KBD_MODE_OFF      0x02
> > > +#define HWMI_KBD_MODE_LOW      0x03
> > > +#define HWMI_KBD_MODE_HIGH     0x04
> > > +#define HWMI_KBD_MODE_AUTO     0x10
> > > +
> > > +static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
> > > +{
> > > +       switch (mode) {
> > > +       case HWMI_KBD_MODE_OFF:
> > > +               return 0;
> > > +       case HWMI_KBD_MODE_LOW:
> > > +       case HWMI_KBD_MODE_AUTO:
> > > +               return 1;
> > > +       case HWMI_KBD_MODE_HIGH:
> > > +               return 2;
> > > +       default:
> > > +               return -EINVAL;
> > > +       }
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_mode_get(u8 *mode)
> > > +{
> > > +       u8 ret[0x100] =3D { 0 };
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       *mode =3D ret[1];
> > > +       return 0;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_mode_set(u8 mode)
> > > +{
> > > +       union hwmi_arg arg;
> > > +
> > > +       arg.cmd =3D KBDLIGHT_MODE_SET;
> > > +       arg.args[2] =3D mode;
> > > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > > +}
> > > +
> > > +static enum led_brightness huawei_wmi_kbd_led_get(struct led_classde=
v *led_cdev)
> > > +{
> > > +       u8 mode;
> > > +       int b;
> > > +
> > > +       if (huawei_wmi_kbd_mode_get(&mode))
> > > +               return 0;
> > > +
> > > +       b =3D huawei_wmi_kbd_mode_to_brightness(mode);
> > > +       return b < 0 ? 0 : b;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> > > +                                 enum led_brightness brightness)
> > > +{
> > > +       static const u8 modes[] =3D {
> > > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_H=
IGH,
> > > +       };
> > > +
> > > +       if (brightness >=3D ARRAY_SIZE(modes))
> > > +               return -EINVAL;
> > > +
> > > +       return huawei_wmi_kbd_mode_set(modes[brightness]);
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_timeout_get(u16 *seconds)
> > > +{
> > > +       u8 ret[0x100] =3D { 0 };
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret)=
);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       *seconds =3D ret[1] | (ret[2] << 8);
> > > +       return 0;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_timeout_set(u16 seconds)
> > > +{
> > > +       union hwmi_arg arg;
> > > +
> > > +       arg.cmd =3D KBDLIGHT_TIMEOUT_SET;
> > > +       arg.args[2] =3D seconds & 0xff;
> > > +       arg.args[3] =3D (seconds >> 8) & 0xff;
> > > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > > +}
> > > +
> > > +static ssize_t stop_timeout_show(struct device *dev,
> > > +                                struct device_attribute *attr, char =
*buf)
> > > +{
> > > +       u16 seconds =3D 0;
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_kbd_timeout_get(&seconds);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       return sysfs_emit(buf, "%us\n", seconds);
> > > +}
> > > +
> > > +static ssize_t stop_timeout_store(struct device *dev,
> > > +                                 struct device_attribute *attr,
> > > +                                 const char *buf, size_t count)
> > > +{
> > > +       u32 multiplier =3D 1;
> > > +       u32 seconds =3D 0;
> > > +       size_t len =3D count;
> > > +       u32 max;
> > > +       int err;
> > > +       size_t i;
> > > +
> > > +       if (len && buf[len - 1] =3D=3D '\n')
> > > +               len--;
> > > +
> > > +       if (len) {
> > > +               switch (buf[len - 1]) {
> > > +               case 's':
> > > +                       len--;
> > > +                       break;
> > > +               case 'm':
> > > +                       multiplier =3D 60;
> > > +                       len--;
> > > +                       break;
> > > +               case 'h':
> > > +                       multiplier =3D 3600;
> > > +                       len--;
> > > +                       break;
> > > +               case 'd':
> > > +                       multiplier =3D 86400;
> > > +                       len--;
> > > +                       break;
> > > +               }
> > > +       }
> > > +
> > > +       if (!len)
> > > +               return -EINVAL;
> > > +
> > > +       max =3D U16_MAX / multiplier;
> > > +       for (i =3D 0; i < len; i++) {
> > > +               u32 digit;
> > > +
> > > +               if (buf[i] < '0' || buf[i] > '9')
> > > +                       return -EINVAL;
> > > +
> > > +               digit =3D buf[i] - '0';
> > > +               if (seconds > max / 10 ||
> > > +                   (seconds =3D=3D max / 10 && digit > max % 10))
> > > +                       return -ERANGE;
> > > +               seconds =3D seconds * 10 + digit;
> > > +       }
> > > +
> > > +       err =3D huawei_wmi_kbd_timeout_set(seconds * multiplier);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       return count;
> > > +}
> > > +
> > > +static DEVICE_ATTR_RW(stop_timeout);
> > > +
> > > +static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
> > > +                                             struct attribute *attr,=
 int n)
> > > +{
> > > +       if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL=
, "\\SKBT"))
> > > +               return 0;
> > > +
> > > +       return attr->mode;
> > > +}
> > > +
> > > +static struct attribute *huawei_wmi_kbd_attrs[] =3D {
> > > +       &dev_attr_stop_timeout.attr,
> > > +       NULL
> > > +};
> > > +
> > > +static const struct attribute_group huawei_wmi_kbd_group =3D {
> > > +       .is_visible =3D huawei_wmi_kbd_attr_is_visible,
> > > +       .attrs =3D huawei_wmi_kbd_attrs,
> > > +};
> > > +
> > > +static const struct attribute_group *huawei_wmi_kbd_groups[] =3D {
> > > +       &huawei_wmi_kbd_group,
> > > +       NULL
> > > +};
> > > +
> > > +static void huawei_wmi_kbd_led_setup(struct device *dev)
> > > +{
> > > +       struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > > +       u8 mode =3D 0;
> > > +       int err;
> > > +
> > > +       huawei->kbd_available =3D false;
> > > +
> > > +       if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL=
, "\\SKBM"))
> > > +               return;
> > > +
> > > +       err =3D huawei_wmi_kbd_mode_get(&mode);
> > > +       if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> > > +               return;
> > > +       huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> > > +       huawei->kbd_cdev.max_brightness =3D 2;
> > > +       huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_l=
ed_set;
> > > +       huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> > > +       huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED;
> > > +       huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> > > +
> > > +       if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> > > +               huawei->kbd_available =3D true;
> > > +}
> > > +
> > > +static void huawei_wmi_kbd_led_notify(int code)
> > > +{
> > > +       static const u8 modes[] =3D {
> > > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> > > +               HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> > > +       };
> > > +       int b;
> > > +
> > > +       if (!huawei_wmi || !huawei_wmi->kbd_available)
> > > +               return;
> > > +
> > > +       b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> > > +       if (b < 0)
> > > +               return;
> > > +
> > > +       led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cd=
ev, b);
> > > +}
> > > +
> > >  static void huawei_wmi_leds_setup(struct device *dev)
> > >  {
> > >         struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > > @@ -827,6 +1068,9 @@ static void huawei_wmi_process_key(struct input_=
dev *idev, int code)
> > >                 kfree(response.pointer);
> > >         }
> > >
> > > +       if (code >=3D 0x2b1 && code <=3D 0x2b4)
> > > +               huawei_wmi_kbd_led_notify(code);
> > > +
> > >         key =3D sparse_keymap_entry_from_scancode(idev, code);
> > >         if (!key) {
> > >                 dev_info(&idev->dev, "Unknown key pressed, code: 0x%0=
4x\n", code);
> > > @@ -902,28 +1146,46 @@ static int huawei_wmi_probe(struct platform_de=
vice *pdev)
> > >         platform_set_drvdata(pdev, huawei_wmi);
> > >         huawei_wmi->dev =3D &pdev->dev;
> > >
> > > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > +               mutex_init(&huawei_wmi->wmi_lock);
> > > +
> > > +               huawei_wmi_leds_setup(&pdev->dev);
> > > +               huawei_wmi_kbd_led_setup(&pdev->dev);
> > > +               huawei_wmi_fn_lock_setup(&pdev->dev);
> > > +               huawei_wmi_battery_setup(&pdev->dev);
> > > +               huawei_wmi_debugfs_setup(&pdev->dev);
> > > +       }
> > > +
> > >         while (*guid->guid_string) {
> > >                 if (wmi_has_guid(guid->guid_string)) {
> > >                         err =3D huawei_wmi_input_setup(&pdev->dev, gu=
id->guid_string);
> > >                         if (err) {
> > >                                 dev_err(&pdev->dev, "Failed to setup =
input on %s\n", guid->guid_string);
> > > -                               return err;
> > > +                               goto err_input;
> > >                         }
> > >                 }
> > >
> > >                 guid++;
> > >         }
> > >
> > > -       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > -               mutex_init(&huawei_wmi->wmi_lock);
> > > +       return 0;
> > >
> > > -               huawei_wmi_leds_setup(&pdev->dev);
> > > -               huawei_wmi_fn_lock_setup(&pdev->dev);
> > > -               huawei_wmi_battery_setup(&pdev->dev);
> > > -               huawei_wmi_debugfs_setup(&pdev->dev);
> > > +err_input:
> > > +       while (guid > huawei_wmi_events_id_table) {
> > > +               guid--;
> > > +               if (wmi_has_guid(guid->guid_string))
> > > +                       huawei_wmi_input_exit(&pdev->dev, guid->guid_=
string);
> > >         }
> > >
> > > -       return 0;
> > > +       huawei_wmi->kbd_available =3D false;
> > > +
> > > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > +               huawei_wmi_debugfs_exit(&pdev->dev);
> > > +               huawei_wmi_battery_exit(&pdev->dev);
> > > +               huawei_wmi_fn_lock_exit(&pdev->dev);
> > > +       }
> > > +
> > > +       return err;
> > >  }
> > >
> > >  static void huawei_wmi_remove(struct platform_device *pdev)
> > > @@ -937,6 +1199,8 @@ static void huawei_wmi_remove(struct platform_de=
vice *pdev)
> > >                 guid++;
> > >         }
> > >
> > > +       huawei_wmi->kbd_available =3D false;
> > > +
> > >         if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > >                 huawei_wmi_debugfs_exit(&pdev->dev);
> > >                 huawei_wmi_battery_exit(&pdev->dev);
> > > --
> > > 2.53.0
> > >
> >
>
> --
>  i.
