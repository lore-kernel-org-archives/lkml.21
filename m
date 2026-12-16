Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457970;
	b=FqsLC1nah3AIF6SfctzCL2sTasEbkhhVwySocV48NcYTB32clzcUpz17U39tcTALBYx3
	 IaQ1UNXeuW0FUHRrdtPl8bRxKG7nxcXJKkULmFTKNIjGmsOrbYD8is61L0gSozM+0V0Lj
	 Vk7of6V/3dLLd8xfJl+TXYYZXw/dV+v4haEtJqCnuIZuHzlSLOBT/kD8LsJ80HRziCn+H
	 fPhPdqk/Ed5v6MRyFmpaZmjJv5JGfqmOvhWGVqj/Mb4kaV+szj59ffpsl6xJz6c6VEl6X
	 WBqWpKGQw6ForbStaIszO+0Oc/OTXitd4CKbyv73Y5yUsHCWTO8oxRu1NbUWPvLhT1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
	b=o0/TE+z6ZxhyskUBPZJTj2aCc9+jiCP3/dU1k4Z6/KG5k47aVnMLBb2q5ceteaafd/Vr
	 yZuNwO5ERXUI/ZHYwkD/wLph2tsPlBWCH7qp2tNJDdebJfxwnP/jSg+W+QsEbA0yllp6S
	 KAcqF9vyxw+fpq/tmjm5KsGMk8yU8fHrfs5/9XkWs9UWYJyU1tc1l1mrrdS/QhxHiotW1
	 00L8IaMTU0NIZAbY5h89nhjdvmMlrtyDlGRDsNpWTQzBb+dwG+YnyIK2ZSVQCY5JN4pHK
	 R8DJWeWGMQWMKjxc1fyL9/XqqkBdHVwwLggjzOuti2Cd6eAMew+ZJXjX9sXikrYTdKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eC/7G5+d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2548606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2548606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eC/7G5+d
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1660613e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457968; cv=none;
        d=google.com; s=arc-20260327;
        b=OoDuHVZskifwCnzKBsyDKG0bI7znE9292JBI11aCD7u9xlIlb5LbmNqAS9AZTLxIWx
         6nmQiJ5BGGLLzKlLRY1hib7T0reph8ZYHXT2FhGiRDQiEgwJKFvycuGejZsjDOwjrfWW
         l5oSC6gBwf33rAKz/4gUSJvSNSyzEAcwSUW1+utp8Mtl5Z0GrrRq7YMPthSc3xR87ue9
         IDGo+mqnyJl2m+4F4XNTBZUhnoq19eIDpGzpdMuuLD4qBvKr1wVeefPPVmrYfdAfU7GM
         MMoQ7jHD2GiXdN92QlcTUYN7xp+ucBAyYDBGUOkSRY8HvnUcL5xc2pDRZzlNHkl2fqCm
         Kocw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        fh=xd5TTyvkwwuQFblHFB2WWOXhizFTx46r5t+f6LRJukU=;
        b=Gr0ZiZ4bOeLU4mwf8eVsIyps9nbr1eWrHnfUowJRYolWgINLS7hSlpMaRIMrJM/vMn
         +I263PbmCvmF43RwR3C2VDAF5sGXHfoN+L15QP56uXVrZB7CVwsijaGP/dAAdjMFPJQs
         0XC5GFQb3wTk+sHYBrehYvZNvVGw0CQTiuqzuZOrgbKxvmWWzxMz22GOpb/n00H/0wld
         JDhGquHzzi9CjVAQ6/JYebOzshxEG3l6ptyoIsFmNpTe0cgG32ZtA3+UITNzdYbif33r
         e3NoqOIKrdMyz3Ex1wdZIkmciCkCtLtnnBH/0L312JCikCUSYCyWkvYqJpIg10r1/g7U
         US4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457968; x=1798062768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=eC/7G5+d5X6K1TgA3t+L3nJlKTeGZvWT++LPX4OA10NLrRr4Xl03Glf5l9zMEwzgLH
         uJP4b+lyBsaEqLP9+isGL/+HkOuSmzintFm742O2Ij1lL1GW+wq5x6HSYbbYDk2gUT6p
         7rzUwTBlTHu0iYyBcyoaT4HHSbdqLeWfF85+rs5pfuse6NT6RWP0mFE37HYLIiBBP2P8
         nB1BSzl3sJiTE96DgXcGwcE8QiY/cwfAP52xVX66F1FlfTXIb6MGA8WE4CpDOWpg60Qf
         dOlg3gaqiL2VGusBkoqjE/LYMp9Pt5Q+JFhcZpJWTQBuJIKBT7hfMgnbk+B/sfvYhcir
         DuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457968; x=1798062768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=Y/xRHrQrPyyj/YY9RFiXkuQEYPgAFeo7H3Aw4gay0WA8uVMOa2hV6JTe9HUWIUhx89
         h47MSds8mVIYlKOityRSDynR8dpBvGorq341QqiVrD23la9Tkw379bSNHfPI6JFpkC9i
         X/GUGBiFPHrFt1NvCi4zrI07af9CeDX24rcOXXSaRd46gHrCZyF3PjwsggteLePVgYNJ
         5J0ObeaKxt94qvI4CMqgEWVMHrl1/wAhoJ3IjXMJiNBUosFdc056zok7sapIZuQXoCfR
         B0ZUP+BOPuVE0ZcbJbjB+RiSWHJvzKno4+rNjWC5oGjHPxi5bsE1Pp7Y5ON5RtxWIXsa
         SmCw==
