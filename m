Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781275;
	b=nfWeqM7/jm93XjAn7wYYHGWxZHIJ2C3GeQCz6zCslW1I6VpMhZ23ekq3KmBP7JyMnq2h
	 j0mQ1Yx4AfjaoHLzbHzx8uYlT8Zh4rZAIVb6YyMIK9D6FyQUZQelW9PmUYdqWiKJFT6b/
	 8G6kzurMVN/PchhjWmqEi1Q36pD6t5Fl1zeZ+apMzYqbJJxui+PoXio3rrkcN9TFKD4ep
	 1xCxNBPv9gqnM/h57Ac1r7sWDgEwjggm0WvRoYJv8bdjHnBQxHx84NSdyMj1Nt/pbtlqx
	 5TXWIslzTsypdi3FrD80J74LdOPQEYyQH1zvpJlWlVyeWQsSQSIZ3wRWKvWNoNQ51Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
	b=tBaJ3AuiL7tIu+/WcFK0kcPCeT6VqXZlZwgzm3ylPHhsyOH/lG9hSE5Xa3pMInY0SD5f
	 CstvM0rDW9sgbZBPL4oOk/BC2L5yPvdsv9L3cf8W+y9E6n0/jxe3UP9sUvRcSvS1DMFVW
	 NExzvWe+fcvjZs5aont8JmVhEkoDarqzxJQjPH9cbJqjkl9xQdez2xdpwyggbPKc0DRk3
	 JeKNrmW8VhhV3jNRka7dyjM+raktnK2irkP/jCjNfAndBwQQNJaW4h9mPZ2DWzmYGV1FK
	 RF8R9vPKeBvGwg7cJnm/ZC9zSgKpnJZUW/KVm3J4CKN/z17jb9Hgpx79vpcU6vdtYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6RAmmwe;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC23606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6RAmmwe
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3869f03af6aso2559253eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781274; x=1798386074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=n6RAmmweybNwdlwgmNy5D004bXWIAzIZHJ649iiDlVNWjU7Qm58lFhDCMiebW6vKrf
         JYFBkwSOnQoE/pq65GhPXhXnUX9iIQ6KU1+TUIx69RKBx59kyDhl0RX9+7GA4TVMGsVn
         oFkiMovIHGOOvhLS2xOB/zyHSaQaIiaObOp65vLK8rnP0gs6T25MaxwEYnhGOsTsE1TK
         UfSi8Ty+SfTV9rmWnAwdCnXH+Xs5noPiuIKpahaYrGjbyVvlhV4V35Sgf8XG8rVMTGbP
         /rZe+zfqtmAQt7AW6A71kWEhLyqma90uYmlm+YmnRiQletjXzgN3un68bljC7bl7CclZ
         35+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781274; x=1798386074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=QtSU8Rlh7WbaFj/C3nQ5zN3V/Ud8/txXxFNq1pgTUPhT7vqQ5LXa+6VqUymdW7Hz+4
         DtCEVZ6LKqvc2dvaVQDSz5RDmZIpWUfI8cKpPCYNl1Lvx3TwUQZhsMRm67l3pNMyUHsS
         bSBgVVew+qIen77CyKCAXKh+AHyXz1E3+rgi7Zz7/IxkuFvBFbcEWhcx/wvmgmP3vaXf
         VFL2Uxxb6pKkYjLBqc8iDwqY0ye6LA2g4IMFG1DuQapRGBdV6+2PUTnVAVdi2VL0Iuyw
         oRUolEs56IehJyLsEj3lmm4a75NCwAiUsfon+WS2hzTEQQHyvTb282HsZYWQU3PVxp/L
         MPwg==
X-Forwarded-Encrypted: i=1; AL+hErF/Xxp+KfT5hUa9Ko7ymlWpCdv+SOTa98Tw5Yc4MoBsTsshdBs6EK/20OmuSacX12tTST3VUd5PuQFfCcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn46voiZBLGvh8HKinaQMpEw72Ef6Z53Pv6UCWR8Mi/UH+9veP
	ptQ/+GmoxQLGd6RFGDqrWT6giEGrneYUmMQeRqL2Z/zCfEjFCovjG80M
