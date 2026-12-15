Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377458;
	b=dLj9fz55y8g6Q4DyMke/ZCv5K06g8sfbv4IuUf1mK0+0562NJeK87/ZJnJJ3kdTFg3gk
	 bTwK/SKIUb/Xmiy3pM4oF0FvV1rqgQEIG7NOoTqoj/qM0o9SnwWdnxZPOU7My/1Ka4emR
	 N2l36U7ooYtejMjz7Sn0YwP6MIvkM9XjYjx0FYYmY+7GbzQuHi1j/kGjhEe2FRVFWHUJ7
	 OIA/dJFL0JYdYqc4xcULMreHQNnLSw/VZgFlVdZiR+Ndyzkxw88Shm9B4boqw7oMDfDQs
	 OdO1f87R5J7h3pVbRQK6ZYpFGfevoJ79jcGgZrgz66eMf3p/bKVxpw79t2vKAeJAdmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
	b=5c/J/E2GrxPNaeInKkUIigWsZepF/b2U2MXoDAPhirN+Ofs2EVKZRsdeLS5NBzH7GFKr
	 Hk4ZUyitkvT61pm5NFX0Dwj9wrRusxgxlA+k90ZzE3rovUzHMeI6bK8BGBrhbDutWrZ3D
	 p5uHH2/zfPSyWwCkEAY8vGSdzLw4jD9k5LyYfaPBwZHBMDOZZlTelrtIkAI0c0XaoQByH
	 OtQ6JBbEbIxhgW5D3rwlYhgy8ztQeu6KHPeAXL2cqBM8laLZSRmm8zEZ+giZ9qXFyy1Y6
	 LiqZ4Ot4bsF8efvlT6kXy7x3fsmc+Zphev9tp/3qedvf/QOw88sguFmqbScTNxsqQyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHyzEONF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A886606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A886606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHyzEONF
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso11652411fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:30:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797377457; cv=none;
        d=google.com; s=arc-20260327;
        b=lKtKxHHb9B1VPIut4eQAHjVlRs79zoSevsaxIip4exhvFsr3tmEzI16pY0Ae4qfoDj
         +Oya/gBLUfMwCsXn00ZaCMbQoBjwgF7eNWZvwsnW3vayY6230U753oQkgqITjmOsNVfT
         X11OcKzXTCmT4pUnC05C8g8f7+TA0Lowpg3OzuSijY4ekasMC3ODQq0lJl9tNR/KJzNN
         3Dm8n7oQIR5qDSMAMsKrcL9wCj1hn6Qi1WVgilnZkE+GFUreVyrcIawW/poDg47t00fW
         ZefKCw4IMBQv/bLbkz1wyhgBrsNJ4TUqG2W/UTyekOgimL5o9QIn2bqTo2GoSg3YtC9e
         1bgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        fh=oW//X1CTVo16994S0DYgRL7UjXd8+uaUBZujOz6Auzc=;
        b=JMKN0F4gt4L1fxRtDWuecrb49q3SqUOv2wHpZaCxcBYRNuleEgDHdN1i5bsmRGT/66
         BuOaRClRSA8Ot+TSkieo+aBQdb+gq/xNP46Rq1QwTPQ5h7g3QSYSB3/lvjTvDCgWKMHd
         FoE1vIVijBDNLr4gxnDMtWzNPbs3C0o2FM4P5GNvtmL4+tWsEDWnMsV3p9IZcuDEZyNQ
         2NR51GQb23TYPu74UnoY1zeuBqMqBRoPAA14B1gs9VTh0aIOB3NPYW4QYqZ/S6hW5P7P
         AVmu6CozumjoZAfrzqGpUYXaaPl/SsVZfAvDLK6wFdV250hKjJZrUEGbAMloyZXBDhBG
         yiRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377457; x=1797982257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        b=iHyzEONFf9lcaQkeBlLtwZjR9h1jlM/NoVWQdD/Mn2mU8nYqGMQwNrIs76BCtcCBpK
         yB9IId7uAyDROQ3as5XUhRCahmBwBO8joNKenkkBlQMFodw1LwyoJBleBUcbmZmYxQWD
         n+YRdS/UQ1pI6R6doX6bERgoQyoOknWTPxIHBO7ySOxnresiI5VcLIWHa7gU5Ld5lCuJ
         r4c6e8CnVGlWYa1V/Lw5EOOh3vmqj1wAwnhTiZ5NOY7qecp8AVRtsvx4L/WA7LapmsQA
         4poTZyjIi/1F7tLexgr+v9C+S8Md78l8YKh9Isp2kN3Z3szsTmuXN8cjuo1mKMsosyQS
         L4jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377457; x=1797982257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        b=Qaw1I+GNLI2tTPcB4WrtVO0frzKHGx0oLY1alQynNeKhf5mSz6K1d4VM48CtYVUEJ/
         r7fe3L627dKGLUDZpH1wu6pReGwEyxf8CTRFts/BwwjQl8qtGUy19oXGRoXFtcvJwOQT
         bj3MbEGZCFsb8DmGimj0jHcOYDuXxYYAE6xK3YVMgcQCLs2ammGKIEZj4SORL8lLpK7q
         ysTLsxO3JQmZ+abvqqmQD6AtCD2Wc6tZgnGMUe+YxA5fkli7lH5p8nXTi6wc51QijxMf
         f+vdeZw9XINdRN+2d0MjQpzbOjpJywztfXvqEr9tE73+vT+Wd2tt6Y5k1+s2WYy4nmxO
         SCBQ==
