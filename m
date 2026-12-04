Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381029;
	b=BduSCngtB7XWRh/apvRmce79rF4nYu3IWcVoQyjGcVCCPXOC7TRcNkbavWS20HgLoqu8
	 x16PlQlrIKCL8N1LpTPP7M35h8O4vY6D+v1S9mqP+BdheFIEZYIw1H0JEaMBFiL3fFaui
	 IRsL8UOm9nOFwpM0UmBmyAvRbI8B2+OsWe97s2WvF8OJpcGLa0gfb15f2z1jCddR5bfS2
	 nUZybOy77OajmdUcqytKfkapuPDT3M3B6B1C8vgo02bz+A28xAdOflCwf7P4vxm4wlRxb
	 mDelJL2yzB5N6GVenx3NOyvu1Gwzip+zcI25KcSYBfEWgcXfhqSFdLRaTvBelSMADrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
	b=UDcRx+9irqsZ366v2cH4BUVl9i+oFfTuSgo0fitK9HC3Z9dadH/zwQBM7FFGGAu1ROb0
	 tANcdkcVuQsiRe30Wkkpy3PBvIvg4L5UMWV+2/BzH1GsyHKP152YdodMCZvPsBeANb4qq
	 22JD6axXga2HSvkjKpRpD4uvxTNH6IRZAJrLQoeIWAUgAd+4HHgMpqUunecHpboDNKyMR
	 FKwK3HlVPd2SI2mOJLgq2T/idNExUVHRsiuL18iIrOkIBdA7GzVMA+PI0LmY7Ht2SVxzX
	 2W29wfg3/MJqpK8EZZSYtSoAeh3JSHBcK+Vx1Mw1QwwiD49KGITc7NSOndFKKbOnCeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA4D606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA4D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso557510a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381028; x=1796985828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=hXMWaCj3cFT7Yi/uuWP5ot++mhg32YLEwCgc22TPzriUfDqmz45qtfGHVJBmqefTAs
         lh93YyG/SKFmAlywYy3b5rBW/GsiZbRr+Gv1PMzYtHN+4oO5ijd8t5nknQzUou6nL/Sw
         EzApwyEZ88YbZpwZjmg9hVrIxLEVjlw1xWoL8eat/i6p/6w01FhbVezzg2mqpbLG2zsX
         TElmCyhCiHCVwOnzBY7FpgVGJtS8ToJ7H8liSctAuI1L0S9jJlN1H94GU+l6dhd46+NJ
         ucoOfyvPBw2TXCYuUoON3ZJJaiVliKwnfSC36JxtmHtI3/aRfa7GUMvegDdw+SlP0X8c
         nXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381028; x=1796985828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=1wfUpJ2EYu4bB7sMt40sAd4gn2MAuMhJ5N18tq9/31q0p9HcmEFIEmQ5KayPwm5t3e
         oBDHPY4KRIiRak9DM8M/R1kEoO8m76uWROB0KWwKYdzXGF2TQeaO/UkHq8EPg7oa4LxP
         Bmy9P7gOZofudLluThK2Em6awgVCAe3qx6yKg4RxWbSuziV46JvfCXYBdoK+GFfsjscO
         rzV7xN52nfSRcvs0E2E/gjnAvDPsl9z8VoTpPjUipP/rCRb3Uh1LCP7DN7HEZlzfoR/3
         Ps6C5if+sXG0NS4KGQKIjeNPEj/iQgwLgZa2t2oVKXc350oZZeuGG/TCadJWlzSYNIU6
         y0rQ==
X-Forwarded-Encrypted: i=1; AL+hErGpdbriUw3GkOV4wsjJ7/Igm5mab+K+87BYxylWAC9Hfc4ups12bOvNHKLdIT/olKaK1jM6xYe3Au2fHjM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wjzTuIhy1M3CFbFo0Oete/D8Y3JOZ72fP+PdammPjAfo0ckAE
	RerEUpkQpKyhuJgqloo6rwTs6TTqOYJdud77da6kNgib8LabTWN0bFrH
X-Gm-Gg: AZFdTZdPCNwUAs31Wh2wEUn+MxOwiYINLjREjp42fc855u73G5cpbrfUXj8o6DQgvjD
	csOxTyfIc5BIQ5Eup1244Fhn9GG/hITDeRELt5RzOwi6o95vJzSh28qZzitboO+humwMKOt9z/r
	dO8WJdMaBNmTMSZzhUHjrAwkhFG8QvsV7/CEVfYzd4yiw+ELH8JkLdZfFEiHxD/NxVqhet5uxyk
	PMBQJnpnyiO+aKt4B+I3314KXYmjcgome+iFA4M0JOrqAsNusS5ZKcdHwihNJAz4wP1rC7N1Q/r
	ubsCAqseu7kGYxxjqKnDu/Wu+OffqLZWRi5tjA7SrIN5DFsfDyBsbnw6TWK2NPCqUtdHGqC+lb3
	mX9dB1ow7VRbfCrmYFAzcc+H90NfrmbXdWBk6AHBIQUrr+6kghC6bxLOoPCeT5bgRtptVhryamW
	UCodyTOSjYroG1C1l1TmSjgDD+M95eXnlzyJS5bzFq8FV/HV3vrcKbbQjwNwIRv6IqsI17d1lhd
	0ts+2yDjYgngiiF9iWRurtdyCc2EkLO8t61pEVe7zgzsuzyU6wJATCIpd8kRaE8zS9lTRwd
X-Received: by 2002:a05:6a20:9f47:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-4156124503bmr1702094637.12.1796381028029;
        Fri, 04 Dec 2026 02:43:48 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:47 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 2/5] thermal/drivers/sun8i: replace devm_reset_control_get to devm_reset_control_get_shared_deasserted
Date: Fri,  4 Dec 2026 18:43:03 +0800
Message-ID: <6316a1dcfe32a07fc7e1ef982f65af69d1742dc0.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has two temperature controllers, but they share a
common reset line. Make it shared with the shared variant of
devm_reset_control_get(), and also simplify the driver by switching to
devm_reset_control_get_shared_deasserted().

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
---
 drivers/thermal/sun8i_thermal.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b3f551e02..b11aab0ff 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -341,11 +341,6 @@ static int sun8i_ths_calibrate(struct ths_device *tmdev)
 	return ret;
 }
 
-static void sun8i_ths_reset_control_assert(void *data)
-{
-	reset_control_assert(data);
-}
-
 static struct regmap *sun8i_ths_get_sram_regmap(struct device_node *node)
 {
 	struct platform_device *sram_pdev;
@@ -388,19 +383,10 @@ static int sun8i_ths_resource_init(struct ths_device *tmdev)
 		return PTR_ERR(tmdev->regmap);
 
 	if (tmdev->chip->has_bus_clk_reset) {
-		tmdev->reset = devm_reset_control_get(dev, NULL);
+		tmdev->reset = devm_reset_control_get_shared_deasserted(dev, NULL);
 		if (IS_ERR(tmdev->reset))
 			return PTR_ERR(tmdev->reset);
 
-		ret = reset_control_deassert(tmdev->reset);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(dev, sun8i_ths_reset_control_assert,
-					       tmdev->reset);
-		if (ret)
-			return ret;
-
 		tmdev->bus_clk = devm_clk_get_enabled(&pdev->dev, "bus");
 		if (IS_ERR(tmdev->bus_clk))
 			return PTR_ERR(tmdev->bus_clk);
-- 
2.56.1

