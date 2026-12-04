Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383461;
	b=2gUr52QG9gCAey0ZmMWehfTrP1LOCTcR7aW6Ow3LcWLDUy1nLpCpgso73g0UDrI5i0Kb
	 I2fYrMPMWgp6z4K8zOZgv5VpK9B7yyxhYfWwodjCISsbv42Uxab6PWjQw4bLfB6k/WsZp
	 e4wbzfOM575wEVnbAwIh7NbYAzzjHAIPQHSpSaiLBEjAzV0bmGkEqWkSqroMJ4pNq4JrY
	 lK1bu6nK8vS07tis5p/cQ10ZgA6rcnYvoqt5Lk0RHNvnRuN5/0deqScbKooj7ZNR1LvOB
	 LGkLvAHxsmAb//3SQrVwx3c3Y/miwig0IFz8DwQXagCvHbPCiCQXZJjZaJxp/o+WISg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
	b=zFBznEpLy2v3Ib1j3spLzr/PfUq7z13UyMIY3Zw4bsGbjzuGLcwtfr5MxXsj6gp6t2k5
	 1R25E0k+bSYVlZQhjOpZJLlkNG04mrBqPJX48xzaGStTj1mtOkXLUfrarlfZTJrdG/6Hw
	 zt/Q07XvqzgSwT5MSDeqCswh/ZgjcGd/cW6EVPlI0xVxGnF83ZQhG3M18QDvqsVSQHWsC
	 hsaVaTZBJ8ncwc16PXDIw/zDVRlm8JO8atUnau42nfgSze69U6l6nmQ11UtTUN3BMapIH
	 EuchZzT+K1+hOOC2Tc7g3eNqj3O/T303ZdH/W6y1UA9v2HfLkXRgBwZegWh2evf4SDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E90606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so420001a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383460; cv=none;
        d=google.com; s=arc-20260327;
        b=B6qyQxACXGm3FWnqw/V1rsCFvCDL8GbLpwWMLnmuZCDbZqEH36Qgw/2g7lS40KcLzT
         tCBWuutZBsYw6W77HRsRGXu72vSLGhem85Wtg00X2fn+WfSv1Y5LftTHgG6RDz0esG6J
         SS/QlrvZJ0pxCTckL2uUxbb/4O3Md2Rl7J5hCKjn5UMQITBenzaNnUfw+cNelOZqRFJT
         h80W0K0WmO8f4M0tNSz0edIDjT47l4x3Lv+uXeoEZLzUPKAFf8bCgswIFpxQWkwlU74l
         if3AoWnYa0dub1769uX1hf5LkLmsVy787IpMJ+92kBmNDcl55o7lAsSfEwfQKQRIp1td
         oVNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        fh=bzXhyCuCG8e52VotL/TYtWtie+Ew98zlDaTq8XdvDdU=;
        b=r5hHKMCw6bOR+L84xKAa3uBiph+8E80WgWWqOwNIq25BAlvYDFFg3TQnD8CLmgPbtU
         QO76aL8SneM7P2WkYPAgcDxrTyb1T13X1PukiFqfSDCbL+FquY9hhJPGhJyLp/+3Avuw
         2ZC23BzmTXqiI4Tikk0sJKMvYbtYNfYMFcuW40PEf713BB1z/o24/21W2S/XgJ4j4Qv2
         FvRtKXQDQdK+M2rZQ7gygEpXOnrafoH4UsG4nMBwZCnAzGUQgdtKw37mqsISSz9S8WDF
         V/omvfgfUZvCdijxc1n/epfRJh5BzI301Eurrp9qNrwDSCzB4dUrLuMXcgj+exsDXyWH
         30jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796383460; x=1796988260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=FWd7D8la0j3aVfVei4owRC/eU+M9AjxnRTG0u2/LIYomVvEqmPEphNL3BQp5snrTMf
         Lwv/D0/ci1LNbgEDyx7tFnpleWePDLW45opa4IoCeHFLOIXQa5rB8v2Emp4WlkgBc17q
         DxFNLHpERnhJqOZdhPPZXdO2abOHYBedrFxro12O581kS0tLs3YaaVpaD/6kRRW/StJY
         9Rvl91LQj94AXt/TD+ssqkCoSN34GilXhGcVpXaAQHUkzwFOXEEvelKE57QHfI6Jqulz
         pUDh/ybF2XEmdC3PJIaegUL8Q+rLBEv2UVHYCnOICdwVsCZRe4W1H9vz8oPqsKbigtlK
         Cc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383460; x=1796988260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=r8IFqvBnWRs7yOd5ZABspAluQIPS2ubPlnVE8P0cT1pLvkYZnVj5yKtYDzhz5OYJkP
         gBYiDiYkGbyERoM3c/Of9ODCeDwqpHoiReLhrPdjd/xvUqNwUcRYG0wk7SBBIzhf22zM
         4r7RrMuL4/l8sFB0EL7nN2UPyK0cjefZjI3T0svtc59GX7H7KMj2+orseWAyVZ+XILhL
         UJFrvVK1i8PeiZBj8IAhORfLW/wzTFwzOafF9r/vKuWtRsxpLcdCpcjAoRcGY6vojYzR
         sMPOtZGWDptnjUgMDprswexl1QoNwcdu5e6ix/u/+qAk7dX+EygQrucB/eis3/pNJUYk
         GtAA==
