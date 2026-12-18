Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606255;
	b=qRwPNcxcYQQSoY+L74yZ6ii+M+jPDEQ8SQrT/IbmSh2uG6mktowSCghE1Rg/jus75BUo
	 EdNXrG2YP+jndyhf8F4WClK99vY7PxLIe1XdFp19Z5K4+NYfMUhr95L3CjipFbq560erv
	 UAemUZmn1rDgi3w/A8YQLjgO4LVl0dr8h2LduFvyyUsB4+ORMVx9k69k6gBJ3Q0wMQZ8W
	 Sx7CEjR0kqgFFkD7M9e5F3B+5pBfvoR/FFORGsimNPQmJKa4R6hROZCTkpy3Qjtuqkl7E
	 sndO7HNVO1LjAsFGSKnTNUlRoazPwslQEDy4jdNSGa4f/Mgn83rSE8ghl/zigyGmFwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
	b=vDRIiVukJ868cAB2x+Wq71yFXSWQbIa00Rdk5vfmbQxEBOx9YAQ3IYeCjwDo9eN5E/+f
	 WbFz/h+DuNW298dBRoTv05AyQdQ2oFZjwPoKXtf9pcS3KwQ9X3qhbAL2mpZAkEsl5hqX2
	 4VYpZpuaI9f/yuCFpDAmhQZu9D/6WikX2RyVp9eA0f0z3LZ4FHKBaV/hBq5b7Pd/2eS2H
	 SF8Ji8i5B6QQmI/DsVxjLGhFlQzF16J/PGK2Us96lKJ/RXj70nmvP1Bo8cI88dXeS7R8L
	 MxIguv2uLJ99AclEEIjovWZB9fj3JLBDcRTclOVfas23cBfHqhE+8lUWcQpHM+p24Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3JuAggo;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E94606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3JuAggo
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so556834f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606253; x=1798211053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=W3JuAggoQ7ig7vHrIQKwDcCGePN2s05JmM2p4W3bxDXYZRmGtpLFVOJfeshl9NrqJS
         9BBtzLy6yF8S6IUBK+1rPVByGpuABWqF3I+b/ac4ZmwJIzB3JgPtoOJ9a3B7K5J+snV+
         bGAEmM7xx3Ki+pTI/WCUQea01XIsJ+PM+lDHqMlFgcoaOA7TgTQq5kRbPuSy/KYj7zpC
         dXTKL7CQJqqn2lsRHfsrOp9GTjrTTTl/z8l4ld2aLpqMDIdyAYOPqFYeUPrjyX+mZ3up
         MESXqCfhQ8lnzOrjdUaS4Ys+J31SyHEkNgQHhlTfeThIgxwP+u0fXEbMT8LFpA27I9wg
         oWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606253; x=1798211053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=eUaKIkV4qU3wT3aLilp8B/XZ6zS7HCvBrtNBTyMT7zVZQM7aC7dZ/UMBG4zLGnFqKn
         5t6l6NXBE7eUIA9zimx20XlDWi/sYDA+fphfnH/MANZLIAPHmz2DT5Y7G92r5eGYRban
         cO8lD9qOhy1JJ/erMDyxuas6o8pvfSsbsfmCBqfOcPiyp3em1S/A5bEGJW/RetcSoR+s
         AdHf1yQgvJXvUwbJREW5qArBPJrgvsoOK7CUEaVb6dEJbXTX9NUb35O48cq5LL//FP1P
         u6THdqhCL9SYVRbdO307wHtuoeBCQhTMVJiVib7qVGJns5ZUJPlC+7QUiiSBMLkw4vWc
         5BTw==
X-Forwarded-Encrypted: i=1; AL+hErEnTNKRi+d2GbKkEwqgU0vkPs9xah2HrALJyGA9LhHue+rKqHhNS0Gq4LJT4JxPlnhZOmCWgd0grqmDm/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+M7pAyzwI5yJSSPKHjCv6vTV7lVZ2C1Xf2u4EOM+WSAkdnpFm
	9Ye1jZtYQ3q1qCNVBYCk8JhstQZkXOeLXUZrXXcleLJ7haQLZKOOT7E2
