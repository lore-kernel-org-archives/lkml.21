Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657221;
	b=kfb3eX6tqzGy+s8XdyDSOOYKPphHxJwJhPux0f8gAT1Kbota/zb2xmVzWnz/78+31BB4
	 tP8srkvV91vQjKtw6Csiy00CjbnmEbleLUD5TPulYjFyh4D70F9PwbMd5ttAnKIw1ZGPD
	 RTTpV2nCFHXORdKNjknQ6/pk78ZmGRgQhqORLrF0IefCO7Q5QI4ZINfq9tHZceNrCI/rm
	 NvZiHqEZHi0xngcgtcr1zeFHHLfeeCrSP2YLcTDxcnj7QfYuDKIigIhMYKSSWj85PwTOt
	 ZCUw8UiQSK58lkD5NR/OoeW8AtfpfE2Mp4iT9v7TjI1onUops1PpUnApgy4M6An8s6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
	b=5IVw++xOgppSXO461isTnH3fRFwuEVlRCPAtDwUAvGv6T6QbH1nPYI4+t778IWWVtyhd
	 7AVRi8/EVnNV2qelwN6nlpY4S/Y0WnWq3z+Vxtih3tDa17WCgPyDDldsHfA7jmcAWwHh1
	 lXVPXArPa8CXzpHR0X2q5kUgwcpoQW5OUeuNWbpL1IH2TlX6ReK7r1WW4krBZwv0jHlgb
	 RFOuHtXSJTk14bMi6W+0x8D2htQTNCoDJJjpixCL/ek6DeblFnGpEnwBY4QPvyqj+IFj7
	 O9ajzS9/gMJTXDM8ys/57sJgLA4nk4wNBBIbxrn90rUP0SSjUragNnuTZQvNqJlYLYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTHFw7YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DA8606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DA8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTHFw7YR
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so568443566b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657220; cv=none;
        d=google.com; s=arc-20260327;
        b=kp+mlqlNp3ybdksaHIuQgnwJeIY85hpqvi6hLMD22l/vfbS89xufctOmrJKFAsINo6
         6Y03PBpOKNu1taV29M0uofJxo1DjGapw6DTRBLv4UgjiWS24ZKYc2Ynaz5CKCY1OwS/U
         8wvwwX5bqbs04/v6N2qd4gfEBV0Adk2womWJDFqZrPsXHKlf7TNrWxL0/bbqcP7Y0sRn
         GqB5VJYB7nWLqsWp+b7adxoU1NIfs9HPONBNmOjIU0R//TUfMecRDWJTLtHRkj6W9gZG
         xlySxh1NY7+YPYiSJZaeV6FuuRNrY/Wzlqg7/xAZDQdlVPaAIDtSdGgbG17QhVPOk9f0
         tqAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        fh=BvVyFHrE+zf1ApwdsRQm3NrOSH5MCgorkYswEIJTSvo=;
        b=eynSvbyExdjeQA3g+9jW/AE8lDEZKfZymtoysKvqNqpxEzJZsRr176i1isNGET7zhQ
         iBNAxgYNT29L/KcmN3wkdik8YMWOfA6gqMtICuLop1kpZX0Bd3Zv/5Cr4mB+xn952Uqn
         D9ptXd7seIU/sYHLZbhvFYNWl57cYyc2WSUlIOZ/N+xgAiZ3c6uavB4YrSpCwiRzCB6V
         BKZm/+NQj8MVjdi/VIKvveztMWJzY/9VCJ5QDBQGPz7RAf6JMmPoedCUCX9FMEbdWGR2
         f7h+iuv5NrSeceUD0Gve6zJ0JH/oJxsnnj4I+VPCt4FZ/taz8wd64WbNbpQI/OEBfzv7
         1Ilg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657220; x=1797262020; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=lTHFw7YRO/JZaovgeHKopGd+5jiLf8yQPeqlz/OAsgzytrPSCg+/WlJ0IlaPYNtjnT
         cwjfFTqaNwzYoLIeHnhKFXZ5VwD2WzltGRC8Xx5JxSJ5BF29ydsb8iHREpMK5Zy7P+Qx
         P5IfX7TO5Cj8SbbPI78mPitQBFw2hLxcbcLniUSOSwcKnOHJY22hzixmktcbU60OL0KN
         z8iKvTjrvWDO4c/3krbJV0gDV08jh6cQwzUOi5AOHG7Ol2jr3WjGaBn6qvKLNI9TZ84D
         m1e5Pc5XtJt5i6Y6NKOXH2If75dTegX+y/4YKZjIWS+7Mw1Or7FvrlwbjsUvl0X/mk5L
         UyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657220; x=1797262020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IAppJ7u+LOoNpTq8+f99VQou2ghuPMbNcf+m2V2JEyU=;
        b=hpYr7qu5TUqu/SAliblYzBm15Mr7iHpmWriCQhIL6nh1uqOaZ6ALw5rIWLUGXTfchp
         IEO3K9/lPunValGC6iLGkG0nKAs86FwZjrQUrgxwFIMw6fjTU3TMwEsk/VhxO/ASHzC3
         cSCrBioPnG9jjNqiEtX8+8FxAIQM1ZdjaTarnR07HumdNPRtH62mpeVWrAtCzGFgm08k
         csazZu3aeE2DAaFMBlGk0CRR6fmlMCF8AbiISY9Z3aPl41bA6P9i9ix/sYItrf0pGzWf
         Jgn9j56ezewGCmtYcNeYzNnzZbpA8M8df5Iiiy+FG2jjH6Dj5A7IEc2xAdhh/GipNHQh
         yKGw==
