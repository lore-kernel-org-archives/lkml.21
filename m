Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397061;
	b=x7KTnF8xJVPf0xgOGEzwx10Jl2fE43cHcEpyMWZSn1JWBX152S4+2qqZcavUIDCDdWon
	 1b5OfdTb7xseh86BFHBorwNihG5ha7i7bIjh/79tzPy3fIBMQI5tow+1C1EHu9MJNHQca
	 7YedXZ/BvlFOYRfkko60+ypdGjVZxquwkwctEcVTMefEWF3fV9VpbpdPSa4aJFO0U55ut
	 eSeljoXNbvb4RPf2G5GWIQpi2DlrI6MrvaFkktEvUwMjgzMwvQNivf3KZEeJLdmjvbMe2
	 1t5FbePy+lv4GFAiKvKSTb8E86rOCAIX+HWBeihos/oCAO2X4KUZYweIR1IL6HPMV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
	b=kA+PAiJomm1sF76vZyqXB+Iy6lOeHhRVmrRnAoUzV81EFc1Q74e8cYOR6MLbTI4unJaI
	 hCb05lq1r+kXI00iGz6Gtxvj5DvSkXYMMKGwVLWuMAyW02vpVjXV/NzOsTufDoso280oO
	 LEh5vazgAPSTyo85JWB3ezCT4nWWhl2l4yn4l7niPTAT/cnQIrgyjYmBWCTQ73sEXk0yO
	 CYAljp2M7VFO8tttRIyTCY9XmMrcrHlWVUMx/lu9BysDllf8bWY4lo4QdsnqDSxuhTCtz
	 hZk6k+AiDrNcfa+q43YIUM9IftHIpozZLyD/LpDPFhjkk8mLNLTxxQ+I5VG46iQOGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkkMr2W6;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6599606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6599606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkkMr2W6
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso181531766b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397059; x=1797001859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=DkkMr2W6uXRQ4exzYIkFCvRIeXfo+ikoY3/WFZC7tJOCbcLRSIfeYa3Qx3jAYmwuEq
         DKyfdDtdkfZsqzbACBSYeOO/ZfafWhSmW8t1maCv87EOniBq5/K9JoxI7bZthYUMk1qc
         Zwg3GDQB5q2+Yk2doh15np/ECifElzuZdIqvESGfFOMUDLNjyiiFWDtUussBhcJED2Rk
         lYYHMgYG4pO92ppW7hNVLY1asc8cTI0QVnpOdKylOoKpQBsempJSMRBZU0JtQkb0jDBm
         7nApwdMIp36732qW8BnKIqsAJKkC4zJQt+fQ5Gl3NHZ18BBVAi4HKFVphl5UanmHq05C
         2cWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397059; x=1797001859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=B8ydLlVfpSZNjycLvCvo54nN5fnFNXTGZ01d29Ujnwfx7/BcvMOSawA0q1KbxZrGdh
         2yugJjNNX/h8TkZA8ft9EgJE+r3WkADLatRmGcaASj53kEyt+Uriz27YBh1yMUSuoo7F
         SDEM1etGnD+0q9dPETtufdhRHFsBIGUDKKy9F4tTtQsTJ85dJzT83pwU7FBHmGYSgB2p
         sNG1blR2JGTvTuq63jfv2Lj5484cjkmbk1yGMH6r4T/w7p32hW+wrH6oSB9z9m3yfsNZ
         LW450YNIyiq8ic/OrwfzEJPahNF7Cns8oRlMsNuJRCGSYx5y6F9ZlDfssDGGJ8JRiRDm
         DxYQ==
X-Forwarded-Encrypted: i=1; AL+hErHOby70hmpUIWEaDdsu6HC1kX2UeIPSI+x7ldvTFpM7RViZyEPr0Ehd0RNqsaO1Znd/+4gUgZvjaaVMNhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UPL7cLOv695aFikuomejJ+ztitpfFWf3SYlKA7GEv2I9GMWfq
	bwU0SSfcWol7GkYVXE/VZ9pnV9/QFH9Dw1qqSe5ZaaSEnkGPN6vMBMfY
X-Gm-Gg: AZFdTZeaYIqphUHllLjd2dYxYAZ3T1Y60gbO2LzHSp1yGkWb9T2WYfIJ8ZmQNTqjniC
	5musQdbpRVCNHWvytY1v9STUMhl8ql6lH/dscWvq2KeMTIcEPHX/bs2SZKxAHg2EBK49LUYWNA3
	w4SoSRNxzlIhzHW3NNgbeMgpmOuY/gTHtm2hK+tqByRdYvF79eOV/4GABBrA/FmC0IbnPGhEPPH
	E+0NsIAU8PR5pP5p6oKOeIQa2KC6Oun5RsHBB/CkJFGsECShxwxdGnUYqf2t6VUbsaV6FjkmpCq
	w4PZfaLOxzPvUI9kA/bFGYGAYsqf54AmNL5UEFCxZuswXIGWaT+Ve3FXgZmQKlzUTjYWS7FvHUt
	hkmqSV4s9u0jkTxn8BCGbPIH5JilmgtdHUrVWnBFl9kqoQaFmVoCXNl3xlQ3jj8icJ4uxpZChwf
	VBmle4fU3vLaNmmkOzQvqgMraFzG8xgdQKK5Gi34DmtCMB54kqoa6R/qO3b5syhwNc8Um5aIzlW
	lpQcibg2kP7cRYeol51mq0R09h3qYRIUmzb7ZwDzHa5GnjE9yVL/qlCPUiXSQNmrJYHYwzvfaxu
	BpsT1xBaw1EMB9MjSyD/sS2yxac=
X-Received: by 2002:a17:906:ecad:b0:c52:76ab:1f26 with SMTP id a640c23a62f3a-c5276ab35a1mr20686266b.21.1796397058895;
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7050sm130371366b.38.2026.12.04.07.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 0/6] ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:46 +0100
Message-ID: <20261204151052.393800-1-wafgo01@gmail.com>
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
family).

The stock CFE has no PSCI. It parks the secondary cores and releases
them through the GPIO GeneralPurpose register, so there is a new
enable-method "brcm,bca-smp" (same name as in the Broadcom DTS).

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only) and the WAN
port. LAN (BCM53134 switch) and WiFi are not done yet.

Patch 4 uses brcm,bcm47622-systemport from the series
"Add Broadcom BCMBCA SYSTEMPORT driver" sent to netdev.
20261204143652.386911-1-wafgo01@gmail.com

Questions:
- Is "brcm,bca-smp" fine, or should it be SoC specific?

Wadim Mueller (6):
  dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
  ARM: bcm: Add brcm,bca-smp enable-method
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 .../devicetree/bindings/arm/cpus.yaml         |   1 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  37 ++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 arch/arm/mach-bcm/Makefile                    |   1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S            |  36 +++++
 arch/arm/mach-bcm/platsmp-bcmbca.c            |  79 +++++++++++
 9 files changed, 281 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 515c03e1389da18d7b6c7fd771358b06c88f58af
prerequisite-patch-id: eda30458b90e0f926a5e6b535feffd678d7136e0
-- 
2.56.1

