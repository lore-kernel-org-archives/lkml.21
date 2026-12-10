Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916580;
	b=EgjV1jE87+ojGpytCbO/iCUMnCaRsb89Y8mw3NQsOxQjyFMu9G4FOqfIXhree/Y5OJCo
	 rd1rPZlE/FdxRO1A6muTV2/NCjsCWf6jeksyf8OCQ2dwKm3M3AiWJjfJQTtDXNWmoIq1W
	 OjwZ65PQZoZBkjOq3JEWNlGTD+Z+wWrmQlfDoUU7JqCNB9y6ClL9u8miNnLq0kb1HkRLk
	 QG9wXRgTgBRYSDltF0d4YMcxFx9BAWagJzAFCWzceB3WNQxdlkvqSPEW5CrI+Sfs86L49
	 yn1DgbToAkS12vLE24ZNtmmO0x/hKbuV5NrBjI1ZaPcMMe/CiAFvm6bQ6VBg9JYmhGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
	b=aF2fWDNSAWb23qMOvqzi3qE6eAIAQPt9O+uy+01Yxz+vxbqiUNSeulq0lSzh/zSLRxv7
	 G9E4m6Gmr2kt7V1SOdRhFzpMZRahIET9E4guwj0bw0fPvXIkIGtIrm7LPWWsjqFlV0bDv
	 qWwsHXgiSPp0Y+bk1veEpi7mFQKhMT3b6OOi4pmdVZvg2aoIzb24O9Z20WlNtxZzGJZ8X
	 FHzLL9fiGwKwNDvY6ffTXcFcnv+iJKzcro8D9iZ0aaokiVF8agjqUdpVSD92cqARr24HN
	 4q9UQmMO6teHMwtINj827cQFA1mi0dvsJaSIv1gXbcuLW3FG3ylzgvvIB0H/dANs61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE64B606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE64B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyavpsHR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so9086085e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916578; x=1797521378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=GyavpsHR+GJ+/Hxm5IzTUVeTAKS44zTbhVeVfMsKF83rne9zV0cekYfutVoxWZhJ1R
         kjZVGyWCyulWay9syqFLV8htwTQq9yQbBKZQNyYyu/Ii6DLs7/PC6OzIGlv/87kkbg3l
         2UtsmrQnyd3C8w8vXg81k+qdbSYRi05Il/lziCbay3lE2cpI0EBVHC6r/FVUDGakL/+C
         YPXE7qn/6vBRnbD2nNXwf2iRTXupXezrqfedw+Vown3yKqInMdcsWhml2rSveNZPJyhr
         0n0iIVWApMdkrtfb6fNmez0gfHPVAkOUMy6DVkCTv21wbb7jME5JzefIaUDfrov5eDvx
         fyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916578; x=1797521378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=kdLZZ9IxmBI+p5zdWtEu7mwR32MzVRpac8gW9O2ujbCC1lJZmuhYu2YAF9cNLhBXG7
         TvI4iBrDAbHWV3Fv4mSDA0dcw3SjLvOhNUFTIMkhuezFujc6miTi7CVYzEiaBuU6vg7P
         ZEgI5Ysi3wIlbTk6AlKuWZbzf26tlC4lqGJa2yrlvMmX3J6A72dEmHpVh8yLUk+WStRJ
         klzTn4+VfOsnOIs/E+gXuS3asNWcb3OHu5ABdjimy1HSfUMtJxadXj/PWSp9v0Nqh/7h
         I3XPxwgfIY324OEjtxuUw1D6Oauxt+FHZBNEFzyeEetaN8uw2V3lrsQpa1zEfBorl8x9
         8kHw==
X-Forwarded-Encrypted: i=1; AL+hErHyjxCfjWIGAfdTXRyX/Cip7+nS5DgwUu+bXOZTv8YpAhylZk73gMCX3L2yu0j5lTiKiu+fY3nhCiFy/TU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C9MSxlOV5BcunCciS6+b97CkOQdWif6wv66sWNj1F8oG8vIKK
	r0rqPnAxGYDBgV4H14Psuz+auV+RWngs6rIsT5UU6kiCBQtJByymVul4
X-Gm-Gg: AZFdTZcW3c0p7l8CG7oabU5xNrD/8wjOUbp6azYSZeAQXFkTgjfKzYGIKL5m9cGi1dD
	/IpB275yRfWi8gg+scNcEQomsf9c/w+0jqq8MISC9L6ZzfyccNbjzcFf7SP8oxXzgTUmNTLlIoU
	Qtb07hwCXkUDrCByCOB65v6/1b9Zi5/1yp69xUwsF/IHQMXVzWJME43/lQlLGIu+rJQJ47/8bmD
	YRnoq+Swl6uBaskpTAe0ChFpSBwHHfgx+sfx+Vaxk9UMaANiFWN/5cjxLYl/GgjkRolUtt2kpYq
	b96hG4gMrzXY/wmBm9dhgLxkhF9HHhflDcTKBT1BpgTWsnyTGMyT7HSYf+170K0jPNczujcDeA1
	8Ib38NE/orI/kY8o0WJe4EWtoUkuC6EJIxSiiylBnnEIwa0nbpIpFLHVshlOw2G6Nk92FGhdMqa
	YLGmnO/ErviwxLq713vnQRiGaFghKDsYM3GfJ0IBUFDxgVTf32DkvvL176UA5Zgk+66ksB5N76Q
	DlUL9VwV42cNA/wknm3KnSAD7t1pXszMZzA4oLTqHCfTGSv8AQXb8qNkQQsuaPU//lUzclqh20Z
	kAXE1pAGyhq+eS6wMYM7S5iGHiq0lLW63+ZtYyDuUl/V04Ga/ajWzHMWChy8yyDj8aT1A4rw6JL
	c
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr58381795e9.26.1796916578046;
        Thu, 10 Dec 2026 07:29:38 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:37 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:23 +0000
Message-ID: <20261210152926.355111-1-pmazzini@gmail.com>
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

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
 6 files changed, 21 insertions(+), 12 deletions(-)


base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4
-- 
2.53.1

