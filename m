Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812395;
	b=kJUrjj0jVJ+c3xsemt4UdndAqlbamvD83Q1nAiBOfgRhuHzjeJfo1Yq/Xm4/Svyx4WJx
	 zHItOabmm9f3DymdibXNkRtilt/A4qrSvqU/R5d8DEODaT0JQmf6aGJ08Z3kG9NZmo/CV
	 2w4kpQRqygNT/L52818a5iK+IPET+DZn2RFYAh1AI2CsjHg1B6tK4IKCSycqifL6C7Vof
	 UgBDDL7jEiCbx/r+zh3M8SozQL6LEOfzl9H/y860Kgn7LYJ9bTeXhGCKxB9GQXUGLurQg
	 kTb1G0uC/NdC/z4QkvgV0n7nHudGe0chvx+4EXImwCVCSNybdWhPE5bxoKx683bvGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812395;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f7QEUAbfUiJBvK28VRsxSoMSUCBkVq6B2RU4l+MLq6g=;
	b=D0j4EWE6EvMM4Z0umwBSwwfhDF4LeVx7ZufAcOOZUGlvA/98n+G/byqQ+dLsrVfrx+jk
	 mHhTzrnhe/6u6Pb610FIVWi+kUu+yVcym2XIVhbrhLeaXouiLwgqAraM7HRGj0JKLwI7Z
	 wjogmpo2geOHwjqNIbuuGupWwRSHCU06qq8/kmGxgrBWW+q/72MRsQCjZgKDEHUKdaYeu
	 feE6BwcEwwUdhslEsbjXpKidshCHP+BgLG4NP/4+Tw7Ch9ziH7Z93akL1G1Cf2+vJ1PM+
	 +xlwc86xYHlhC7eaKgyaRHY3T1HD/vjOChYJITFv2vdXdwKxGM7FoISGSflpnesd7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1437606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1437606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9851592ada1so1671913241.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:06:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812394; x=1799417194;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f7QEUAbfUiJBvK28VRsxSoMSUCBkVq6B2RU4l+MLq6g=;
        b=RYozVxHqv7q5A84S/klLtu8zgYB8Z0z7DJkmlzjGN3V0stIcTsyYmAFgpvPL/6IJ/6
         WNlqCb5/PyezLNIJM56kNPfFCmlG4qqoDLw0R57at8ciaw3PJdiLaw93Qa9OTjWr8umY
         NfQ6HI7gGv8PQYnRFJx+XBXJ7XltL4sVRCgw/mCHziqpCJRRiAyut/gLqvFvb1QN7fqg
         Xk/MSIPCKk7Q7835qem4PjXvMoEZ0yo9Gkx/YIwI9Q+dqHEJS+Xsqsrce/t0esDqfLYs
         G3fPZlrgphvL13dNG43+W17ucNHX66X3rLSeyP1Ht3y9hr8t6Bx5nmM7+tpCOL8Ttihr
         kXuw==
X-Forwarded-Encrypted: i=1; AL+hErHSx/CMhzeJX/Sst07wadMTc2zOK1h00ZPuz5hT/zM/iaNvi/16Rsyd8zZHRt4iZJw0XJSsb2hqTpeursc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqSJpqQB/thAAfwKswhlfvxRLZ+mvd1cFx1dgZ55dbotOY0SHI
	HVv71P5xNpZy1wSni9aGjm13QW7gyUM2uYik0BmY2C34c513df6CHeIt+Nodzj12
