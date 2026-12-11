Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997539;
	b=WmSOVfy3CdwxcvQKhbiuc7g4DG3J05rX/AH94yD/yZESVkEACCZKo9H/DmKTxbYYPghq
	 Ee++REnnSLLxZJNl6JkTc48rqLF9jlr9eL19SZzv50iC+SgXioQsG3wCSs8GbBv8v0KBG
	 djszYR/3oro2mDktP4FWtI43dk8GqrBalvzUGHp2HiF9GP53z9ZsGyzCp/hWggfvYa6xg
	 3D6tpc7+Ugx8rZoxUN3dg3XYVO+KClpEBVHK4C71sZOqvU/4f0NiLJa5L7516ae0p9dkC
	 z+Scm8QqVik8ijy4rbrQBlO4B7x8u5tSrcXIzFzAts3e1N7Q+PilRN1a8k9gRQxNyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
	b=4y/wUvO5rWLPEX5rhR0EXLVtvEGO12BqgVU6uRUvyuB8EP0A04J8+p/ZJcVdHRY4/HpT
	 AHj0nnz3/6Lh0lSp4xETAyYQcTtbMqr0Ouk+MqMkvRtvC7v0gu0Np/bz50e+na3hdYInz
	 imsSQHxtFzqhZOqEsyMATWXDzvdpEO4wvO7y54KBB5WZHJTzssnEfyyQcE2ODUEmj+u8I
	 aIkT58cX5SsQN97EYb7mKL9bNsMpgW3Fhc0dJKXIB+Y6TbQq0gjZvYwODcv2ZB4KqY9GG
	 4S+2qdlKo5tc4Pq8FVPSjPjyEnq+Rvf9C+CUW9KpFVROIbPSTuMyz4li2aCga49xmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84CE606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84CE606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDxifdrF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so4820205e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997537; x=1797602337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=KDxifdrFD3yyzlG+QeO2voYdmxDpm+h3rQe2AxmhcgT8RU49zro7ztHVbdOJnGXUpA
         QmqnVQyQpLIPjq3fcyyfmLBo1QtW6y97a+8JnZXEOrBkODJgnLQUkuMK8uZ8IaG8FCu4
         iv4ocXaLDO25FeV34BrMvb16Xb6lJ5VfDKN1/hnwrcGHR8DV+eBHK0GKMgVE9MLPtOtN
         ov2x153qFVfXMYapq/iklqHqKsaxtwRT9sjmoff9aH/cZ5dPgtG1e8ZK02f/r+0FGKuM
         e/VTtOnO1lNI45dZJ+pzAA1rzUYHeBboOQV0PI9m3HX9h4m4gQyRSN2WOdgtGT4Ch812
         sj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997537; x=1797602337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tdIINhXcZXJa36dAgejU4+08yXKV0QgtrTjPJUHfuw=;
        b=HAAuVuC/SWTSeEK1YihhnwIiO0mmylJaVRF6GscyCbC+MLcXqH4Jr+tpZEW7VEo5DS
         4salvU2wCuOPJhqSz4IxRQnfgDR0KD9rRsRFAWLh2Bs3XJz4pzCdGJxXgmbzaFq8IhEe
         +VvzV4tbS+KJ2fbYPjv4pR/Bll312tpyMyqZ5nfsqc3N5pkAkKUHB9x4AuZXAN82Qky/
         ENmvpCwqaCuvzF6nFRPBZ8Q5B0cWbwmOO1mZRIQsgCzj2fOziMJnTH+7yTNqe4ppvbEf
         nxREOayrpV0MjboyT87blkuZk7fftlxNedK1p61pVC0uMLYn/9s9K1Y3LJZLQBOVTOht
         /IKA==
X-Forwarded-Encrypted: i=1; AL+hErGWmSmEMbF/gztU9gDHp/Kr3Nob6OXwG7VdWD1nMw9JeXnFygT2IYX6qkawFDS6zYBUTmHTiw67+nRFchE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZtXLuWC88RLO/UePblRMk8WvOWr577hRoZAb8gk1T8I7malch
	4WOL4J4yIUUZHCzG32T+///Q7a/2NPgbp+SjM04lzd33wEHI4xZtbCFZ
X-Gm-Gg: AZFdTZf7fge14p3HUDvVt5N+lb7QzcNeOn8zewrwcag/ghgPZFY86Wl0fPB3GPKVZ82
	BCbYw/jUK/YFJ7JGvV/SoOx8ZOHX+FXvpDED6VYXk6313dHrwmwUtiVi0l+ZriGoLhGGjsaj626
	YRngG+/iPoSP3RGXKRf7h7aHFLdZH8GUj/DoqMr1Ly1m6WL4AwbngN4HUtgTPU8+KWP2GQnWQlc
	74FIGwAK5DnovLbFxCDwOkFPsduYoktcJuLYNjnFarjMOwHtmRv2TnNAJ8Pc4RS0ZhhuNwyDACL
	jyzgY7iSwOKqkXAUJsezS/kzhDPi/k9UyAYZE74N8SVATd5FqWGFbMauXXkMXROGRDHBvep61g4
	aR8hp9vZZ2WU7a3b2tjEidFGoquIyDxiwzeMi30UaE/jkgOwiosUmkgii9U+b52AWeGSHc67VaP
	1dlNCJ8gcXJ+4aJLu+uDrKTNcoG9ismlhcwfQgZKk+oHTfIJRhW4wqQn6Ynr+djLtmMaEkaJzf1
	UFX6uIEi8Ogg1XgY3LVpno+DpFt9u2V6d2KOoW5c+Bm7St1G6Rgout/vJZeVp3zTufSybv4Isna
	n+M88DryzxfC9rrVl4cfpIoUFOsyMlLNJYKHJaZpWBWBbdwWhOs=
X-Received: by 2002:a05:600c:a110:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc27a0df03mr45785315e9.14.1796997537118;
        Fri, 11 Dec 2026 05:58:57 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 9/9] ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs
Date: Fri, 11 Dec 2026 14:58:37 +0100
Message-ID: <20261211135837.1216279-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

Enable the MStar/SigmaStar Armv7 SoCs, like the SSD202D. Mainline
supports several boards with them, like the BreadBee, the M5Stack
UnitV2, the Miyoo Mini and the Wireless Tag IDO-SBC2D06-V1B.

ARCH_MSTARV7 selects the interrupt controller and the MPLL clock
drivers, and the CPU PLL, GPIO and RTC drivers default to it. Also
enable the watchdog driver, which has no default.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01cb..9f7c442a082d9 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -72,6 +72,7 @@ CONFIG_ARCH_MILBEAUT_M10V=y
 CONFIG_ARCH_MMP=y
 CONFIG_MACH_MMP2_DT=y
 CONFIG_MACH_MMP3_DT=y
+CONFIG_ARCH_MSTARV7=y
 CONFIG_ARCH_MVEBU=y
 CONFIG_MACH_ARMADA_370=y
 CONFIG_MACH_ARMADA_375=y
@@ -586,6 +587,7 @@ CONFIG_RENESAS_RZAWDT=m
 CONFIG_RENESAS_RZN1WDT=m
 CONFIG_STPMIC1_WATCHDOG=y
 CONFIG_PM8916_WATCHDOG=m
+CONFIG_MSC313E_WATCHDOG=y
 CONFIG_BCM47XX_WDT=y
 CONFIG_BCM2835_WDT=y
 CONFIG_BCM_KONA_WDT=y
-- 
2.53.0