X-Forwarded-Encrypted: i=1; AL+hErFW976G7mxNiRUKN2yDLaXydpLnmL4UEKA1NAVDXSbbNSoxM/aygB62d4QBGqw4BNOjzQh27lLPNPSIDYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyo4KDnkzY1uZjSuXTNW4NH3Pn/5X1gi2I/nfM0OJ84fropOlR
	dPeYvhqRQL1P5jn45uqSllFwMrdUFqGde/lrQGM5WX7zAW/y72rNSHOqkUpmZ2qsg3JdGkbKBjz
	axGiuUtYuUQWDDYvh1oaMeL7+iq4u/N4=
X-Gm-Gg: AZFdTZcxToJ0WUN7QQ88JHbYmnkOL8BHjSSz45iy4vNsq7ksx9XRCDHkGXArI1QvSFx
	4xVbf5brYX5p9J9+DVwH7gOZKVDO9OO/LXps6CLoM49ejauUZAE+ZxIwTxC0QFNAx+PAFdQRZBW
	8zvErkJZ4C4WFtGZN32lld995vBowwGjEvmA54SaG7urzfl0ubCL01mQkEK/nrFzEidQTkD5aKd
	0ZVd1KsXcCDZS01I8urhxQWMPxfI16P9aIUMna51AHXXw4QllOQX27CaaRAcn95lv6kZxX4OBDg
	LEIw3lvPng9+zaaAtohSy1HuBaIO4Zxfv7SyvswLEhzyv5ushTBdkzfgu5vAPln0o1/ofUF9ENF
	J1CJp9c+l9dgqbiSXtKFdRtb5orw7jxFKaZau4TP7JQcCrdcZws/uHrl8/+a75pZbEHN3jHIME2
	vvYvjx00xlsW7CIEt/mvMNwbUyG7L1uHOZCw2XNuFBu/SY6camS4rnGKgmbh+7/R8XnW5jZBDT4
	R0H5Aky
X-Received: by 2002:a05:651c:b10:b0:3af:f7a4:d26 with SMTP id
 38308e7fff4ca-3ba05285e3emr898461fa.3.1797377456449; Tue, 15 Dec 2026
 15:30:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208023702.3995197-1-christophm30@gmail.com> <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
