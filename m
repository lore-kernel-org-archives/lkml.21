Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406089;
	b=MdF4ry8rRQkKGjXfafBdQ4yrTig5THYk4FRTPxfwrfD4eD6jFbvvVfpQP9HuaO6jsLGP
	 +dBvfel7sSGQnvtX0O79C4xd0Ku69c3pwrhbnJCHIS/a3Mvj/f7Kn2KDEC6ewxlRgJuNw
	 xqlh81OAPV09IMG6qo9Tk1SrvUT2QAoJrhd7CYjU27wL4da/ZzMMM8vS9ju3HYMt3QjWG
	 R0Upal9H9SaxHk9/HhOB13nivMpzKARXxnyZLyTAKOA0VCaZaCDJOd5JSxbVH+t79VQm/
	 yBXZIDBMfuXTLzPqFO5TcFT4yPydlVBUnNN7kXqq9m5WM4/O4bmidrgLH3CtI3vR1Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
	b=uXz/coRHiYvf3/LpFBoIjxisNCDa3K/sxTagfI2kU5VctaOq6mqi4caQ6GbRGcwS8nWJ
	 FN5x4oCUg1wxlr9/qC0IJ8ZSQvBI3FVnu6pG2ZcUIAm8/yv/GR8MYer2IrVri/27e3sSp
	 asAaoFt5aDMZas8KVsWMmRJRcPG2NjZZ5qqAsWaYfwFGMCPixyHakVAPKCojaAKS7rzpw
	 YaPrLwdtr8doq5ug2EFcGA6GdDhGIrxeNy26R41s2SFUAkTAWZRpUolkUXKK2C1Uo5VOO
	 TLcSz+yYzHFh/NWlc8PfWVu5OmDrxWz3Qp2B0bt90lBZ2rhifTtm75xqkH42W5NhsfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2587E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2587E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a85c656c58so1019892fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:28:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406087; cv=none;
        d=google.com; s=arc-20260327;
        b=io2EmkDC+pBx7O40kIkxeb4C33yR41ZUzF02SpRuM4k2vkNvggC0J4fq18z85QbysK
         N6w1Yh5za45/voZQI8EqQ+i66hDF5rNawisT4PnpuCfK4QNkg98tqFu8JwGfeIZtMMGk
         Z3GF9EYLMNH2t/dToc6nFbxH7heLErnArXy+Lsc7creqGmrPQMXy7NwkVhO1PpUKBh4o
         gDFXbRc4Y0ebawCpAgL4KqJTI/wZaHBLW5xIL0xyNvsvr/Bwj9AI90kGXj6oFjIqNSvX
         ukaxLsXpblNiaPJcrktaRQn4IwgyVAV3ckpk4HYcVnjudhAjGsorLgAzwG9Mgt34IInN
         +qug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        fh=m71bWtU6Cksd0CKv6Z6XvMXmZWgcKR8unlrbW0STJRc=;
        b=RxI502fEWfleVr+zNwJBjHVax576Yut/UcpoqUSYcqpNxG9snL3qaDhgPdHkknxSJi
         2f/z839RDS8JGdPU/C8UsQ7+yWaru5lJVoEYMka6kMnauHKiPfU5905p4/bZCW23FQ4S
         zrPNZg8YXbEJZolhwUJl8KMAZAg3mHUgFixTtMgxs34h/Za6S1qM29iBkj93wTmi2V0D
         Ur0+9b7yzTItFP3JooAI3AcIE0oMoIBi63PVBqZjuBbKvtF5UMl1BOY8p+2r/xn0/JnG
         GBeeaYBfHT/3BrU3R1K4NLoE1JQsAgjdVFaWBQfuM5fNXlKdus/eE5QvhgpGdJkSKs/A
         aEWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406087; x=1798010887; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=rC2Q50i0mcQzZWiJKpJNObyYdbvaIBCWQ2IcpX7rfffwOJm+vkMwoM3puQcIzyypp0
         7Oc21UyKhlmpyAWhqYCNxkO8i/vSGYwyLoGV0JcaOZDZvxDpM9DJFvlwIlRmlpaSnal7
         /c+8yG9/oGfJ7YyAcBTVO+yUZrOz4ISCdmYv7og6uhg2n0aMWoS0OM6geT0slCmAIeOP
         FHIVQnNV7L1qvjIB730DAPACM3jKqZPDptd3HrXcN4RqG9S4dqLChxKqu6638+/YhWlm
         dVCJnls5knoRCqobn0/7gsio9DNj6o0dJpGSKvQaFKqQ2GfS3NuXMGMaalbbAB6AVDOb
         2J+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406087; x=1798010887;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=P8AG0z6uoltDJ+8WYfmW3MEhCLFYsuM6x3VGZZ14iwPbAJ4kWB5RovQ6N/9srq2JbB
         DA/0fDZd8+dp7M0wpxvfQHRAP4qWiuzvKP5DFi91L5z4F/0rOvJ2G4ykoct2ZkRYFNt/
         xcAQoH30v0OyAaXjOp91zP7gfAZ/5smWqQiBXeQM1ttl5aBOxuF0W6fDrSfy0Ntw9nwT
         0XBf1uH+bz01h7fCDWttecpbvkkbdstj7YOUp+h7u5xmapd1rPzL5wlrMAHnN7Hk0fCn
         LdK/vDtNpohM/8KME6DE1eqznJTpHrQWEam0xnGz0xMLnWIUJvAiEjA4t0ODnvs6WeI5
         yCYg==
X-Forwarded-Encrypted: i=1; AL+hErHDNLxw0BuErlpbtRp8ATiKGTAtCc0RK4Wgr9SoGmBVAi5l7jnwYbvcxe56qQbQdr7U4bXSaoi+iA+Ze6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ2xUOGTaVJ/QYl+fpeeJt0PumYI47y3NHamenslLr26g1VSx9
	k9dl8sNicZ9lU0FS2GMKfNiEtXHeVssI2SXa09XG5AFFvJ/UR07aDtt2HpI8C/OZSyo9c3f8rAS
	iO4fnr8q3xDnRR0wrbFhdASvF+AJdaAM=
X-Gm-Gg: AZFdTZfsJ/LapfTTlPPFg9c2RsMg0lgUiQnkw5nmHYXJqjBfvQYS7GP6I+GdrravjhL
	KxNumgpGF8FS9wGs/DZd9thKaLfiIXGVs5wCCAyH2GNmgrh/14B4XLMH3ZYvIrHtPhzAArCJxII
	CCLsmcXZa8RiClUfxMEdXIy7ZCdnA9EV/o06thuHPP35UaidRKWoIt9RgVSrKyWm6I/yMQbXQop
	knnbw76/Hauv165bRGYlMEAKbaLXM/0EvV34Q/mztLNczqdrbH/j1xJpEZkmXyxKEP7pOL7eovk
	bMqJZDqCg4tg9ie2BnOBvm38XKlIgfgvu01U+Dl7CzvFKI+RueNMLM5txCv7RpiGKzds5EEoOdX
	dlByYh+Ik9abrihlUT7VNnU3oQ/KHW6jJ5ntScqY6VJf5lzR6wmWYAsGIBQhQ2WJl0KvTGIfUrO
	ktzcZHMXESc5/Wz3+c8gxwYlnWK7kda7TDR08E7LtEENzVqdM=
X-Received: by 2002:a05:6871:c687:b0:494:8220:8349 with SMTP id
 586e51a60fabf-508c2e34f70mr1828494fac.26.1797406087122; Tue, 15 Dec 2026
 23:28:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com>
In-Reply-To: <20261215223908.177979-10-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:27:31 -0800
X-Gm-Features: Aa3M54ph5htoXj2tlTURhaXhrG1HB8UAk6I60-rvoC5nmU_eqQVRZuJcLP0YBQU
Message-ID: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset
 on d11 rev 128 to 132
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel <arend.vanspriel@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:39, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> The vendor ai_core_reset() calls _ai_core_reset() for both master
> wrappers. For d11 cores rev 128 to 132 it clears force gated clock
> right after setting it, and pulses it again after the reset is
> released. Do the same on both wrappers.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  drivers/bcma/core.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
>
> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index a38a9fde140b..cf544525a1bf 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c
> @@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
>  }
>  EXPORT_SYMBOL_GPL(bcma_core_disable);
>
> +/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
> +static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
> +{
> +       return core->id.id == BCMA_CORE_80211 &&
> +              core->id.rev >= 128 && core->id.rev <= 132;
> +}
> +
>  static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
>                                   u32 flags)
>  {
> +       bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
> +
>         bcma_core_disable_wrap(core, second, flags);
>
>         bcma_wrap_write32(core, second, BCMA_IOCTL,
>                           BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       if (fgc_pulse) {
> +               udelay(1);
Existing code uses udelay, but I think usleep is better to avoid busy waiting.
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       }
>
>         bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
>         bcma_wrap_read32(core, second, BCMA_RESET_CTL);
>         udelay(1);
>
> +       if (fgc_pulse) {
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +               udelay(1);
> +       }
> +
>         bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
>         udelay(1);
> --
> 2.56.1
>
