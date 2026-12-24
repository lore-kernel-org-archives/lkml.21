Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092515;
	b=vfxfjKdZXc8ZpLZT6oxQqStHJq6ahyiuJPogzuBci2rfi426boCy2HjseIGgYNp+gDoN
	 iF6BVaFYAmeYPjp52cGQm6IMxv8Bx3jUCfWvSTKMvMMEFz3+wfOElnWuYw/FMe7Zsu3jv
	 KPdWMg1F5RgnPNRpZ4Ngs9Knzgfq1+rLOfXzspFLULdrC19RIDiP72g2YYlhEI+/95ysM
	 vmCBGT89Hklcm4N6PnY1GWBl+QIf5QX35XluVO/An0C+ekb+/Wjajv44HQCRkCXy85zkl
	 r2QxJe48pETr5N4SF6rxKpS+RZW41OjTRs4fMl05z0Ln5lkKzyNVNz3EjXJkBjqFxtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
	b=Emf2yihZgCD2DEntdNwWm8fjx9AK9FlyO6t369lZN7onqWKUPwLIFd1X2NC7SNnzGmfq
	 hrY2ZhQYZY5TNok4HztD3GwQTU0mDmjjhfgJVT9guh7VTA84E40VshKm/K+Oj9njt+46O
	 n0zWQH+8Qd00knd+m5uPTPbRg5DwAEnbHIluAowLPgXwn3y7l5AvFM9yrPMAac61nm9yu
	 XsjAmdqbL8pntP5VEeLczsc+P54wYgEQm2dgTby4NWBktQkFqd9xxsTzALNAfv98UD5v7
	 o3tN5KQQgm0l/A1euXKAxsWhFTFndANuI3ZCzuHW6OqYYw1R3GMTTK6G4AtfRZ8BEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56B606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A56B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866146dc791so1993835a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=hs1GNZESi8Lron3rn0Oeb4mfLh0TKCr4uDuCVXx2xqSqoFm/YM150NVzyxE82E/cSB
         82SJ6e1Dg55qQoqfG05+W3rGgAy+BFT+lzippx+WRK2cEBYWCaJrnesw3uPTSgNlMlJh
         fP9VnFjHaSGykHlPSJf7DpKMNJX+a7JUCylVHNU0VYXdG6N1d8Q+HSz1zsgoh9a/QDsa
         0BnsBeakmkjVj39yYTeh0yyy7J+EntegFbTn/LgUts3heamEcqox9bYQ2XWEb8gUTTpB
         AH7YwlDsKk24icOa3+JJ5e0Btj1Y4SQG2c6NQQPJiDl0cKdGOLgDIrAeMotEEmWZSGOC
         eE/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=bqIN0faVQeFqXpwJjLWaydhZOdsVnEI/IIV4o9YwvrI=;
        b=MpwyHYRA1FGCH5I28Fetr/rJoUO9MMxC0mdUdvLCvVNH41LCxP51SKUBJlc/Bv6p/D
         QIsQGsAtTUZGf9YyUEleCpYrewxhW8WEU/o7RC5VxvKdOwTMqLi/3dKqiNMFr4YcWx8S
         KoiDHLh6sqAf6O/jV5TMrC7w7MRvcu5wNiQxElED3f9lTMEhxPNJYUdc5O/Xk244Nd6U
         Jq0Wx1UkAxGppz907ydHlz7xV5F5Q2rPgMrYmD8MgAgZvVEwgheLIOI5tFLMzR8EmEGV
         oTA/qdUGPaEk9du9BxkH2EWOktVLQrDemt0rXb9LWIo3fmvZDjkrFCKDuTv5HnJESMeU
         H3Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=Ij2BzHbHQ/39sd2j8nU+lp1IilJMzE7ZhF8hVNctmU6Xn3R1XdB++Ju4JpbPn7RqeP
         BUoNqQBd8In2vHXWRD6bI0+6Pw8kmZE4Ziiz4Y5qjMkALmdbrFY8lRhRohJii4CnKo/G
         a1o+a3h+BtO2vETpFENCBpVx/tAebJr3eghA1957ksamRDPgSvfu7LMfmbZVHNXtPNpV
         coCisGdEfS0OJUEP7Y7ZzMktFT1KddYazYi9saMDBQePWvs1J3stImGNYECl9HUXHCU+
         SGpXYxRvbf/UUEF+JiPFEyUC9Adnykh4odQciejRE7dqf0Bbx+g+FD0T1hfreY1IGR67
         IvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=ahJhPxuqlihp+LCn2E9s3e39219OoulaJ1ly+NPv0YE/nCg1TcR7YluhzrnTie0XeU
         1mtenp7Dx5WgUR5GdAcSWJeuX+fFnUWUw7k+Qx4lmtvpRr/NFqqg+gLJpYfF8+VwRWZR
         pDHggYmIG4VS9ZxZhkAlYiYfsVcnfnejLvJuXD/VtJHcF/uFpnqOFZ/Cjf8nUPA830uP
         4P90BoQuQ+PrqbwtYJOd1hkOyRDOo+VXrzgfan48COLHZjKP6hN5oWuUqF6aal1LjfE0
         gRBKWr7kWNWnvNdS5nwNAW/nM5w5OFPTGYCXJaF+QltvSiVLvupiX2detfGdzJj/Wu1u
         KBZg==
X-Forwarded-Encrypted: i=1; AL+hErH/Qmc4/saDpBlv+A6RCVbp3yFCkTJqjFeJhTYcMAC+AjL8c6dYZDEhKc4fpk09uA9XHfDd/EME2rlQONc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJb04T+ciBoKGbBBttMyraG+p3QPrl+vPPWT5wHfNwtn/5esSe
	6JeCYVJ1Txr6I4g63vsrSyGdZoBkhxj1jYZwJzAA+0IYdes+pTJOTpHHGRIvmGrwe5NkEuHc1N0
	cRe+FB6Knc/paqilC4iEjTAVKzxXXFRk=
X-Gm-Gg: AZFdTZdIrgD2XPxSHojXeJt+qAHzgNKZhho1WlSwVS6h0NwYoJLJNRB/6eTprC/urn3
	cs7TuTVgf3SYn0DxLWPW3TCZzq+CQ5wA66+xKyjBLkYJUcl6z8pC1vgifErScAZLiRtMewX9xNZ
	j305AptdfgpINMmWeod4APv9pxoyd/RI8pXpDwrH2hRMQrfzrgaGYB9L4LnvONpYv/UE/B7mXqV
	91udd+LEVtwbOaDoGLSV/16rdMP2XJWaX2F2SU776rYbrwZ/tCWEArm1MJQ15KTeptJ4C7NMmOs
	WgLadBfBqGucG+j26AEkDVfxvNyQicT8W5F0HasS8CBU37UdY3SLZEMFuAy3zFdUsGfFlzKtmm3
	Su8AVCq14pIcSxN4r4taMrHw8Dh8X3/4s+gT2neeZWabPfcgFVnX8VqeBrns5GVybxE0YFWj51b
	bgUeS9o4EESpD593dfU8QLXNEJCRpwBlzozs1y2K/LgtT6QUYkQDMm
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Alessio,
>
> (Cc Jie, see the b67 question at the end.)
>
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.
>
> Ok.
>
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
>
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
>
> > Not enough, I need to recreate a virtual chip that wl can drive.
>
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim
