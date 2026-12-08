Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749194;
	b=paR1lf/Fk7qb2BkKjczTEn9DPNk7L7Ngmp3psvbqZ9/sPdZZV8HKZHmkasL+Gvct3cMq
	 /90CpZIW62JxnGmMSV8diAQy1a5M8mNlb9Rxj857WzklPgrkGMLEyVkZGyu3qbfNRp/yL
	 gE9Y4g+WdqIU4JJ9gvAtObbeJ06JEiNf6mZjoFfA54VzuWT3eFPybUWFJLUSO7bjRxPd0
	 kkORQjaM9nHGZIytc7jKbJ49oiLjbG3KUWUI589Oh8l3YG5R30r9GO2u0fyCn0q45hWBa
	 GjGyhCya9tk71r0D/oa5FIpT//gtb3PqcxE04nnsH014zw8eebUU9GG/JOr9RZC12xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
	b=ABKuFmZ89jkhDMo082fBEcA/btw4TiSu0v663AP4p5MluyMrqJHuZ+BeWntT5WFpcZUW
	 AKbin9IWWxWEprFla79bJR1eP5UMmonQR1e9WAR2ZdzrfNzE07t3sIdBNU5WYVJu98aHx
	 ub1WNsIVk5/ywDCsV20tfcj9ybgbDVL2eT8Aj+7mPznqiMZLVZo48aL738QLFXL80gvh2
	 Me/aV10NSBZAZEOKlaPGkWj1d2OCHkw91K3Oy+YcCjcFng1RgHambWsOtTDyhtuJcxQ4G
	 jqcSr6rkHQZgqhvt16P+2CToic5gdjo3o/ptT57k2TndwpjfpxoMdMV0DFU5TP3Wf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O1x+/fCB";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A8E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1x+/fCB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so7514144eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749193; x=1797353993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=O1x+/fCBWHHQF++c5sgYCvDCGiKYitThtVk9wjXgZiaS5lCqlOK6vGgNBneAwZPZp5
         J/satMjg7LgZvz2uaP/WU+z0n2lZNKZplC9U9NPxybCu5O7jePZo4byKx/2+5Sf7sNiy
         eVFOrwf1jLkD92lcAZgDOBfnDVmxDS/XUQU78DrzsW/vr/yJseHN82FhQeW+7kFblmOs
         qSEIUuPxFD0e4t/DV8xS6e38e/HxlgYoD1wUVEpCYjFakYv+PLQ/jTmmRiRb2NVYmWWa
         hI+XJkwmHXnyJNKK32roM946toAkxk9bUCBqE/7ip7uR66DOnOXoTPueaE9LNnnfKMfa
         eWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749193; x=1797353993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=ie2TF3sxf8wAcVKhE6fGc60Z9Fs66iEw5nUO2iVaCPZa0MRLQfAxCp1VPLF5oiBEDc
         yfTKcl+QTYzgbLVZ01RI06vbW9qugVGoXq9vQu6FrsMsmtOmhmvpJ6n4CFUAg43gVi7q
         bxEZ65nV2zsPSD2kFEyPFl/24fUHoelrx9Xm0KwgS7N+L5Y1o0WrcSlAF2McxtEuuLwU
         pULS6cL5X5gepHp7ZMvjN1PJTGrDbUT+yFSgSUjmnmRe1vKF/yzilUSpnMUz+6UF8cxR
         5z5A8gIJi5Jctoac3IHqS8Uulp4avrbjY4GbYAwkcoSnXYFOKdYzQEXc5vZ6TY/sVukJ
         nb2Q==
X-Forwarded-Encrypted: i=1; AL+hErHNO3MvVgt29L/3maP406iDf7VHIeIgfn032nOob6LfdAJxHEkrAAI06pVQFFHeHiI+LwU6QTt2uEWeLhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O2qf067ofzpiBNv9Ek7BDi/HqVaVBSHgjjmE6025SPkECB20X
	gIpirpZ4yJ3WYZf3TFe7yPDtqtn7z4KChI9jatjx6AfPBYWPERs2/n1i
X-Gm-Gg: AZFdTZdawxSCc3QsfdWhHjMwsu6W2oJHMwrF+xVjkfldg/QBn6rNqMAZSgrYHzXE+2E
	5Akdikvea5ouZwPics8TZABQYeVa6KAml+Wp5xIoBOmlu08tUsEdp/jUz/uQlvC8X0v5mZdWUNc
	UufxSN4hzgWdpzykkfFyHt3wAwHu3/cDdAgkE7vKrEGnFwHP+o97bFxt1ItnqQ+PfafvtqFVCHB
	r1KgkKJ4Zpex7ulVu+VcuN+Kz+A4b4WoWyBWFF3huijZ4r7xRYoCtWtpJnbL5qqYm3GIVi+cznt
	5gIIsuKwEQI+zuBDdlgNVRRCF4QoJCrguqZtQuOaIexnubxRc/gurVT1aNrBP5DKwTTQEHxda2V
	0uT5R3EdI1gQ4FF2J47arP1e8Glf23RuIvlOvKpWfnPEDs4fA2B2TNcwzmp+l/NTdp4Tb0VwGPo
	213/SXn4DAt4V8ToJr/jqQKgP/fe1nsoiCjv/Xriq10ip7BrdcilTPXJQhavWMl5wjiwYXeAo3n
	ZDVhAbs44X8g4LcnNBsx4QU84qrGJwf5Qj3V6R7PHLZySLWO2BE8o/GnkaDENo0ZJzIKEaK+V/I
	Vo7PhgjO6BAxiHosv9qWikmqSqqhtUXYp9jGovYY8Y+WkW4qLUyFjJ2wDPOX7z3IB1uawMPF3Gg
	=
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr98556eec.39.1796749192528;
        Tue, 08 Dec 2026 08:59:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 16:59:44 +0000
Message-ID: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board.

It is v4 of Simon Glass's series [1]. The clock binding and driver from
v3 are in mainline, as are his pinctrl series and the serial, watchdog
and SARADC compatibles; the four patches left are the GRF compatibles,
the SoC devicetree and the Mini B. With no v4 since July, I'm carrying
them on as offered on v3 [2], keeping Simon's authorship, with the
review of v3 addressed. Angelo Compagnucci has a Mini B running v3 and
offered to test this [3].

Changes in v4, all in patch 2 bar the last:
- List all four arch timer PPIs: with only the physical ones, a 32-bit
  kernel outside hyp mode takes the physical counter for its
  clocksource while the vDSO reads the virtual one, and with the boot
  firmware leaving CNTVOFF nonzero user space's clock ran about 146 s
  off the kernel's on our boards
- Jonas's review of v3 [4]: gpio-ranges cover only the pins each bank
  has; a comment names the GRFs the syscon node groups; the eMMC, SD
  and SFC nodes take default pinctrl. The SARADC stays without: its
  inputs share GPIO4_C0/C1, and the pin data (from the vendor kernel)
  has no SARADC function to mux them to. GPIO4_A0 exists (EMMC_D7,
  ball U3 in the RV1106 datasheet), so gpio4's first range starts at
  A0, not A1
- The GIC's unit address is its first reg address (Sashiko). Its other
  two points on v3 need no change: rockchip,gpio-bank.yaml allows
  rockchip,grf in a bank node, and for the RV1106 the pinctrl driver
  takes each bank's IOC regmap from that node, never the parent's
  rockchip,grf (it returns -EINVAL without one); the gpio2 delete is
  tested below
- The SARADC compatible is rockchip,rv1106-saradc alone, as the
  binding has it (dtbs_check)
- Vladislav's Tested-by on patch 2 is dropped, as the patch changed
- Patch 4: the SD and SFC pinctrl go, now the dtsi's defaults

Tested on a Luckfox Pico Mini B, on v7.4-rc6, SMP and UP builds: the
kernel loaded into RAM by U-Boot, the root filesystem on the microSD
card.
- The arch timer runs from the virtual counter (PPI 11), the one the
  vDSO reads
- The SPI NAND: the first 10.25 MiB read through the SFC match the same
  bytes read by a 7.3 kernel; nanddump reads as the mtd device does.
  Nothing was written to the NAND
- GPIO: a line that exists is requested and read; lines in the gaps of
  the ranges (GPIO0_A7, GPIO1_A5, GPIO1_B4, GPIO3_A0, GPIO4_B2) are
  refused
- The pinctrl debugfs files (pins, pinconf-pins, pinmux-pins,
  pingroups, pinmux-functions) read whole, gpio2 deleted on the
  RV1103
- The SD card and the SFC hold their pins from the dtsi's default
  states (pinmux-pins)
- reboot restarts the board
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are clean.

A note for anyone booting this with CONFIG_SMP=n: arm_dt_init_cpu_maps()
then WARNs ("DT /cpu 2 nodes greater than max cores 1"), since a UP
kernel takes the MPIDR as 0 while the cpu node's reg is 0xf00. The SMP
kernel reads MPIDR 0x80000f00 on the board, so the reg is right; the
RV1108 is the same.

[1] https://lore.kernel.org/r/20260729133609.3465563-1-sjg@chromium.org
[2] https://lore.kernel.org/r/20261203145959.700574-1-weihong.guan@gmail.com
[3] https://lore.kernel.org/r/20261208133033.2212023-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/77db5493-8f9b-45e3-b313-a90f7a2a8187@kwiboo.se

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.56.1
