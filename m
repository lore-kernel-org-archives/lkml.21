Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028423;
	b=1TZBGBwp8k18DWccQe0tyTIoaEWUX3IijYOGheB/+fbETXHscnBKAVeKpvNsOIGsHXLJ
	 QdOmr+kPNJnHChfdcYfGpmQyBojxfRBwS9heT0W6R8SlnX0UtTKXKojWvR951kyFBk5/J
	 Lm34154WUdwHbFP0v1HRqZI2oSXBuAn/P5kNtz8v7mAcVGnOjfJkGxTlOAKMIljcRcR2O
	 rORG0bomoSSWq7Yx31Px/+7eqNeZIWg+lvFGUmQEv1uTW2p+S0BJCregRWMY3lWMRZygm
	 4LT/5w6tNeJzhGc+lkCkU6Xo/pjWSiLpoHDrLiizF/DNhJa+ANq8pjgiJ43Gv9qFtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=HCSZwHod2G706sn6/4QDVYwzcb6m2UOXaChAnDi02Y/gHn2MLwZavd/J/Yrr9Mxc0x+o
	 uiLQomyT4Wd9Bx+L3R5fui8U+cnzQlNWilmMw3OgRCPJ4X7h+IqW+geg469U01FCZhQmN
	 1PBKBGbqKbNx8CmnXAOmWVINn/lYQDKb1cmsL7IuKYUEFVkzt7t8SH/Jahp0PbUtglOIX
	 VZOpe5D4Gqgn45q1uULaoFthLf0xW0ND5z4ak09L1fR4kiiJqmy8lLoe6xdzf9h8jpzJI
	 lzrNUE8UhsRQUU3KjrtVMflvHFO6wv756xT73mfltn+6R1h/eLhx8oPIeIbg33iORfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC41E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC41E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHQRMAAZ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso8856925ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028422; x=1797633222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=RHQRMAAZnLUA3L5HCgYCnqHm9O8JW+cHAqmO8mUhZPoMYxsTzGbQK7gMgjt3C5yZoR
         NYH1rl/LHINiFzzgs3IgNtAM9AmV6SQlB+tZP5lXlGs1B6EYWsne4T2Bg13dVv57YNzX
         /0HrtdQKxO3OX4JLLAiv9pTH+icmpMLzB7W50fY0sIqkiDN2z6SzcBz6/Y3yH3ev8VH4
         jjh2j4LA1tAQFtW2VoLEL4naLbRr290WrY+eMhHiqeqZpz8mpKjAjhiP35riFkx3AwI7
         yhfHr7Oldf3vbLb/cG2hvQ0mK9sKonu8M73PexPmgpFLRB2f2kx4a0avO62V/hZ/cPoo
         H6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028422; x=1797633222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=rOFisVi2fG32RRDcvFEbPKcEqOfWqkmUt2aOeqqSRg5c4TK/z2yaFJpr2EDo3k7Axf
         7CenxMOQ10x+70GF5nX2VohLW4OPOB8YEtEkII8T4NMBktk9Wsu6buVHDZBUBhkMPGMr
         Ip7ex2KaAAaDfC7Cvj//Dtb1i2KpguUYGhwtqdWU5kkAks82mw47DyfXFmB2ixf+5ZuJ
         VCjDTVwMLZUfJZaYVEMF+6MwRXmJO64LFtYmDyu+xfKp6gsNFivzKvhk54s/7d7VRqnf
         b2NcUsbI9piGSY/6iZ6oov6vHGoRM0pgTiPyP7CFmghgVb4MNpUVkSEIxazkGgM4Kuok
         q9qA==
X-Forwarded-Encrypted: i=1; AL+hErEVylJgd7oFJY3AyJgc9snHY57fjcGL8AlT1YFwhIfqDnsu4rHFOQvObh6328WnoZHeGeU8+juCP6nu4n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJp7tR6Iyj9WBEawFFh4cPvceF/dYwDZ/WxHRICImJpipeawCK
	cTiTRbjs7Tl05ZI/uFRW7GNytJhPXQJBqo2xCgNehinNfEjeVI4d7Rwk
X-Gm-Gg: AZFdTZdnZKZGMdxepeVKOok1hX35WEoxVxTwYQqBODpGug5vdBILjEE+X5EcFghLMG5
	YXwCE1WCFCjzgLakurKNUIhFKEv1ylNeMZ3+5YXGdOLfZcyxft0aIOrI3Fc4M5VbnooR7LDkbr5
	ZMgfUO7S2SDYMH3upxrYnV+Ebbg8otnUnGGDKp7lx3y4+/4CoPyYNzGebMA9GDchdLTcZ9se+4u
	6xdn5QknJfglSC/2SqP3EAq2igP6rqGUBQi4wg7jm71BVvHcFXGmY+yRRGBIy/kNWWTcBqkQ3LD
	FCbxOXP+95aXwZz/874gMr63B3V2a8iQMjT2dgERnJntvvNVjv9etdrv6NtD2RFwZ0rboyH59rn
	s2xw/c8+5TrbbYT3kCbTjklcCIAy4/KLdIAQPSPhPPB9D/2plPv35yxpe2YGBJrFCr1a2gAXluV
	1ekbmyYldi3B7kMIhUfJqbYhB8H/z6/tjD68YZqGqNtxIq8G2MtajVJitvXq7TIh4Ik2+qq9h5M
	xC/5G3s52sP5lPMzHPWakDSgSttdUtUPC7JEMQ8ptc/EHjCIm4Hv6hwhVqbURVCJbY9YxLHfh5Q
	p5FuVevZMyAPU6S18dQpC4TuT+tx+5XPtyooYAnUNSLeIFpm7wdddUet/Q==
X-Received: by 2002:a17:902:f650:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f49f579e91mr227105ad.21.1797028421893;
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a40c9sm26709975ad.51.2026.12.11.14.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:33:21 +0800
Message-ID: <20261211223329.1541021-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