X-Forwarded-Encrypted: i=1; AL+hErH4l04tjt4Jo/vFNwbCwcl0QW4RqblFZx9cGkhl6M41B0YURMr7zxsM661Ru9P4D83NSEZNAGb4Qyzk1EU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NdhTOT59DEDw7+cW1vFs3CBuzRxRhqE+YVXepSePMr7MqovDJ
	TdXcnTNK1qdlJpWB7wi4Qq1oD4pNOs/PuZG6VsXgOAvh0l/bQ4/tuEXbGkVwchhxc6JE9bDwsQw
	sF+wVb8weGJgZCxm7Vi9vQIJavfQWIJ4wDyDj
X-Gm-Gg: AZFdTZesPuyJS7aWq09INb8PoopfGTjOEYPG7bKlU9YktcjN1ov72ceM3B4SKHSaRPb
	PZLW76olK7PLN+tOJPPEEBI4KiS+JeVK+nkyJGNAPI7LZYIq+W738Z8CYmu2f0VTkIdShxe+LP4
	39ETG9ykwDUZLgBxeS6My/RrjNAvZ4iOd9xvGyxc/Pf9N7CRB3oHa3hxDTumuP6sJpaE4TWz3uE
	R+Lojdfmyb2wszF44iuXidfSJ0qoIuAifE44uhWGCp9rj8Vc60B4NUtGe09MHHHEjktNj3mAl2u
	mAjzPb4bL7T2X7IPoD7jx/HjMKdgnh83KABpZ6UWHcLxCqycMXwaJ8PlM7t4I6OG6mUNhyEnYL9
	VwFJCHQ2qBCyCUdbiVFyc/wHzyrKKFp/XUKNl+PfeEcikFFpYzd2N28kFO7k=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id
 a640c23a62f3a-c52625b552amr683441366b.30.1796657219582; Mon, 07 Dec 2026
 07:26:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128095254.358131-1-william@wkennington.com>
 <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com> <20261204231358.3790643-1-william@wkennington.com>
In-Reply-To: <20261204231358.3790643-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:26:47 +0200
X-Gm-Features: Aa3M54qWX0BvWmhNrmk7jw0UzWCRbmL8iofe0VNsLiJG7TnQ248MnLfobqooAyw
Message-ID: <CAP6Zq1hPUQcZGuwqWm9Sz9rMAU3==yN6J7a+66=OVBcemFzd8w@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi William,

Thanks for clarifying that kdump is the main use case and for testing
v3 on NPCM730.
Please include the kdump motivation and a short summary of those
results in the commit message.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Best regards,
Tomer


On Sat, 5 Dec 2026 at 01:14, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Thu, Dec 03, 2026 at 08:17:31PM +0200, Tomer Maimon wrote:
> > Hi William,
> >
> > Sorry for the late reply, and thanks for updating the patch.
> > What workflow are you looking to enable with kexec on NPCM7xx? It
> > would help to understand where a normal reboot isn't sufficient.
>
> The primary use case is kdump. Even for crash dumps, kexec -p goes
> through machine_kexec_prepare(), which fails with -EINVAL on SMP ARM
> platforms that do not implement CPU hotplug callbacks. A normal reboot
> loses the crashed kernel's memory state instead of letting a crash
> kernel boot and save a vmcore.
>
> We don't need regular kexec over a normal reboot in production; kdump is
> the real motivation. Rather than resending the old v2 WFI stub (which
> leaves CPU1 stuck in kernel text and breaks CPU hotplug and full kexec),
> it turned out to be straightforward to hand CPU1 back to the boot ROM
> and make full kexec and CPU hotplug work properly.
>
> > Have you tested repeated CPU1 offline/online cycles and a kexec into a
> > second kernel that successfully brings CPU1 online?
>
> Yes, I tested this v3 patch on an NPCM730 board running Linux 7.3.6:
>
> - CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec,
>   with 0 failures. On each offline, SCRPAD transitioned to the boot ROM
>   parking address (0xffff0218) and CPU1 came back online cleanly. (An
>   earlier revision of the ROM-parking path also passed 200 cycles under
>   load.)
> - SMP kexec: loaded the same 7.3.6 kernel with live /sys/firmware/fdt
>   and initrd via kexec -l and ran kexec -e. The second kernel booted
>   cleanly with both CPUs online ("smp: Brought up 1 node, 2 CPUs") and
>   then passed the 50 post-kexec CPU1 hotplug cycles.
> - kdump: loaded a crash kernel with kexec -p, triggered a panic via
>   sysrq, and captured a vmcore cleanly.
>
> Thanks,
> William
