Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580350;
	b=K7mbFI6zsmn5gdL3GhYspOfHyZlbLgj3tBZzXICcWHPR+knCUjOHqxvyz5hp0AoIkgBw
	 fkyfSx/XBhijdJhCsoICf3LfOSz+aT7hLuYTsy2bjucj5cU0rQPcTPH6poKBLJkD8qm26
	 lBlkg347qTzCFmK2HDDInl5X4OBOEPPNIQJ94IBbU25jEFaLsGFxAeOFKAE+oJsmUXx+0
	 61ATdw9kDde4JvPGcgqL+a7yV/9+L8SMC1tr0gprbqlf2iHUgTQD3SKBxMndv0U/dxqJU
	 Nwtr6oeERKf1DW/Wa5ghJZ53xtEp/eW1InkKzRgFou0mMpl1grMAILBt97y8/Q8eehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580350;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DDWqfp2X/NWl+NqwTPbjAREflDoWVkdiRhGAFzOTcpE=;
	b=kmgImQc6Vdsard4n9W3QbhANppbf0ggG0w8x3vTMR/2d5J8mqXhxivLvAMfZHt3As3ow
	 u2gNeSTscnK+m06nHqiCxgtUFEbBhfTDRUoLsosVES1SPmnRwup7V2hoS8oEEWxSh2ALJ
	 fLYVHR5fJlP6SbmbhaeVfthByc4un8c2OPgBUHaHFHbSZNz2hPeZgnFKVuduc9FnYc3bE
	 9uwpc4w2XjOvr2OLjCMSvfOXMOAAHRgfFxcT2HHXMDCSqEQpOiOmtPlekP3vvlWRHk9O0
	 /HywCoW2GEW6Sil+orQqvLWKyEz8MnQqZwFIaqH/o/czsxdQUUEUvGnm3Z8Odm5TJZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YgCUPt6j;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51841606A32F;
	Fri, 18 Dec 2026 07:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51841606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YgCUPt6j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580347; x=1797839547;
	bh=DDWqfp2X/NWl+NqwTPbjAREflDoWVkdiRhGAFzOTcpE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YgCUPt6jF2LZRinPY7mfAaygu491wHzuVRUJIEdXB+PF8mCHyd6Xkv/VzVwsXUbE3
	 LVuw/kOOB0cGHFdE2j633QUEMpDhbAk5s2grqWPnRERiQX2jwYxFEwjbmaYrq/JCdh
	 x94KyhStatKA3JRSelxUVDS6lwg56LUcWtnktV3LddoFNii2EP9ZnrW/fcvTgbixX3
	 +UZbDJKdohwoHNVhxnLyWpKTOu8SuVnEayqWA20KF+GWYhjDnkh/EzOo5LclyZKfYD
	 zHG/9rDEVLS2SHab6valprJY2YK6RY7tuTDhN9nxg3J18HatjmajNe4h1XaDaEhZ24
	 JZ0DmvPRc0KdQ==
Date: Fri, 18 Dec 2026 07:52:21 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto Pad 2026 (sycamore)
Message-ID: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3b13f9ea058a164be8c07af85de5803555a2a3cf
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> Hi,
>
> This series adds initial devicetree support for the MediaTek MT6835
> (Dimensity 6300, also sold as MT8755 for tablets) SoC and the Motorola
> Moto Pad (2026) (XT2575, "sycamore"), a rebranded Lenovo Idea Tab 11.
>
> The SoC dtsi is currently scoped to the blocks supported by existing
> mainline drivers:
> - 6x Cortex-A55, 2x Cortex-A76
>   Cache info is read from CCSIDR_EL1 (private per-core L2, shared L3)
>   Two cpufreq-hw performance domains.
> - PSCI core-off and cluster-off idle states.
>   Deeper states involve proprietary SPM and are not included.
> - gic-v3 with per-cluster ppi-partitions for the A55, A76 PMUs.
> - Fixed 26 MHz oscillator and derived 13 MHz clock.
> - Architected timer (firmware programs CNTFRQ_EL0 to 13 MHz), system
>   timer (broadcast timer), and MediaTek TOPRGU watchdog.
>

...

> Bootloader notes:
> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
> and /product_region). Because those do not describe mainline kernel
> hardware, they are kept out of this series and merged at test time with
> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
> dtbo partition (details in [5]).

If you want to stop LK from polluting dtb (with, say, their downstream
properties or android cmdline parameters) you can replace it or shim
with uniLoader or U-Boot. It should provide better experience than dtbo.

> Testing:
> This tablet has no accessible UART and the minimal series has no USB or
> display, so the series was tested headless with a small initramfs that
> checks at 50 s uptime that:
> - all 8 CPUs are online;
> - systimer is the broadcast timer;
> - both clusters enter the PSCI idle states;
> - cpufreq exposes both cluster policies;
> - mtk-wdt is bound;
> - both PMUs are registered;
> - sysfs cache topology matches the DT.
> Then it reboots the (originally Android) tablet into fastboot at 70 s
> on pass, or later on failure. It was observed that the tablet rebooted
> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
> correct or the watchdog set up by LK would have restarted the device at
> ~31 s).

That's an interesting way to test things. I wonder if simplefb works
for this (unless you have a command mode panel).

Best regards,
Roman