X-Gm-Gg: AZFdTZdETUzwiLT/adznyK4HM2wyKaKZcb1ls6WsnJpzRkorDTelFDOzk0uDUBjL4c8
	Anl4rtUGENYOHPTT/ZRMjbwQtYbk71X742TwgyYQ50IsvHiNE94da4ksU1Q4xRZHw+dvRUzp5pv
	72gSkSrUrxZRLHsAZAVWfeAFEl5o+9UL5fZM/7LLcsDDFsOzqNpM+ZHxyukrmAXSkbndhrwSv2a
	zV/fZ1aWVQ2D5+pIyGMktYFbfGWNzzFPcUm5HubG3mcIIBJbDUjr5wOYf5+kwTGOnTxagr4YCCS
	Nts0pHybP1XJXhM0AojAjEPsBl+1+j2mk3ObVFDZ3JrTISAQ5V9cY2vTJg567Z87JHBLcHcl27A
	5ZOGvgdp8UvtQGCMaMy8JOsChVB58c97E7nvGjoDUvcJlpnEDj25+2Zyhb0cfzWBNIGfGU1IPuF
	sXBzjklE5VYRx0otiGNj7xOwnW14dvY/TexnVumeH6wMgs9L/pmioT866+NXYBssTARb3BAcfXe
	J1xLooGvs3EW27uAELt9EdTdA0ZFvh+jL7ukYzzL+uI20B4rdP6poc1XxrFbHUF4nZlE6D7DT08
	qPwxYmXNOoe8yraOGat4komj9C01BVJFOWxXITVaPEFQPLKOiCD33n7rfmq5Q4oDO63YTPscMhe
	+yIkgFDczQG8PK7PJ5Iv+
X-Received: by 2002:a05:6000:18a6:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ee5041daeemr379477f8f.2.1797606252805;
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm18806074f8f.42.2026.12.18.07.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>,
	Jimmy Hon <honyuenkwun@gmail.com>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix hym8563 interrupt pin on Orange Pi 5 Plus
Date: Fri, 18 Dec 2026 18:04:10 +0300
Message-ID: <20261218150410.104673-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On the Orange Pi 5 Plus (verified against official Xunlong schematics
V1.1 and V1.3.1, sheets 08.RTC/FAN and 11.RK3588_OSC/PLL/PMUIO), the
HYM8563 RTC interrupt signal RTC_INT_L is routed to GPIO0_C6_u (RK_PC6,
ball T29, 3.3V PMUIO2 domain) with an external 10K pull-up (R229) to
VCC_3V3_S3.

GPIO0_B0_z (RK_PB0, ball L30, 1.8V PMUIO1 domain) is actually connected
to WIFI_WAKE_HOST_H_1.8V on the M.2 E-Key slot, not to the RTC.  Using
RK_PB0 with &pcfg_pull_none was copied from the Orange Pi 5
(rk3588s-orangepi-5.dtsi).

When GPIO0_B0 rests low, binding the level-low HYM8563 interrupt to it
causes a continuous interrupt storm (~4,700 RTC IRQ/s and ~28,500 I2C
IRQ/s on fec80000.i2c), keeping the threaded IRQ handler in D state and
raising the idle load average by ~1.0.

Fix the hym8563 interrupt and pinctrl nodes to use RK_PC6 with
&pcfg_pull_up (matching usbc0_int on the same PMUIO2 domain and the
hardware schematic), which also frees GPIO0_B0 for Wi-Fi wake.

Tested on an Orange Pi 5 Plus running Linux 6.18.67: idle HYM8563
interrupts drop from ~4,700/s to 0, GPIO0_B0 becomes unclaimed, and
scheduling an RTC wakealarm fires exactly 1 interrupt on GPIO0_C6
before returning to idle.

Fixes: 236d225e1ee7 ("arm64: dts: rockchip: Add board device tree for rk3588-orangepi-5-plus")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
index 1459866..572b892 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
@@ -189,7 +189,7 @@
 
 &hym8563 {
 	interrupt-parent = <&gpio0>;
-	interrupts = <RK_PB0 IRQ_TYPE_LEVEL_LOW>;
+	interrupts = <RK_PC6 IRQ_TYPE_LEVEL_LOW>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&hym8563_int>;
 };
@@ -298,7 +298,7 @@
 
 	hym8563 {
 		hym8563_int: hym8563-int {
-			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;
+			rockchip,pins = <0 RK_PC6 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
 	};
 