X-Forwarded-Encrypted: i=1; AL+hErHshXs0lS/itJfC9FEwTtfoC8/+tOwPO6QItMm85Nk7nktIBQVWTHjylZ3Sp3Mixd65jDdAQqxKQv4f2H8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q7mVR1qldGE4bq//vWITaqupXxmbUPcFqdU5jaygtf1zOPIi3
	EWGLdV067HWiCeX/Fvh0loDiGx75SCp3hepvrVvuDMMHJGNaENwVYD2UEA/yQpyKIcVCf3ZdO08
	I4h79bz1HsNEb4QFG83BiKnTJJj9ylVH3JLH23o0tPQ==
X-Gm-Gg: AZFdTZcuVohnGaQ20AoxvJbgNrUH8wOYV1MRaijS7EZ2ZvtQ+fHyZwDeUqwbtT7BZ32
	3Gp/8SLjv1rpfHJi8K6SR+z5smhrO+p1PYlwHMXIkzmWHVK8efwDEFlA3ICXWTM+ZZWJOxQNKeD
	SH2dj4Qxo7V9V5f6KEmkpYXXmEexW5fi8GVaDPST/slA0N3ycVb9NMLPBHV0AZOjZIFaF9jBuQt
	jQVzIB5Q9zlbrDxdA35bS2zckjd4vLqG8QoBX5YhdgKtwkLYITzqkm3es58f/+0Z5FG9TGyf5hZ
	xBmNdlr4YTLPMX+//fQztKwZggrspkL4Zd6XGMRTNp+ejS55BxWymlrUPfC5l8N/wXqVtv2SVfh
	QZPNqG8vmJLpJ024wZQ75crzZrfuXrhDu+EY=
X-Received: by 2002:a05:6a21:6450:b0:3e2:7c10:d465 with SMTP id
 adf61e73a8af0-41562d15437mr1343002637.83.1796383460293; Fri, 04 Dec 2026
 03:24:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com> <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
In-Reply-To: <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 4 Dec 2026 12:24:00 +0100
X-Gm-Features: Aa3M54plhO-uOHiiH5ok6LFHjCH7U9rZNsdaluBcJR5c-cHU6kcX79Mdpe-ri4w
Message-ID: <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Moudy Ho <moudy.ho@mediatek.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
[...]
> > On the test board, the value that the firmware
> > reported stayed within one degree of the average of these sensors.
>
> Is any sensor compensation already done as part of the GPUEB firmware?
> Usually hardware has some factory calibration fused into OTP registers,
> though I don't know whether that's the case specifically for MT8196.

The efuse holds calibration data for the GPU sensors: lvts_thermal.c
documents the GPU bytes, and the ChromeOS LVTS driver reads them. On
the test board, the calibration registers of the GPU LVTS controller
are already set with no Linux LVTS driver loaded, and the value that
the GPUEB reports stays within one degree of the average of the two
GPU sensors, converted with the efuse reference temperature. Which
firmware programs that calibration, and whether the GPUEB applies more
on top, is not documented in what I have.

[...]

> ACK from me for the general approach, as for implementation I haven't
> looked too closely at it but am wondering whether this also means I messed
> up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> having a clock provider driver suckling on an auxiliary bus there. Any
> thoughts on whether that should be refactored, i.e. if there's a benefit?

A split would not change the DT: an auxiliary device created with
devm_auxiliary_device_create() shares the node of the gpufreq device,
so the clock provider would stay on that node. The two clocks only
report the rate that the GPUEB gives, and the DVFS goes through the
performance states of the power domain, so the clock driver would only
hold that read. The benefit would be mostly organisational: the clock
code would live in drivers/clk and reach the clk maintainers, the same
way the thermal sensor reaches the thermal ones in this series. If you
and the maintainers find it worth the churn, I can look at it in a
separate series after this one.
