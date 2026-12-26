Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=XoTVPDxEI9qzWuo7ukNAyYGrsRtSB/XPCK6lVkrpIarZ3Z0VOjSS/EhI2V4z3w65JKbU
	 c+BneJzoAWBmXJxK5JYBvf4xHQ/j1iqu6t+Zc6P9r8uVs2a3TJv6fnG7aSFIpSsDB7Z5c
	 H2MIMA3LCHg7OTofq4hXPXUEVhRL5a7GgaGXxj44yQnbED03Zxw7yM68mx6lm1AVzmbpv
	 jNkljCjhJv8vhU5u496lMg+dZBIWdDu7mFRV2AJholBXBaGdhTrMkS7Qcw5VOTwynM8tp
	 Mu+rkE8Npt7hb4HsIdh0GeMS2r53nR2rZtlXOo8aAXF3br4WvgInGAciCRvitqs/jEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
	b=r/QloP0gCW2XVVEIL5WGZOEje/AKBi1/DjvqLtDFO01t+gKC1FjslB77r5T+KrvuGp0u
	 udaheK/743kExXcz5rvIIz04y2R5h4+pxc2udHO8axrvvuKzj/IDmjLRZnd8PVtZGfui3
	 ZDORndTLS4sb8qYT1GlqrAC0jNJw89o4AOFN7YZLABwM73VYgm6HNSn/7/arN1LVzXEIt
	 GEVTbvgoqgdryzT48fO2Pbm+pfLPlU+FacPAEkbjijinK3a1dX6BLrA2252tArFc/aaOK
	 YeWtH50Xvo2EenyZ3BEovQH8MG1p2yrQ/dEuKbQS5DXTDi7tWS6wzu3AMqgLJkPnpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35714606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35714606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC6cis9H
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bec6810a57so37423641fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294630; x=1798899430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=PC6cis9HyR/mT9vN0UO0XwMt420ZQcCWdtApRsEgy3UzMbxSSmXy7dWsQ6RRzZOrZL
         g6vx3GjGWpN3HN1/oS6YpGbKgf5o4foxGuhRIx+F+2Uxsa6/lqfkQjurOL3WaZRT0ZAS
         M+TezQZ3PQeoQAVuWOhtlPHubWl5ZmQ4jWdyClUTY7F2SNUauK92wjxR61qLxZih5ivL
         VwXcprOxM2bK1ZPVuHPrXA1GB81huh/XWvuUDwXIPY83GxU/aaXueP6QBAol8a0yDBMF
         6lG81AMjAg9iBkqUtqnZFFqN0PB4/oL/CR3idnR5kmWvnnLfUbop687PQSEtzSFS2tVS
         ghbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294630; x=1798899430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=HEpceLP9QmoTEg8ZgAsB1xRgUUOCTKLzIAOB9dnFuuwW5gCWcb4T6H++XUUKz/W4lA
         1NZuMDVA+hMe45gDWyL9aECpkWW1tZl5RL9EZDr1T1If/YYKgMC80AQXaqTzXsGRr9T8
         X6TS9f2dIwEfZGTVdwnkI2RpddwFE6lsfP3zBEDrguEnfK5kthDeehnY0jiLo+0mKXpL
         F3bMf4rmexQzezjFBheoOx5KwVDDkiNS5wOZ3jk/tvltU5DrQH4cmYF6HPFDy6XR4iW+
         ezm9u8ooeTijJ2kw8nbHBGa0LopmsFKzNn9S7VSBl/6HnAZjzqiApybQtbkNWeH72u/d
         b3EQ==
X-Forwarded-Encrypted: i=1; AL+hErFMyTkaUI3Y7iubbvc7iZOzXb8YnWgiyA6G+fsED5wVQwseGDudNJih0z3ufFTdmTzpRfcij34bSjE+O0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc389gUQ6ZNfUPhG4mRzR0RLiUx3bWK4bm28Ro+5HntxrX5dMj
	iocsJJTCm4UiSt02rOmharL1MeeU1TnkYwwt5QyZiHa3U4pp0lr65DVu
X-Gm-Gg: AZFdTZcLwfIONlndzyXulRwP2SXAuFt+yLvV4S8L3fgQ/p0Br1WjP3UhHI2cjWU/L7p
	X16pl2ZBUXNvp1kV4FKRCtYtHA6tSJdT1DO3si0Aau4JMMMmYfZhgOuZtPKbD1JXeRnoNRVXTMW
	nN21d8SqF5xFEkkMfYhjNcpHanhoOhZpJFtbd/TOlx7vF2g+/4vC661/X6pMJ19G/8sFCqJprSY
	BFUCIJgVG9M6fUxntZT6Lyy37KqrFxlg/lo3qwKv2uewPWniaIratROUsRWHpIIkMI8pWOT1WDv
	WTnV2BU2Fshja2EY5Wf+68iU/InrrjhpaL7vbDarTvdJxBto2dtDVPiYgsf+SGIvT5AKTjyRNaK
	tbZBs5vtcihWfUL/N99vnxAhwe+U6wGA9e65+bMpulWkHIpXeT1goAx8+iJAKJgexDWvMkL2+8p
	rljiFoa6ZCpP0taT6dtbs4n1u63cI2URAkUrB2e1iRdif+HzsDRKYT0gCLwPhtGLOTbh/9A9Ghq
	nCxW/wBTtNoBJa0KMsr26mxKZkHpU5P25wrIjHND+zw+2rNtr5dy4y3kfpSFas0ED8QInUzQfAU
	W0KBAmwU4coCwVXIVX4ZpwRHcQoT8/BhLkJq8Atm/Jvyaiy4tPgpTzLh8KsCkJb21A==
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr31879561fa.14.1798294630008;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm49838281fa.34.2026.12.26.06.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:08 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 16:17:04 +0200
Message-ID: <20261226141704.24464-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Stefan, Uwe,

On Sat, 26 Dec 2026 09:44:33 +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

I don't have a Pi 5 either, but I tested both on a CM5, which also has
the D0 stepping: stock bootloader 2025/11/27, next-20261211, and a draft
CM5 dtb whose root compatible ends in "brcm,bcm2712-d0", like
bcm2712-d-rpi-5-b.dts.

- os_check enabled (the default): the kernel didn't start, and the
  board needed a power cycle, in all three tries. I had no serial
  console, so I don't have the bootloader's messages.
- os_check=0 in config.txt: boots.
- "brcm,bcm2712" added after "brcm,bcm2712-d0", os_check enabled:
  boots. Nothing else in the dtb changed.

Phil confirmed that os_check looks for "brcm,bcm2712" [2]. Andre wrote
that mainline U-Boot picks its memory map by the same string [3]: in
U-Boot master, rpi_update_mem_map() in arch/arm/mach-bcm283x/init.c
matches only "brcm,bcm2712" for the BCM2712 and otherwise keeps its
default bcm283x map.

[2] https://lore.kernel.org/r/CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com
[3] https://lore.kernel.org/r/228b6779-9262-4b73-9864-d887da78fd0e@arm.com

Best regards,
Artem
