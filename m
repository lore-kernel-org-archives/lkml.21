Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079998;
	b=WCvud7jeg1pJF/iBJBw05KUBLbmSBno37N54ddvMql1twi1em0mIKaorCujmS6PzlHBu
	 5UaytIpCRb6BcpjRt1zwzP+YFGlod4zTSE/GY61/9y6OiKsUkTY+yY3AsLhjYdC7/1E16
	 qWQ55ORYc4RFntjDMSQq0jeVVOp7O/Fkkp9ndJfDUUnVkXa9EL3YmLmKY+Ir0+SBaukNK
	 BJhZA7gJzHkk2negmdlaDecNvHrkR3YAflAaOr0JWSaechgMmGD2m6zwFVDeABzCLCyKH
	 psPJF1Q50sKWAzqYSWo/GmIpwcHfEJ7o7qKelHBdAgoMEIHw9AnMLb8i2sgOBedDY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
	b=l/mu0gPIjUddlUeAz9+geDTBiJnzk1fA9IZXtTVabMoXnN2hFvyt1GQcg8SCf3lwRGgW
	 Hs7ymkjYGhUe1MsztExuB9PAmeyeqB0QhoAdI1fnJqLuinv+lYTamj2FAE25FAsGpvoF3
	 TYkpXhcpUAkWBdrx8TC84V/O7oBYJcSPbgZnvTFYIUyFDYgnMHEF3SUIoC/1rD1YZTt0S
	 1ReSzctDr9WOGjtjKG87O8lMS/xr683IqBqfcCLgzrbbIJw39rW91Moy9WtV/LLjChVvf
	 WQO0c/PaCFCGaLaGi2OIg1vzGYEx+/Xv0wypAFVUPtIzX/ydtwAqyLBGKpiQWcaJ8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aalXMe4X;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A5E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aalXMe4X
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1742257a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079997; x=1797684797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=aalXMe4Xi6WbumyVhPOM6UFeKOy1pgd3AIGizsuNDNbpsyPC79elGzNYOymKmyQdOv
         gFCyiVvadHYNzfd21UzF8vRRTnz3kwHUgMaDl4KjJVas+BycavVrpZHpS/mtzYv74izY
         QyVEw4FSDaRWLgQbYe6sBtMumzn3hryyHN+hSCN4KzB0s88D2jnliELqNjrxZXddSTDz
         Uwia9OhCjN72IJyZBR9dt0KJLBdDxqd6VuWznrcsWYGQ+OyPu+eHDF0GMErY4bPzTw17
         ErqitFiWYoSTTPCUW+72Rmi9ScOQuf4IRKModrJqXRbVSgMzUU9cjGmnkUh1/DbcdsEE
         dJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079997; x=1797684797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=Pi2RPkNy2frLpcDhIzgqlfcLm8BtBnNlb8fXQy/Gv0Ov5/mNIDOGB7cmF1Pf3fz6U8
         JQXz4L7341zdX8PXXhoi3ErqADvaeXXj9xe9dDomiF06H6K2lPi4O9XNn3f9O1v2FH6/
         Yl0xMqkbV4/98UCBRUU1+AYMttFGl2ceaeDGBuaZ4c6XFLkuerkJ6G6wXUA7sm+z9se6
         PlhM/kpvLZc9MjvZ7M8ZgWc/aOsGji6ZSZujKxY9AApAP1d294iMVwYGUiBwSmWp6P70
         WNV81M1MD0c/6c31VgWvhKSCeW5H9uADg4ea8UjMoVIXNTs3SJWfnpOfIJPFqGgbh7L+
         lkKw==
X-Forwarded-Encrypted: i=1; AL+hErHHFnxxs4p5MgESp043EdT02f8xGqxF1XM+FS9Dru/mbMXEYiOskU2nZ/BckPUUQfxvmL3PNVAmjahQQwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFnAYB7QBr8AIe3sHgy8IENuO8KRMzXrXQEe560VAVXFcRYrdt
	umo79zSHGp40xydkd6u9zB27bf2IX//t1Z3Nz3Jjph991jFqm+RD6+12
X-Gm-Gg: AZFdTZfREE9/s7ZNjGkeo4oLIJ0B4XWT5t66Xe8CYA1Zc//E52HhdvWESSIGL1qu51q
	KGiqZazOgmInPFFU7Mze1Gxrc92chVMMyWQR/7PuHVBrPEg07Mq1nVLCM6EPqKEZmW1C3n/PfdY
	B80VBgIhCegrPW805YNkTt6BU2sfxG29uHsH7cVGHaJAzSLJl/vzpOXG9FARPk8KtrYL2vcUfDf
	y4vgMgBstsmDXwQin3+PD1AyoPK9DHKmJwxMhMjC7Fg6az4mm8Rr4TmGfnI5WwOc9vzySHS5q7b
	CH1xd7aPbWb6royMf3NNaWcC994Vx4rPbVou2elIdUksZ/usP00KGeVgKsYX4gAR65pFPTUi3PF
	wa2yMSjb4kSys2U0wBQjUPM+WiANiJS3ND+9cVtkGj4x6yQY/CgW0oppmGsnMYbHbpDOMRtHxpy
	/8oDZ/CaIL4eOwYutLVPZpFW1jQo2Qj1Kpx1VODJm5+9zV/HlVj5BzOSPq3wTN2+/XQCPuywd30
	JmnNmi9RqmDSoyI4Pc+/ckn0ebK+W9z8cnaLN9PR1/M3uqKn/Cug33L7OwLSf/2EJwFj/hW6es1
	GHlf68AdhCpnS7FM3FXq1dEsRJVBSjNuvbn3+mDFBUoZnBM=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr704396a12.2.1797079996825;
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffd12csm91793a12.27.2026.12.12.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:08 +0100
Message-ID: <20261212125311.1494299-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family), based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], it is applied in the watchdog tree.
I tested with it. The WAN port works with my netdev series, its node
comes later.

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Board compatible is now "asus,rt-ax56u", "brcm,bcm6755",
  "brcm,bcmbca". Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   5 +-
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