X-Forwarded-Encrypted: i=1; AL+hErFSFIJNSyvIJdrLOyyoLwFXkJkKSIyuTmHYRwCG8lhp4I14J/nNFtShBevrAdWebhv/SM9KkuqD+DUVO5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAqm93uYqil5SSRsW4Nea7DGD9GPzD7G9HsIgHN2o2GwkmtGHt
	iEncYMWpCz5ElH3w15abrPvd4kyaqJGDlbyn2CXAqNE23i/wsD47kSLgUe9ASsuUyhRAN7A5rbA
	1ISaXNnXR3jRbmc051ZxGYLNDOnTorJQ=
X-Gm-Gg: AZFdTZd6a2ug6yClmmPnw3x1XELKoT3Wcf4ZDOPtOm4tr7gGK+1ZjszSDnfXEKhLwIH
	AqDdjwmWTBlZIH55YdL3Q7AgoY8/c6ZwIr3IqWuvKbI5QQ+RbZZk1YA6ljo++YHYCetAomyZkP9
	19LKFk+BVDhgcit7de1mMVw3TKiWMHI2985K6bh0k5GzLqFx762akhUBkCVO2f11OxZriAs6cfB
	q0/9tWe2if0jxijjLc7iRsnYqALC3AmVAPj00d31w4gNDM/WhY8FvCxIqwS83y0XJoKg5jG4aw6
	8FoyRfHfsS3viERADjZAfThIgVQSkjE+zqzfOGMVCtHukTsCWhJ2gjkjonMTvjT+ZSuE7qLDC3g
	4XiMhCieXAhXVwa2oDDIk/203y2k6UFyfOhaIGI53WhKwqXG+5E16AFVajKsQy0daaE9sdO2wOp
	cj4AdNDl7g+b/otSDeVwqA2aVxRcBP5Ij97vb17DSgxQSLy0zqYDOrHbnAYpzCOej2WOtLasrwL
	CZYGrNd
X-Received: by 2002:a05:6512:b9d:b0:5c3:99ae:a5ad with SMTP id
 2adb3069b0e04-5c54dd2ae14mr1000742e87.34.1797457968157; Wed, 16 Dec 2026
 13:52:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com> <ayHczPljwCTkABL4@ashevche-desk.local>
