Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796674232;
	b=If1eExduS/9gEaav61+C+x/iShwN0FG3AKw7dIkpgCrkOFwx6pAFqZJqlgyhc6qm0MXo
	 0OmLvnjRM8yk+VEP90g1wc3VvR1VCRMZ3qscoLNac6aTogCmFRp5kmF1+lbuUGinP7+tw
	 yh3OkmFU3O5bls9sYftv4VNT8+A5Cymh6c8UikRb1VhmUK3CLBjbMQvPR+xFrJwDBROiJ
	 CHmatadFDps0Y8oHgAEFXBKHEUlheiTOPPQkuJlM6nMizpdXQKO3pkBKbufs60jizVAVf
	 9msBLAz2x9IDSiPn82UkPm/NwSjwbF2ylbA/ZC0wkOdrc3Nk75zLr98ZRYsXemQOjHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
	b=fSqLiRVt+FR2iBDpEYTvBC7Idq5u5pRYvMr2wdhoj+v8AxuvPeq39NEGw2Gyc/Bb2vX8
	 8J+iOFr/MymKfE33MVDCTfs+Ex5hpv/GisV1v3m11eNf+oR5/19EFDbcSg1RKBU7gsNmK
	 kDEuKY7Zlau7w0+xC8wc37hIk3RHxOzqnanXpfvNkg5ZpXYrySt1M1epBxs34QHLycA+7
	 BaGHfzc5bEAGr42BGievQmiNwtlDG0X/udxT0AoavmxzgniSW7TQiSd8b7+FiF4TiNG1z
	 WqMlzCOqtj1JEJWVDES2JvrPEfJOt8LWMOksBzhkuKVRFf5Eh6GzlfekKhiUobaILQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cWxB91K1;
	arc=fail smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21985606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21985606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cWxB91K1
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5273da69b9so475258766b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:10:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674230; cv=none;
        d=google.com; s=arc-20260327;
        b=LQxr1nbgF5AIuODUUvt4C90ifz33rVdztkhVNnYVZMX0BVnaBZGinJWOqeXf+O4Pww
         cAD7wfBU5w4O5f3pNmkazGenFpoCBGBB5pnjNcDjxiCbSrirjYV3A8OeaY7cgdFVXLZo
         TQJyLARr27KpV6EbsQqDtqcdVWbubXjeeUW3XNP7rTrg/kRLegYE8zeVXHbV/xF7eT05
         lbsyoDnmdSsLC/C3pVudk1ewwDFTzswOj2r/BF90WiwHSzmyclFAp7Y3n5AL7iMgWEWn
         X9DxdTI0s+P9p4afDORW0RR1Lxce3OtrFhaR9YddmyLKZLZxvrdlPpUqVrRDwTkAFZeO
         tWoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        fh=oFy2TXWGMFCt2ZrDw8DbFtltY194voRGmgviNAVCwyc=;
        b=J/X9Kbv4S5HEiMyawlPfyyuAABTP99TLsncn8A3NMrqNYlgXQ99O9yASH80CbsPFlc
         fRog3dH6DNnCThu9jbpiB5SneKtWoRPfDPvh+nUFFDKKpE55cnDquCwhQKrYwL9Z6dSN
         lpRHq7FUlF9QrRR02NiuRtqieFSe4CF/dWKdB8CO18pcCPJ3XbeBw+HbnnlhKyk9jO4b
         Tk6A+6fud2iheo0A5/IjmnsG9yut5ovQhkdBFDDRhgRtoomjCn/L1lM0AJ/XB6eT25zS
         q8U1P9kArqBjHRv7q3Oow+tvV0otLbOS7jgScX9y0j4bZpUzeQnAibNhte+GAjWZJZBd
         ozWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674230; x=1797279030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        b=cWxB91K1E7D5z2NebcK1MULy8AiPmcI7BeZ3yNvJIghKlC/37Bh87HWO1TB20wXGee
         khrXaC+1OCN+iU9gUZvOxMiY4LwBsQL6vy2jk9ICkRy3PcFIdYyhyt/m+s5TEwTVV/8M
         6CucdN0IDVLgvvG6I4rN2t1JumeYbVW+j4FqD/whRGmVuN0Ldq+VvzkqFtUv72ee9QOz
         I3cqqIBWwZJ10b+rW1IsvzmBldoNCJ5wZiivgF9dCl6fi/fIgWoxZ/6rmvjLIF/rhgt8
         X+Qu04Jak5q7cYv+NVLvqBtZHHogfE7CBl56f/zSk9T53e/zb/fxnTU9S0qKzDvjKQ7s
         Sywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674230; x=1797279030;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        b=yzSdp0+40Jw6nvgRQ6KeBrAGxuyRzowboyEkMgTGQfWKCnNC8EQT4SZgiXGDvgFjQa
         hPqT1nf0CulLxmjVQT5cTZUadVhztz3pCZ3fgn3kH6Mk07Q1jSHcg+VSUUBEFHJVtqcq
         GOrPQYlVgYQcnP1anJHD3FiGjfV5v9WdP0+0rB3QLW+ZLyHpML2Q6F4ByJsIVwY0iGLP
         8jb+/syysR3ZNnMrLVitccEY3yFd6rP/3TvrBL3medsI7/qb2DYQbdRGIibortgOh91M
         N0UyjS1uVvgAt+hd5iBNh/7oMCmGYS+0SqsZ5+14LtqR6FF20AOmqFMP4Q1J20B90vrv
         juqg==