X-Gm-Gg: AZFdTZe5eDih2NmBiOlRwxZxvT1Y/eNvzUIh8z3B90bP7sl8PszdYY23W94XlWR5RAt
	XDFIrxpVS8JmcnLucC1nHwEd1zMPZmn1ArP38O3ow9NgenHviDdxUSgUxpaiRUOeIJZgJBW0/Ol
	WE9LMxBbrtjO0HfsB9/jFsfaJWj3V8ee8HAXNQUqbnLj4HM0df4HRDB0KCbiIGO4wHEHaMf8yhq
	JChxHIlZbuiDJMGqsyQrnXqrYh5vuxdUyTKYnEsgYlL2MwOBFVUvh1bdAmUDu9ABxZeqyOZtgZG
	EpCXF7Jvhom+YgxDaFdpteQ0g3FPCyhNZjOx8tFd+cuqtFGIUC+yqpMU0HyHFsLne1oyoQl5Sqi
	+s6x0SQ4Ook268pneUyhSX3ix1czrls56gLrOKueOzkRj/7kpxSqeJ+cCiwxoPwdcVdUEtLABoA
	70OLA2R0J2hNcmhsb2Fj1CF3KfD1p08cQmdCAqblowxup4/mSx5ZMbexGcKbbDkJimBZFa+Q1WA
	mZYy2aigzEKn+fdQ7bzWGABaj9SiuUDFHvs/177RShgWtgI+McXtl1a/wqWf6qr5YrL0l6v4YxK
	unLe69kv8y825fNP6GlUkxFVhh1A5qr87j9cU32CLeUEcdETlIOrX3Q6Sc7jwTABTegyVpBpEfZ
	DApCFMUO+Lv7f/dkGiUvB
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr8095879eec.4.1797781274115;
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:13 -0800 (PST)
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
Subject: [PATCH v5 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Sun, 20 Dec 2026 15:40:51 +0000
Message-ID: <20261220154055.2545623-1-weihong.guan@gmail.com>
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
Luckfox Pico Mini B, a small RV1103 board. It carries on Simon Glass's
series, with his authorship.

Changes in v5, rebased on v7.4-rc7:
- Patch 1: drop Vladislav's Tested-by, which was not given for this
  patch (Krzysztof)
- Patch 2: map 0x200 bytes for the SARADC, as the vendor dtsi does:
  its registers reach 0x127 (Sashiko)
- Patch 4: end the ubi partition at 0x7f00000, 1 MiB before the end
  of the flash. Rockchip's USB loader reaches only the first 261120
  sectors (0x7f80000), so a reflash through it never rewrote the last
  blocks, and UBI refused the stale headers left there (Angelo [2]).
  Through the same loader a Luckfox Pico Plus also reports 261120
  sectors, and reads past them return 0xff (writes not tried)
- Angelo's Tested-by, both given on v4 with v7.4-rc6 and his U-Boot
  RFC: on patch 2 [3] (a Mini B from its SPI NAND with the root on
  UBIFS, and the same board as a Pico Mini A from a microSD card with
  ext4; the Mini B leaves the SARADC disabled), and on patch 4 [2]
  with this partition layout, passed as mtdparts on the kernel
  command line, over several reflashes

Tested here, on v7.4-rc6: patch 2's SARADC node on a Luckfox Pico
Ultra W (RV1106G3; its board dts is not in this series). The driver
probes with the 0x200 mapping, both channels read (channel 0 at 1023
with the board's key released), and adc-keys registers on it. Nothing
else changed in content since v4, whose tests on the Mini B [1] stand.
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are
clean on v7.4-rc7.

I used an AI coding assistant (Claude) for the review follow-up, the
checks and these mails; I reviewed the result. The Ultra W test is
mine, the partition test Angelo's.

Angelo's Pico Mini A binding and dts [4] go on top of this series.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
[2] https://lore.kernel.org/r/20261210130742.2028484-2-angelo.compagnucci@gmail.com
[3] https://lore.kernel.org/r/20261210130742.2028484-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/20261210130821.2029783-1-angelo.compagnucci@gmail.com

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


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

