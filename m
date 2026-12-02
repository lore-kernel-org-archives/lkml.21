Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213140;
	b=0gR9+PfPNwlzEBsysnC6kK/utRiXdV6Uz85zlbikvTqcT9lvEPBcCMaQFv/3/iJVJf0L
	 3FMhzb71PgPdmCgUaF4Ar0zQNMmLIE1dqsKKFUj80k3y7xJgIDkfttHckUn3jCS3X9jAk
	 +GWCHlpJYE+dW/1WKgXRtC7+JPE4nP36G6ed9/dtL3CObcQVX/VVryRZK+g28d8pEeycY
	 8o0ixUe+ETLxcko9Z9nQoIGY0SczLk+EMkOtl1hmlgx3+7kmfZUuksVgNCkGQR9Us7Cbn
	 8+gOm1DMedpvhDr1GxCpg54GLEcK4FXjVS2UJ8kRoAcEgXmSz/097jqit+3163KuHkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
	b=zbatL16KaFyx0LZKnN/UVI1GUf8gBPfEii3f34Wt7uJDZw6ATfO8MlHinBlUGh2WtSlU
	 2C2DYDoLVFWR0whCTq8Z9hxR/qk6fHEWqBBUGjgHkUUAeVy4DwSx2AA2x9J19ASYjXLMJ
	 bfZV/qRuKq8U7k3d2OMX9q8z8cZ99ciCpBYeL6FoMXExCVjnDUsP4Fnh9rZDYsSwz2dNv
	 q2EyxEiUiY1HqmzJdSZtj4jzXsCi1wk2TfmsVpljbeicVpHsL5bPGirH5tZX+rxeN8Iuh
	 gPdboIimOpBWiTgzn7ArxOYk/dc3XMzzDIl6WA5AixMJd6Ap+pVa3OA699kG26yfhbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vanYNkVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416B4606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vanYNkVJ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c126f80426so12191197e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:05:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796213138; cv=none;
        d=google.com; s=arc-20260327;
        b=pnuixUHUar+9ZwlFOSMb58QkqTBxV35V7b6T/q+W3w1oONHQAIXQmV7yLDEg47G1sa
         0jj22iqedTILiTBgaa+ibGuZrIDdvVgQvxQdGwVxLWuqSxgqCF6Xx76YDwsD47PwjNYX
         wEJKlDA6A0XtRE1yt9rhEmKBCpa9Wpgqry32/xFweyeR82BV3bOxDrue8W/YvQkSNM0C
         wAcHAAZ8kJ17KqT19F4S/xdxuoi0Dx2/HP+kIJm733g7TV7JokLuGCL1raINaRfzeeg1
         bY5J5Ss+Akz+29zT4hwXYLJENjeEv09ppNVXAyHN8zwhh/lDSjQ4FWI0eWdryDNcDIx9
         xMAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        fh=TO7/ZJFonz7oPc6d1dypH0jsC87ROdkmWj50scVy6/c=;
        b=Z3//dN3FMlrwsiA0l/2Xkuvag0RfC5Wkq9a7zkL1TxBTwM2k1A3hCXd2kYLOD1pgPP
         CWeGhOzHy/ifqJq+e6ST7XVyO6s3qDAGmULJyiHN+uFx3gv74DTWnJp+XSwQOCVHEGVo
         RkrILxQCQNiWUBWVLeOhIwhEKlNmpN8htMcy+dL4d+PI5s0ulTCl9rroeVXWgtZ/N6ys
         Dq2YL4rHz9Y6ae0Ek9SrbCPRwGBPB6nv44uyYnNtfhRK5wtUCsGtWX7PB1SzMR1Heuqd
         dkRihjdy0qm1ZuM4ubIRjoNyrjsuZrX1aZNFttejwjbUso1Dcm/udlJixPqosyoC7h2/
         mBQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213138; x=1796817938; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        b=vanYNkVJepC1nZ2bzp63m5TQBZKsal4IB+5/Il+rBnt1niJVwsAPEMkoPzZtfHlOrI
         XcuA8EvwP2iLouGJi1X2WU5F4qOLTHFzvebosxuxLXv/bKKv+Sj8PVAfMHClLXIdrgaY
         xnxJlJMRgiP8Ot6j+f+Gpc0CIicPygQ+qSFgEL83ZcLehkRIn/EtjVGG0OKz39IcoCbk
         fOI3ptdOrcPieRWZGlhgmei7GnBBjgyON8IKJSsXFaJS18XnLpmYg/Zc+BHgeK73oNuq
         JJo/TGL1zB2TnKxzAxAgxwxbw/QtJjJEXfdnGQroQx7Vmy1brbg6a5IAJXVkOFnbrPeh
         siMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213138; x=1796817938;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0nHVdI67i/R2NgbtCGFQMO3oRvlQhZDodKYN1ABqUDw=;
        b=SsQRiD8nfwtdALUIy55BTHIv/D5y3V3MLzrv+u7jHf4oi/PfDFbuobS62Xea5SqzPW
         rOQmyINZe1/2AyQswZ8dpH6n10jSOl2bQzBH83xEl0UagsrjJQz8WiYmNhz079LOSUKy
         T6c+0u3toBUtoXJCXUgLLQMKcPQOqpd8NheO5RNN1rQgJPrn9aSce8rP4RR3C/Q5PcHT
         6Mzd9BR1AdihKfD6XOawr99hSPogt2JHgGojgvBvMIuQ5KRrDtu6oU4eCvkXttScYbsT
         zbkkI1Sy/br17QCQ9nqc2AG+NjQsO67brg2kGRC1jtEAfdoc7ICUKKIByM3orYRXCJ87
         /u1g==
X-Forwarded-Encrypted: i=1; AL+hErHQvTdQ9lxYpzCm4PdYh1Gsb8wBKm6I9kSOh+ZfQ7v4LYK2JbuigiiMQ8ixSWzhAiufGjxRzR7M2qQ0/Is=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EkmLWK0G8ZbUYZFcqajlKFuRPXNVDIM9L9uNyQNNpcpb3sZxj
	0udYuJ0iWwRZB+TFrlkvmC8n3YJF1FWqLFxrVTJgVygrB/OCE+32cNiwG6hCvEMixYVZnmSx6c8
	9vVSGx2hdsSGUTDNIud4rXsfaTlbdlLo=
X-Gm-Gg: AZFdTZeBoySdhhvIvAmJatPOft2ky8t/z8fMguR8HIP/WLFLruCtLs51Pl2ysU0LFWF
	tbj/Lu/T4SuXyOUQUbef56VmCqMRQzMMlwpB5sNneKA9YVH3CZPS4OqODAaWgbW2+EGw3fDkNlH
	1TBx4x3fv2e+gQi3wrbEmSBwwEwYO+TCvsVJ6EJqFZSSXdNrbi5iQoGdtoxrEoFjBgHd7OHVbCk
	WcCngufuGqSRPnnZ6UqIZAm/Xaj7P938vxvZpafEwCIvjfZIKu6CWg5yecMV9zGTc5+I6g8Ei4k
	E5jDoplrO3IIFbYp3CZROijLW88SZ0gYPcCILDLM5CfaURD6DTPBv2EGnV/yR4nUwvU5uQXsTWy
	B1iTFImm7l2nPqLD7pfUCcTm6Cyh/6SdLQylVTcVFgJ0txamE8WFfGPNvNmRv5LJjevEbeJ8fXS
	eHf9V6ED4HHr1tmnXlcZ3iB3EgFmHBzZF2x23ahb4FwB2ESxhoILT4SNZNcJ+6+D54u2lTUMDVG
	VrobahUH0ky3H9SIZGPUmw=
X-Received: by 2002:a05:6512:318e:b0:5c1:5b62:8bb8 with SMTP id
 2adb3069b0e04-5c1bc8c3a0fmr12845027e87.67.1796213138187; Wed, 02 Dec 2026
 04:05:38 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 06:05:36 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 13:04:36 +0100
In-Reply-To: <aw_RU6W4wGaAr7VA@wp.pl>
References: <20261126065132.971-1-luob87709@gmail.com> <20261202060652.976-1-luob87709@gmail.com>
 <aw_RU6W4wGaAr7VA@wp.pl>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 06:05:36 -0600
X-Gm-Features: Aa3M54oX2XMZLqQLFaNy-KTUwQEFtlZkWYmm2U1cANxrGUamQ15KdbFlyOQCPHI
Message-ID: <CALa7h7Hnyp6nJGGz2RA+f5TDtWEce8ff6A-J1EKozii-+BCuZA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rt2x00: prevent txstatus_timer rearm during USB uninitialize
To: Stanislaw Gruszka <stf_xl@wp.pl>, 
	"Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 09:05:39AM +0100, Stanislaw Gruszka wrote:
> On Wed, Dec 02, 2026 at 02:06:52PM +0800, Bin Luo (University of Electronic Science and Technology of China) wrote:
> > I tested this on an unmodified v7.4-rc4 kernel in QEMU using dummy_hcd +
> > raw_gadget emulating an RT2872 USB device (with kprobe tracing), and
>
> Could you provide link to the qemu driver and tests ?

Hi Stanislaw,

Sure! There is no custom QEMU patch needed -- it runs on a standard QEMU
guest using the kernel's built-in dummy_hcd + raw_gadget subsystem to
emulate an RT2872 USB device in userspace. I put the test program, minimal
valid-CRC rt2870.bin stub generator, ftrace kprobe script, and instructions
here:

  https://gist.github.com/1121984919/2193f0ccb5af3539e96d55e5d43728fb

> > Would you prefer that I send a v2 that also guards stop_reading: with
> > DEVICE_STATE_INITIALIZED and kills anchored URBs after stopping
>
> No, while related, this looks like different issue, I would prefer
> a separate patch with own description for it.
>
> > txdone_work/txstatus_timer, or would you also like rt2800lib_disable_radio() /
> > rt2800_txstatus_timeout() adjusted to flush pending TX entries faster?
>
> I think assuring that tx queues are drained at the point we are canceling
> work would be better fix for original problem presented.

Makes sense, thank you! I have tested and sent a 2-patch v2 series
following your suggestions:

- [PATCH v2 1/2] wifi: rt2x00: set DEVICE_STATE_FLUSHING in
rt2x00queue_flush_queues()
- [PATCH v2 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB resubmission on
error and teardown

With both applied, Queue 0 drains within ~50 ms on both sysfs unbind and
USB disconnect with zero flush or URB warnings.

Best regards,
Bin Luo