X-Forwarded-Encrypted: i=1; AL+hErHnOgC1nEXWCYDCtY2bkS6PiS4WtUE0SHCD7srplaRqYkmBLVWnP+dC1SpkhKzPEiX8SahreNVSNfr4KAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G1/J+1JL8yCAjxluPCwqBcWwHT7oNBUAt2yvheMu06LHIJ5v8
	b34U2LcdEbVS0R0OUkoM9CpbNx2dSUSP3Dz2hcBXwlxB/vYRtDyHynGMQp7JssyiABAsqr13yhT
	KUMv46dQ5YoF5lI7yIwuXApQwbvEkeLhOBYBFYZlw
X-Gm-Gg: AZFdTZcUvOECkQxmbeQA7lasgsWofB98HK1KK7fFB3H9+M5LsRPCl+rTQ0zc3Y9zkDM
	B9G8HWfSxcElSyRk9Y6QM5q0vLHo05XyartyBQydrm2wx/OXBxe68mxFLxkxPyo9wXt33EZfqO8
	G5rpPztt24S1yDzmY9Lr2f8NUD+dNFAT7c+Ya5o5Axfmet1uwNcRTmvCKvo0li5nX1jJ2B2OKVB
	nHuJ6UWKdtfymabqnijUfzbF2y7PmlJnOPmfvQZGj5w2j/wpunOzh4Ntyv2L4lI4H2kwx4C2jNT
	qx9qF2iXDaQ5d4p2sZSN3oYx6qgOLXXvU4Vw+IgoRFfYsPEdpzScaQ1kbqrZGE7tFk3GXSrU6OW
	WckPYLEE335uY4miP2V1kslKDfuRcTPlDBLnpo93rw5xjJGdlwJJwgHLgG/OLhjqG+tRZIP8=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id
 a640c23a62f3a-c526246ae20mr688588066b.30.1796674230056; Mon, 07 Dec 2026
 12:10:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <87ik16kzg0.ffs@fw13>
In-Reply-To: <87ik16kzg0.ffs@fw13>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 7 Dec 2026 12:10:18 -0800
X-Gm-Features: Aa3M54orT2txbU7WUBMGNbmXSHHG17YWlwpnnukzsGoQRiMBO8fz5Fj3GUYSWGo
Message-ID: <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is imminent
To: Thomas Gleixner <tglx@kernel.org>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:59=E2=80=AFAM Thomas Gleixner <tglx@kernel.org> w=
rote:
> On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
> >   alarmtimer: Bound wakeup source timeout on suspend abort
> >   alarmtimer: Extract alarmtimer_get_next_delta() helper
> >   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
> >   alarmtimer: Hold wakeup source on resume for imminent alarms
>
> I've applied the lot on top of other changes which fiddle in the same
> area. So I had to adapt them. Can you please double check whether I got
> that right?

Thanks for rebasing and applying the patchset Thomas!

tip/timers/core mostly looks good to me, except for how
freezer_expires is cleared in commit 182ec6e98482 ("alarmtimer: Reject
imminent-alarm suspend in PM_SUSPEND_PREPARE").

The clear moved from alarmtimer_get_next_delta() to
alarmtimer_pm_notify(). However, I see that alarmtimer_suspend() can
also run after PM_HIBERNATION_PREPARE when using the "hybrid"
HIBERNATION_SUSPEND option. So alarmtimer_suspend() can see a stale
freezer_expire from the prior suspend/hibernate cycle.

Some idea like this in alarmtimer_pm_notify() should do:

if (mode =3D=3D PM_SUSPEND_PREPARE || mode =3D=3D PM_HIBERNATION_PREPARE) {
        /* Clear stale freezer expiries. The PM freezer has not yet run. */
        for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
                guard(spinlock_irq)(&alarm_bases[i].lock);
                alarm_bases[i].freezer_expires =3D KTIME_MAX;
        }
}

if (mode !=3D PM_SUSPEND_PREPARE)
        return NOTIFY_DONE;
...

And then the lock around freezer_expires would make it consistent with
other usages.

Please let me know if it's easier if I just send a follow up patch
based on tip/timers/core. Thanks!

-- Sam
