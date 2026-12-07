Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642410;
	b=btF1folEvnIjJpTLxKmSdJ9qRkhMrtJ5tMi7LhgNojow5jF3f3VrqhlKdTr0Ux0Frzh1
	 318ULB4xdAROSX3+KvVlISuaSx9RxHnUjtQ/v/k08aY/5QoaXD30s+m3zFzlBBEjlsUtd
	 lImDAT7Cy5W7ZWnEa51OabVov32f92uWUlv5OnhEbUgfmA+I4qVAvjd1TCiqZNWDbcEmv
	 aYa6pUeiiRRVaLm8+yuU7CM3oflZjjImLYKWsFipshOR1sNewzjxOke1T6LQTsUnHWJtb
	 5K73kJxwOZ7K+1TVrFbtx+SghfL18Bqk7O5x8m+blCLx+8BKqhPgb8DcNsSrofqbo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642410;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=whvXAvnvPk/2bSCW98qDIL5OEE1hQ2k90VrA8fn4W9U=;
	b=AxDDzF0pWplp/sZVl6c2lM2IRA+xz18Tt+GApVrraFT3xGeSPaa4rdfrCYe4bYzLXgCU
	 ZNdvPgkpYM9YCT3vnFlgRE12sEL3kkCpFoQ6rXF+5NV01XQQ7EbDRzIm4ECbsrWUyex6j
	 leaCS8lCZq4dQc31VfKQdRw3CMRzvIr46Pe+6rKdiKF/XyrCzKpcbcrEyO55BdCAq0fI3
	 TKn/JKYmqhjBmxpxXl1xPtrORZ4FFBCa4mJ/+gH5ja4oOJn35eeZZb/qOj/V+hLUCmqjq
	 /1VcvZdI18mA3D9gYTrT+DhT0J2bmmX+T0VpZgQBBxPdVoVeYTCTkL7H1+2RIqGFz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=dqIGLfbj;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB8B606A330;
	Mon,  7 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB8B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=dqIGLfbj
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B79251497BB9;
	Mon, 07 Dec 2026 12:20:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796642415; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=whvXAvnvPk/2bSCW98qDIL5OEE1hQ2k90VrA8fn4W9U=;
	b=dqIGLfbjAlPUP7sTnXBKk3dv8uPZO7xoz+vOi3gR3N3UHhlfR6ybIbhRvKyEOGu4ikCWj+
	5hE0Ikcjeyf6OiaacUp0KjWNJ8l2JjHqfd/V16xbiTxTE+iP7AD11QE9KMsBrH+1/Zpz1g
	DBf88HshK9YxrlSO/5o4R3UjYLi5aSAM9/aPo2r4qaKSceNUp5wt3BRytDKHj/qTWijk9S
	qBNtVqYGSluXj9X+hfIxj+yqTOfmHVacU1i/b72YFMCxy5W/y7pF4R3ArI7ufAHefks1D0
	fRR/bHk2LhqK+LVujzw2h32IMnJ0Fah567XmDiw2bK6YdPXmT8hcV8RFxylV4A==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Claudiu Beznea <claudiu.beznea@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Microchip (AT91) SoC support),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 13/16] ARM: dts: microchip: sama7g5: Add OTPC clocks
Date: Mon,  7 Dec 2026 10:15:39 +0100
Message-ID: <20261207091603.37152-14-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

These clocks should be enabled, datasheet says:

> The OTPC is clocked through the Power Management Controller (PMC).
> The user must power on the main RC oscillator and enable the
> peripheral clock of the OTPC prior to reading or writing the OTP
> memory.

Earlier discussions suggest, MCK0 must be enabled, too.  MCK0 is parent
of peripheral otpc_clk, so this is done implicitly.

Required by new binding.

Link: https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a-b5d8-6e2fd5e08c28@microchip.com/T/#u
Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - Add Reviewed-by (thanks Claudiu)
    - Amend commit message with binding requirement
    
    v4:
    - no changes
    
    v3:
    - Removed clock-names, not part of bindings anymore, and not used by driver
    
    v2:
    - new patch, not present in v1

 arch/arm/boot/dts/microchip/sama7g5.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/microchip/sama7g5.dtsi b/arch/arm/boot/dts/microchip/sama7g5.dtsi
index b8296391fc696..30193f3bf9775 100644
--- a/arch/arm/boot/dts/microchip/sama7g5.dtsi
+++ b/arch/arm/boot/dts/microchip/sama7g5.dtsi
@@ -1036,6 +1036,7 @@ otpc: efuse@e8c00000 {
 			reg = <0xe8c00000 0x100>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+			clocks = <&pmc PMC_TYPE_CORE SAMA7G5_PMC_MAIN_RC>, <&pmc PMC_TYPE_PERIPHERAL 67>;
 
 			temperature_calib: calib@1 {
 				reg = <OTP_PKT(1) 76>;
-- 
2.47.3