In-Reply-To: <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:30:44 +0100
X-Gm-Features: Aa3M54rTU3Xno_k-n8uVOIJLtWGvNjBnUA7lvZwHY_4wjh1PNGbAjauw2AjnGUE
Message-ID: <CAHB2gtSXVHrjyxgXaeMUePfKmWNpLHR48APOCO9ROC3y3kWUJQ@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK
 Executive features
To: Armin Wolf <W_Armin@gmx.de>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:47=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 08.12.26 um 03:37 schrieb Christoph M=C3=BCllner:
> > The initial support for the SLIMBOOK Executive (13th Gen Intel) only
> > enabled the battery charge limit. Enable the following features as well=
,
> > which have now been verified on this machine:
> >
> > - CPU temperature and both fans (hwmon): the values match the EC
> >    registers and follow coretemp under load; the machine has two fans
> > - keyboard backlight: white only, three levels (off/dim/bright) cycled
> >    by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings as =
on
> >    the PHxPxxx devices are used (single color, maximum brightness 2);
> >    sysfs writes, brightness_hw_changed, suspend/resume and the UPower /
> >    GNOME idle dimming work
> > - super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
> >    the state is restored on resume
> > - AC auto boot: with the option enabled the machine powers on when the
> >    DC adapter is plugged in, with the option disabled it does not; the
> >    setting is retained while powered off
> > - USB power share: with the option enabled before power off, the left
> >    USB-C port charges a phone while the machine is off and the USB-A
> >    ports supply a small amount of power (the phone reports a charging
> >    problem); the right USB-C port supplies no power. With the option
> >    disabled, no port supplies power. The EC clears the setting when the
> >    machine is powered on again.
> >
> > Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
> > toggle gesture), USB-C power priority (0x07CC has a different layout on
> > this EC: it reports the power source) and the charging profiles (the
> > BIOS uses the charge limit register) are not enabled. The machine has
> > no lightbar and no discrete GPU.
>
> Hi,
>
> this patch looks fine to me, but i am a bit surprised that your device
> does not support FN lock. Does Fn + ESC work?

  No, it doesn't. I logged the AT keyboard, the Uniwill WMI events and the
  EC registers while pressing the keys:

  - Fn+Esc does not toggle anything: there is no Fn lock event (0xB8), and
    the Fn lock status bit (0x074E bit 4) stays 0. It never changed in any
    of my EC dumps either.
  - The F-keys are primary on this keyboard (F1-F12 without Fn, the media
    functions with Fn), and I found no key or combination that swaps them.
  - The only key with a lock icon is Fn+F2, and that is the super key lock:
    it sends the SUPER_KEY_ENABLE/DISABLE events (0x41/0x40) and toggles
    0x0768 bit 0. That one is enabled by the patch.

  Thanks,
  Christoph

>
> Thanks,
> Armin Wolf
>
> > Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.
> >
> > Signed-off-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> > ---
> >   drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
> >   1 file changed, 10 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/plat=
form/x86/uniwill/uniwill-acpi.c
> > index 6403621ae899..c250794fb902 100644
> > --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> > +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> > @@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4nal=
_descriptor __initdata =3D {
> >   };
> >
> >   static struct uniwill_device_descriptor slimbook_executive_rpl_descri=
ptor __initdata =3D {
> > -     .features =3D UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
> > +     .features =3D UNIWILL_FEATURE_SUPER_KEY |
> > +                 UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
> > +                 UNIWILL_FEATURE_CPU_TEMP |
> > +                 UNIWILL_FEATURE_PRIMARY_FAN |
> > +                 UNIWILL_FEATURE_SECONDARY_FAN |
> > +                 UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
> > +                 UNIWILL_FEATURE_AC_AUTO_BOOT |
> > +                 UNIWILL_FEATURE_USB_POWERSHARE,
> > +     .kbd_led_single_color =3D true,
> > +     .kbd_led_max_brightness =3D 2,
> >   };
> >
> >   static const struct dmi_system_id uniwill_dmi_table[] __initconst =3D=
 {
>