In-Reply-To: <ayHczPljwCTkABL4@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:36 +0100
X-Gm-Features: Aa3M54qxSA1Mbs3h3QKQW-r_dA5I9c9A0A2Q8Sf7BI5zYAWbAYIZuZq3eRi1Ouk
Message-ID: <CAHB2gtRpA0YaxmAO8iP8GhisYhgP2tNn3jFQj849awbC=cMtMA@mail.gmail.com>
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:35=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:23:38AM +0100, Christoph M=C3=BCllner wrote:
> > The keyboard backlight of the Huawei MateBook 16s (CREF-XX) has three
> > levels, which the EC cycles through when Fn+F3 is pressed. There is no
> > LED device for it so far, and the key ends up as an unknown scancode in
> > atkbd.
> >
> > Add an LED class device on top of the WMI commands 0x0602 (get level) a=
nd
> > 0x0702 (set level). The EC uses the values 0, 2 and 4 for setting the
> > level, but the level is returned in percent.
> >
> > The EC doesn't send a WMI event when the level changes, so use an i8042
> > filter for the scancodes of Fn+F3 and report the new level with
> > led_classdev_notify_brightness_hw_changed(). This also gets rid of the
> > atkbd warnings about the unknown key.
> >
> > Limit this to the tested model.
>
> ...
>
> > +     depends on SERIO_I8042 || SERIO_I8042=3Dn
>
>         depends on SERIO_I8042 if SERIO_I8042
>
> ...
>
> >       help
> >         This driver provides support for Huawei WMI hotkeys, battery ch=
arge
> > -       control, fn-lock, mic-mute LED, and other extra features.
> > +       control, fn-lock, mic-mute LED, keyboard backlight, and other e=
xtra
> > +       features.
>
> To make it scalable you can move to one item per line as a list
>
>           This driver provides support for the following and other extra
>           features:
>           - Huawei WMI hotkeys
>           - battery charge control
>           - fn-lock
>           - keyboard backlight
>           - mic-mute LED
>
> >         To compile this driver as a module, choose M here: the module
> >         will be called huawei-wmi.
>
> ...
>
> > +#include <linux/workqueue.h>
>
> + blank line, while at it.
>
> >  #include <acpi/battery.h>
>
> ...
>
> > +static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_cla=
ssdev *led_cdev)
> > +{
> > +     u8 ret[0x100] =3D { 0 };
>
> '0' is not needed.
>
> > +     int err;
> > +
> > +     err =3D huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
> > +     if (err)
> > +             return err;
> > +
> > +     /* The level is returned in percent: 0, 50 or 100 */
> > +     return min(ret[2] / 50, KBD_BACKLIGHT_MAX);
> > +}
>
> ...
>
> > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char =
str,
> > +                                 struct serio *port, void *context)
> > +{
> > +     struct huawei_wmi *huawei =3D context;
>
> > +     static bool extended;
>
> I was almost about to comment the below conditional, but now I see it's s=
tatic.
> For better maintenance move it outside of the function and name in the gl=
obal
> namespace like huawei_wmi_i8042_extended.

Agreed that it should not be a static in the function. Would a member
of struct huawei_wmi be fine with you as well? The filter already gets
that struct as its context, and the flag would then be reset when the
driver is bound again, which was the second point of the Sashiko review.

All other comments on this patch and on 1/5 and 5/5 are clear, I'll
apply them in v2 (with the Kconfig help text as a list in a separate
patch before this one).

v2 will be smaller: this patch needs a rebase onto Cian Ruane's keyboard
backlight patch that is in for-next now, and 3/5 and 4/5 will most
likely be dropped. Details in my reply to Eren on the cover letter.

Thanks,
Christoph

>
> > +
> > +     if (str & I8042_STR_AUXDATA)
> > +             return false;
> > +
> > +     if (data =3D=3D 0xe0) {
> > +             extended =3D true;
> > +             return true;
> > +     }
>
> > +     if (!extended)
> > +             return false;
> > +
> > +     extended =3D false;
> > +
> > +     switch (data) {
> > +     case KBD_BACKLIGHT_KEYDOWN:
> > +             return true;
> > +     case KBD_BACKLIGHT_KEYUP:
> > +             schedule_work(&huawei->kbd_hotkey_work);
> > +             return true;
> > +     default:
> > +             /* Pass on the filtered 0xe0 before the current byte */
> > +             serio_interrupt(port, 0xe0, 0);
> > +             return false;
> > +     }
> > +}
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
