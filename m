Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797771591;
	b=H5rbo5MZ1hhs7vnQKm+Ji7dxF9/sJYTuIVdenoS1Q2cSQ7B8f/vQDEfNCWhYE5qrifg9
	 1TOw8ZDeZAP2cGOyeayAutygFRbI5rGavOu3XhnTHAFCdAjiL7Oe5dECpoX2I+uLmAkSY
	 1kv+cb4rVuFquoNixxmxvxHFbrmpNf5SGqyUKLb2bJ2IE/fSyxWuSQPajak9+qV7G3UcC
	 dpLhzJwVOS0eyN9whgKglmjwPfUHtxKhf2Wlm1e0OQSWkBnVZoHIR2LITpBI5q3YcSSV8
	 VSMX1gr937nAXn2lTpRQWn22tYRkqBxhoexklhQBO1DK2jtibtw47rTHu9VRM8ZVIKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BuOv5RkA12EZDyu+Agx1eL+Mv60oiFuxBvyxSO/LIOA=;
	b=IAfZF88sonZxDGSxyvXsX00xzcToXXCTj8Ww6XqBJ/2obl/DpgGKTTauyPGtkgqzfv8Z
	 ySiwWAaTAHSKxOgH2FHLqsfLrDYgnA71BfgWGscbq7OJVMAHe5WHBgZLvaOPC7B5iJBrp
	 jhNBLKuB7b3gimp6gf+ifSlMGmk2dr+CfimwkHl8h3u0Uli2QNDU3SwezXPeH/3hp1ZTE
	 YTcwDjtcpdzPhTxEtdJP0w+l3uYaKhziYRgLZSgbD6JBw0FToL/YXsMZkPTApuyBwWDBh
	 vZCO+btCOcoPspYydBckJnmBPhXD/UWLVHEI50KHdlLgFzVTFUGyisI/U2ezANvTIDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPsQSMHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EF9606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EF9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPsQSMHl
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso33594421fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:59:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797771589; cv=none;
        d=google.com; s=arc-20260327;
        b=Xclvm9agqPjzfwwUJ/CdhBn+kkL+92Wf64xDy1uegLWyl9o57zinsl0uekxQTHCpnA
         We9Dmvt4EEje5v2uqwmnkWsagfdG43l0Tbv4874igzaIDDxbtGLjGjG3PqAVRQs3JFnO
         wzk4YLQZo8eyz+JFd8Na11RvFTAhLD/ky2Wz5dqcCZNNyhbbtrbwL1mWCnr0EW3XRZxx
         dmxO4sjmOelO24/EppEFLmd00RBHtnqClKPa+dLa1DqEbf6O4w2sQK1FeJxrv4c+Cgqs
         nLY3diOsQ7atGIWQo+a2WF5IJg/+hitpXaTn0Zf+jL8a490owTXtRmbWmgN7mhKYxkNP
         I+mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BuOv5RkA12EZDyu+Agx1eL+Mv60oiFuxBvyxSO/LIOA=;
        fh=Ph1u/9//luJ19lgb5y+lfv5T23ypH6GqYesLthHcKss=;
        b=T7mjXFo1to2wrv90adSN1K2rsEkOPIZH3Hd/VfXUZF2N/OWkdAReJvVhCVYx8TxzKW
         fz5CixIUl2QKa5eRmdCTEThML1QAwPqJXGqlZXwJVD/S5QZvdiNnvMISnOevdK6KmC83
         BkIXgqtRWD3DbubnX46xu9zP1soCJbC6zZLaHWtQMMjV4s7I8bxfv0Nn6N3hR/62wUXU
         q59qzvHsSvumcs4Ty9c8zJi2RcHoPtb6xPAxoEfyWVCjD9T5y20HHciQ1Hwsy9e2O2lM
         snPqY/XJwIXHtUCih+LAw/bfhKfWU8Abdq/FFl1QpZNAFw/xG/T+1dmXhiCqriin4xpt
         aAUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771589; x=1798376389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuOv5RkA12EZDyu+Agx1eL+Mv60oiFuxBvyxSO/LIOA=;
        b=MPsQSMHlU0N8RLb/EE5ZRCWw8ogqeRI3Szfgos6vA9sgJxPHL8nnccnUnQmo/TO8oC
         vL09kmHGvItYrcgy9+HBImzNnq7xUChKT5ra6Xjfx+XVjgpClsc2Gg+eq2juMqRLcWG7
         L5ONiYDt24V92YXf/wtjVIMU9FKQ7qDuBIE3XoO7thEVsnUSl2RMjTuCRQnfeWEqKspb
         FjGajAyZFUEvwQRrg1F6+OGKsnpzPeMure9Sj2QfbQa1lJ17659KIyglGogtdxuzMPKA
         J6Xp2L2jQQCrG4YNfr/zghvBqRYX7CnVmM8rn2PaNgte9KZ63P28yLYXdvOD4hCq4r+o
         d4Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771589; x=1798376389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuOv5RkA12EZDyu+Agx1eL+Mv60oiFuxBvyxSO/LIOA=;
        b=B7ZsGMCvsdS7vPFse1P+nosMdy+4x/4+DSINB7rPrDuDZLaQD8hRglIS/mqk7X2OSx
         JUds9oF0dSFQGT5jRMjx0DECZ7TE9jimORJsfkLTFol7UEyVSPv3/diq4ISiQrOMhe1H
         nKXZ/yQC+RuHLinNSa5g7xVk8/L9/0SIF5VuRfNrPLpjnn5KNM20z76cP4QguzCgPKba
         w9jonTRx0CRR+VDxiiuPzjeN665jyKADdVSZwbwOfn7FGRYeS4qdHO5UtQstPZY2OnYg
         +hjUiFgNK/1AG6p9fRM4y1PY19jNfS8W6ZEuHRepuYd5W69VPDl/2GBGnnklE96SicNZ
         bw+w==