X-Gm-Gg: AZFdTZeyu7+83hEloI0aWB1vbfxW5S8wNNo1avx5IkpHZ2xyKBQj1qBnAMNuSdbUtcT
	2RJrRymNC1T/q1LcfbFz2G1G9yL0XFxwJw7TW7f7//HYIOi9BJwPZJXrBb2S+HBFmJw2wd8I8Rd
	sCDm0W9HNar/ZEi53fFRxu6GajuG7Ja00LvXfJdWwVjsxksajrE+gy84lVpYP1rjZ6q8qJhaBUT
	r5sicPJA/xNpl8dZW1joxBNBZ55GLdpryOUfvrxY1znsjLIOs30m48SXw1x8jgw07bjSyXy8+J+
	4KPG8sKNk6yejfNB4S6rDfYz2uVZtzpoAFOwe+L/J7T3bXdGJUYKuahxZ9bW80B+vprVUjpLDHA
	+IVD59K/34X9tiaXbZLDiettsy3SGHfvWcFNGdUj0KQ/u8DJJmj9kdDoxOvXQq8OVe6SxE0Nbd3
	jFafHDduCqYP5TfMHiLBrlVszF3OKbL7Y2Lpe/1eYj8a5CiVdZoBCpgGdFH8L+Ethx70O77WSwf
	v2VJpkQVKMh+xQcdaaeVPE75fyL5SowozpEYVsJVpd43MExXytD0OzDykzUlhGhexSZT8QPfiDY
	7jxo+e9V2pgc6UqOJZwodusMyLdR/T+0ay7qYNd6DWle/qszyQT7BLLxgYeZa0X1yMsTgpg3gu1
	nuiTuLa2Umn4XH4AMFQ==
X-Received: by 2002:a05:6102:2909:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7ddbffe48a4mr8619279137.9.1798812393806;
        Fri, 01 Jan 2027 06:06:33 -0800 (PST)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com. [209.85.222.173])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm328565596d6.14.2027.01.01.06.06.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 06:06:33 -0800 (PST)
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95460a4e78cso1060481085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:06:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEn4OmmnIT3WQduSv2YasKGCKacUgMPbcqIIEnhbhOFOW63rhCFxxO+r0p56ClULwFHxzo4qEeKnKmlRVQ=@vger.kernel.org
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id
 af79cd13be357-95627842368mr5745595985a.6.1798812392916; Fri, 01 Jan 2027
 06:06:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
In-Reply-To: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 15:06:21 +0100
X-Gmail-Original-Message-ID: <CAMF+Keaf6h+-iN=hL+E2Kpiox-jJ-UeQwF9d_GWtmZFMgeUkOg@mail.gmail.com>
X-Gm-Features: Aa3M54r4bNjsvG7gi69U6XVmYARJ72_cYYz5F7Z3bMGmXOmDqRI1wbEK9ACVeks
Message-ID: <CAMF+Keaf6h+-iN=hL+E2Kpiox-jJ-UeQwF9d_GWtmZFMgeUkOg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Fix use of input device
 in ACPI notify handler
To: Robson Cassiano <linux@robsoncassiano.software>
Cc: josh@joshuagrisham.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Robson,

Thank you for the patch, and for the careful description of how you
reproduced it! And thanks again for the NP750QFG DSDT.

Den tors 31 dec. 2026 kl 20:41 skrev Robson Cassiano
<linux@robsoncassiano.software>:
>
> The ACPI notify handler is installed at the start of probe, before the
> input device is allocated and before the hotkey work items are
> initialized. Since it started to handle the hotkey notifications, a mic
> mute (0x6e) or camera (0x6f) notification that arrives during probe
> dereferences a NULL input device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000028
>   Workqueue: kacpi_notify acpi_os_execute_deferred
>   RIP: 0010:input_event+0x5d/0x140
>    galaxybook_acpi_notify+0x86/0x180 [samsung_galaxybook]
>
> The devres order makes removal wrong as well: the handler is removed only
> after the input device has been freed and the work items have been
> cancelled, so a notification in that window uses the freed input device
> or queues work again.
>
> Install the handler as the last step of probe. Everything it uses then
> exists before it can run, and devres removes it first.
> acpi_remove_notify_handler() waits for running handlers, so nothing can
> queue work after it has been cancelled.
>
> Notifications that arrive before the end of probe are now ignored.
>

You are right about both cases. Installing the handler last, so that it is
also removed first, is the right fix. The notifications that are now
ignored during probe should not matter.

I tested it on my Galaxy Book2 Pro (NP950XED, SAM0429) with 7.3.6 and the
current driver, together with the two pending charge threshold patches.
Loading and unloading it several times worked without errors, and the
performance mode, keyboard backlight and camera keys still work.

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua
