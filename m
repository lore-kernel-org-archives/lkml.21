Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339664;
	b=SFLaVd1waW4FlPm30YNjaEgfKfA3R6a6OsWzsQgN5Bhzz2+O7ZskO4mqOkjz6wnrGK1n
	 bVOGdwUeGkx/ZtK/FgHXpBTh+JiQKaEyQ1CP7Jd8yHrgJmcoNDd5CqROuFwMcabQYqdM3
	 xHK4zp1JSGwogmTXrUK8nopMA9Hs9Sd8zCUKjaxlIQpgCG1u6wX33PMaIJIP6bpBNqqM3
	 7AwM44vTHM2vsqSgTPQCBqIgmHGkpa2wC7CqtwuPqap35fIYC6YCrRm8A9wM73ORGS0gz
	 cFd3AxKRZk/+2bpjoeepRg4Ww7xfWbl9fqjlUM7i9TB9U8hZ0j1xrdiHRLjhYmjDW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
	b=IP/KJ4p4hEMr5z7G4N0iwRSjRXnXr+lAxLL1yQMo2hlsRHVPWjK5qepIJiON3DsGQg5V
	 u+mLKLx7ENR3wc32bQkpT359UxbOYZnP4eI6JlHjZLwEmnmTFw/O8hkI+sTX+73TY9Ass
	 j+bGBlGkkN+NOaSRWYpS1U7AONCrcrSjrToTm0aeOxO05mewLmbMVizJnkQRMOhAcakeI
	 gXerGD/q+Dme25TXA9cEJPe/Nkr0d1262EzA1+/rhQAY89q3NL6nEgW5p7AYRV5vHV6m3
	 hdGku6ZlOG+kYRNuELzrCr/iwcHt5gEWp3CHrEZNmN77SR2fC8mmcWoOE3y89O7YXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D48606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D48606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so7209705e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797339662; x=1797944462; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=OCQYtkJsKBXWZT2NcXTE+Mm41TYNVL6iOb146sbLCdiwOC9uysB4zgP1zkttFEdXJH
         P8sttrmEECimLf3PeP1kifnFX2uz+B5fo+lQaxZF9AlD02PvZ+vzAmErWnBAZLVon2CP
         XtJoNyEcIUrRqAfu3dZ3pO7YC44m95HpcGYGWJhAE0K1HKIzClfxJ0gGFjkZyCsYib8t
         nYv20Fqhkf8f37iZcbVkFBIF+rcN9IS8niI1zQluhyu6mgEtD08eK53Q6ubNeUmHPJmb
         ZEkJ/pix2jx+CkFIKCzvIjf/LAfW6rzKiBzQkP2NKK4Awfdskm3FX29phuWBEZBsOPHK
         vcCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339662; x=1797944462;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=timjjLJBNvswNqKtxz2Em8SH/D29SWwgy0owKNnlB8UjpL54LBdLGdho9XSAW7a1vb
         w2nKydIICY5oVn+lcy78jOuitWS280h4mIcAvpAbG+MDenrNn7HRIKZ7HnZUkNrAf7jE
         KU3AuRjyJLQCD3iyB/q1N02wR6zNwJTTUpQ9H7F+8z6GXcZfXogEKoCqqNAezSGHe2WL
         mqt+ETODRMoIMTqesnCJYlRTQXXcTz1vOI5uadE0CVW0in+VT5D/9WIsurxjHRWSx9HA
         w4FE7uVdP+ln6ztL5/vg7d6HOMFl6jfg+QqMHcs0iIaNHjaUxvWnbmnh2ucRn5ZPn5l2
         6CHQ==
X-Forwarded-Encrypted: i=1; AL+hErEuyxdJxVehoZOPIbG63bt9c4GskeuWNyE5JxDmRqdFprbmQUbpfubzjitF/kTifHn6rAB7I2e7XJ+zEkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOdBG3XpP9uWq6icqkgs7QM2cgV/wZwGOUdfy+QqsoP+bS0Bal
	+AgJrqpNwUoRc1qXtM/hU2ABQpKbPUzZEzyBxX/4k2/fKgJA3rbHjsv3TDx9QZYrdGIPNdr1X51
	0Tbhq6Llt
X-Gm-Gg: AZFdTZdQj9oAvkcATKTjAErzTd/UpWfuvIGWGoJO/m6bi7lAmSsJUvEor3JUihVgDqy
	cTyaiTVspcSLXdc0ktGMfy/q7yGbAyqRmxJx7bbzyaV1Cojia910RTYgqlb6z8wIY0owU9SdFof
	oEc+SsahaW95UyOLSuixnzj8qLHOq819UsTk/aoZhevR2XJ1a4GngYnjQury7/9oP7tLwmcGSSh
	vy6eRyYRYbB1gUzP01IUVXetbMVdcCOTdrMxg7YTJz94TAhmKkSwEuQq2vWi4K0T8WgkVSTJ3/b
	6Ai17iBBUue2oh9aZjuFShArd8d/VeT5tP5VwZu77rhRMd8EjJIqkmBvFHx8h91YkQuFsOOILV1
	RpECErnHpCezvlYIyOcYiVYxRY1S8w3K3sSDh0fgaFyg4QfJpKbtVLY1xzA2rdcHuD4/nfuo6bW
	9YBNYiG2EigFHvObdQ1KS70yWG9mwhfK2T6WqEuRSln9AW5L8KGRCnlJ8SKIXFpN80dTBT0S7up
	gHKTmRgLQiZbfwhIdlMiFLYzDAAimqy5Vx/m5teq2mZ2I2RqYDIe+yTcOiHkjntOhmFSCQIL+84
	qXB7NICKERMDDOboWhl6qSVtNmjZNELR+8o=
X-Received: by 2002:a05:600c:638d:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd8c1bfa5emr36986915e9.24.1797339662243;
        Tue, 15 Dec 2026 05:01:02 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm51276425e9.1.2026.12.15.05.01.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:01:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:00:59 +0100
Message-Id: <DNLBQGVS6LZT.2LRN8A8RRKJE7@9elements.com>
Subject: Re: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-2-a046cb62323c@9elements.com>
 <179729471845.3136.9703786091899524899@kernel.org>
In-Reply-To: <179729471845.3136.9703786091899524899@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The patch adds `ARCH_HPE_GXP` to the `default` line of
>   `RESET_SIMPLE` in drivers/reset/Kconfig (line 300).
>
> --
>
> reset: simple: add HPE GXP support
>
> This commit reuses the reset-simple driver for the HPE GXP reset
> controller, which the GXP SoCs use to reset the UMAC controller. It adds
> the hpe,gxp-reset compatible to reset_simple_dt_ids[] and adds
> ARCH_HPE_GXP to the RESET_SIMPLE default line.
>
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index eda9c698a95f3..fb20f52451fec 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -297,7 +297,7 @@ config RESET_SCMI
>> =20
>>  config RESET_SIMPLE
>>  	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
>> -	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || =
ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI ||=
 ARC
>> +	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || =
ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) =
|| ARCH_SUNXI || ARC
>
> [Severity: Low]
> If ARCH_HPE_GXP is the only platform in the config, does this new default
> have any effect with only this patch applied?
>
> RESET_SIMPLE is inside the "if RESET_CONTROLLER" block, and
> RESET_CONTROLLER only defaults on when the architecture selects
> ARCH_HAS_RESET_CONTROLLER:
>
> drivers/reset/Kconfig:
>     menuconfig RESET_CONTROLLER
>     	bool "Reset Controller Support"
>     	default y if ARCH_HAS_RESET_CONTROLLER
>     ...
>     if RESET_CONTROLLER
>
> ARCH_HPE_GXP does not select ARCH_HAS_RESET_CONTROLLER or
> RESET_CONTROLLER:
>
> arch/arm/Kconfig.platforms:
>     config ARCH_HPE_GXP
>     	bool "HPE GXP SoC"
>     	depends on ARCH_MULTI_V7
>     	select ARM_VIC
>     	select GENERIC_IRQ_CHIP
>     	select CLKSRC_MMIO
>
> So on a GXP-only config, the RESET_SIMPLE default is never evaluated, and
> reset-simple is not built.
>
> The later patch in this series, "net: ethernet: add HPE GXP UMAC driver",
> appears to fix this. It adds GXP_UMAC with "select RESET_CONTROLLER".
> Once UMAC is enabled, the "if RESET_CONTROLLER" block becomes visible and
> this default turns on. The case that is still not covered is a GXP config
> without UMAC, and nothing in that config uses the reset controller.
> ARCH_ASPEED on the same default line already works the same way.

The above paragraph already answers the concern.

>
> Would it make sense to have ARCH_HPE_GXP select ARCH_HAS_RESET_CONTROLLER=
,
> so this default works with this patch alone?
>
> [ ... ]