X-Forwarded-Encrypted: i=1; AL+hErFfIGUkpzoHYE3SjJAhjiuenY6x7ar7EquPEHZG5/pQHEMDeL49hmzbPojpfWTY7qYvxX6gLE8dNCn4K0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEacL56GM5mRVQglSdOZTkHKsCxSF0MH2VKoDBU8jYI4e7Xe0jx
	n+427E87WD46bJ3GebK6u4zv2LR7YNfadpjnp/vGOxss42t4wo3WAUUH1xPXpGn/yE8xroXW6Hp
	AmqM0Mxi7d34BRfkyX2CW9ds0YMxx/22p1BuUCXFzVQ==
X-Gm-Gg: AZFdTZeMUKMRLX8rmbj+wwoz0DWB/xVwRZ2g1abVYaEoWKJA4/O2KTDPYR8ODNg0Iym
	yo8OEyV6lP3IkEAJ/HUMAa2Suy0M/ynD8BLtXdMo3RYABw6b4xPYiIs9uwhe1r4/CaZUeL8LwD4
	J2ruHy5blweL89qjrM2yaWNJwmqdJJ3SrRwY2AMuhWVH0hgNtPVR/aQp+RGAG2BN/cLMecJNRd5
	rsx2Id/x41m9xfov8DK5UH+I+nlKte6nCW/KWnG4JxeMF49EPC7blH/sY20x4tgonfcDVrf/ve2
	zR8LAslJXn9lF160/EYi7xtyCbBMaMCLw4145UAXD9TnCVzT4G8EdQjY6EBrWvUDPmHqhm5WCpJ
	LHbHK5IQE4RMyOsDyN0OyGTPM9V8af++nj5WAW22RdxWaiRLH5UJhuiiBo9w1LbnAM0bJEVfRmI
	WAWp1VOPGxouFJm42x++CbTwXD7AN1JSxpMdElbwskVLdXGRgd/JMAr7/tARARjm0pmEfYyK8ME
	907Lyf8dVrShqPJdZRh9emc0Kru0ys6UZXVrg==
X-Received: by 2002:a05:651c:2205:b0:3b9:ccae:4284 with SMTP id
 38308e7fff4ca-3be72525c6amr9925511fa.7.1797771588538; Sun, 20 Dec 2026
 04:59:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208023702.3995197-1-christophm30@gmail.com>
 <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de> <CAHB2gtSXVHrjyxgXaeMUePfKmWNpLHR48APOCO9ROC3y3kWUJQ@mail.gmail.com>
 <5e03b017-a0fc-4919-a49a-4b5f2dca0cbe@gmx.de>
In-Reply-To: <5e03b017-a0fc-4919-a49a-4b5f2dca0cbe@gmx.de>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Sun, 20 Dec 2026 13:59:37 +0100
X-Gm-Features: Aa3M54qnjwZGalpKJeN-n-2rFhDFJYtzD0e8-GPVvkZUMxhBNYfpkzEi2YIBfWA
Message-ID: <CAHB2gtTrmu5N55DfAW0V3DFv5x6UHXU_knggE06S+TZYS+xmYw@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK
 Executive features
To: Armin Wolf <W_Armin@gmx.de>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:11=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 16.12.26 um 00:30 schrieb Christoph M=C3=BCllner:
> > On Tue, Dec 8, 2026 at 3:47=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrot=
e:
> >>
> >> Am 08.12.26 um 03:37 schrieb Christoph M=C3=BCllner:
> >>> The initial support for the SLIMBOOK Executive (13th Gen Intel) only
> >>> enabled the battery charge limit. Enable the following features as we=
ll,
> >>> which have now been verified on this machine:
> >>>
> >>> - CPU temperature and both fans (hwmon): the values match the EC
> >>>     registers and follow coretemp under load; the machine has two fan=
s
> >>> - keyboard backlight: white only, three levels (off/dim/bright) cycle=
d
> >>>     by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings =
as on
> >>>     the PHxPxxx devices are used (single color, maximum brightness 2)=
;
> >>>     sysfs writes, brightness_hw_changed, suspend/resume and the UPowe=
r /
> >>>     GNOME idle dimming work
> >>> - super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync=
,
> >>>     the state is restored on resume
> >>> - AC auto boot: with the option enabled the machine powers on when th=
e
> >>>     DC adapter is plugged in, with the option disabled it does not; t=
he
> >>>     setting is retained while powered off
> >>> - USB power share: with the option enabled before power off, the left
> >>>     USB-C port charges a phone while the machine is off and the USB-A
> >>>     ports supply a small amount of power (the phone reports a chargin=
g
> >>>     problem); the right USB-C port supplies no power. With the option
> >>>     disabled, no port supplies power. The EC clears the setting when =
the
> >>>     machine is powered on again.
> >>>
> >>> Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
> >>> toggle gesture), USB-C power priority (0x07CC has a different layout =
on
> >>> this EC: it reports the power source) and the charging profiles (the
> >>> BIOS uses the charge limit register) are not enabled. The machine has
> >>> no lightbar and no discrete GPU.
> >>
> >> Hi,
> >>
> >> this patch looks fine to me, but i am a bit surprised that your device
> >> does not support FN lock. Does Fn + ESC work?
> >
> >    No, it doesn't. I logged the AT keyboard, the Uniwill WMI events and=
 the
> >    EC registers while pressing the keys:
> >
> >    - Fn+Esc does not toggle anything: there is no Fn lock event (0xB8),=
 and
> >      the Fn lock status bit (0x074E bit 4) stays 0. It never changed in=
 any
> >      of my EC dumps either.
> >    - The F-keys are primary on this keyboard (F1-F12 without Fn, the me=
dia
> >      functions with Fn), and I found no key or combination that swaps t=
hem.
> >    - The only key with a lock icon is Fn+F2, and that is the super key =
lock:
> >      it sends the SUPER_KEY_ENABLE/DISABLE events (0x41/0x40) and toggl=
es
> >      0x0768 bit 0. That one is enabled by the patch.
> >
> >    Thanks,
> >    Christoph
>
> I see, can you manually enable/disable FN lock thru the sysfs attribute
> or has this attribute no effect?

It has an effect. I tested it with UNIWILL_FEATURE_FN_LOCK added to the
descriptor:

- Writing 1 sets 0x074E bit 4, and the EC keeps it. F1 to F12 then give
  their media functions without Fn and the F-keys with Fn. Writing 0
  swaps them back. I checked all twelve keys in both states.
- Fn+Esc still does nothing in either state: plain Esc, no event 0xB8,
  no change of the bit.
- The state is kept over suspend (s2idle and S3), also with the driver
  unloaded.
- The BIOS setup has an option "Fn Lock for F1 to F12", and it is the
  same bit: the firmware sets 0x074E bit 4 from it at every restart and
  power-on. So a value written through sysfs lasts until the next start,
  and it doesn't change the option in the setup.

So only the hotkey is missing. I'll send a v2 with Fn lock enabled.

Thanks,
Christoph

>
> Thanks,
> Armin Wolf
>
> >
> >>
> >> Thanks,
> >> Armin Wolf
> >>
> >>> Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.
> >>>
> >>> Signed-off-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> >>> ---
> >>>    drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
> >>>    1 file changed, 10 insertions(+), 1 deletion(-)
> >>>
> >>> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/pl=
atform/x86/uniwill/uniwill-acpi.c
> >>> index 6403621ae899..c250794fb902 100644
> >>> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> >>> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> >>> @@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4n=
al_descriptor __initdata =3D {
> >>>    };
> >>>
> >>>    static struct uniwill_device_descriptor slimbook_executive_rpl_des=
criptor __initdata =3D {
> >>> -     .features =3D UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
> >>> +     .features =3D UNIWILL_FEATURE_SUPER_KEY |
> >>> +                 UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
> >>> +                 UNIWILL_FEATURE_CPU_TEMP |
> >>> +                 UNIWILL_FEATURE_PRIMARY_FAN |
> >>> +                 UNIWILL_FEATURE_SECONDARY_FAN |
> >>> +                 UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
> >>> +                 UNIWILL_FEATURE_AC_AUTO_BOOT |
> >>> +                 UNIWILL_FEATURE_USB_POWERSHARE,
> >>> +     .kbd_led_single_color =3D true,
> >>> +     .kbd_led_max_brightness =3D 2,
> >>>    };
> >>>
> >>>    static const struct dmi_system_id uniwill_dmi_table[] __initconst =
=3D {
> >>
> >
>
