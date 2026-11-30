Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008751;
	b=eib4613ncl81ZqwiaZrrVcNc9Bbt+c0IVNlagFAcj5bEX3nVe6W811u0tnVGytjOx13M
	 ZSqYRU6UVNpEZpx5PObR1t2oKfj5184IoaXiIbyuHwIEYe5lO7zKT9qrwoXtcb9fWXiqw
	 UILKr0DaCgp5TBH2hbNxvdneKpabWQ2ko4qRzOY6ATVhj/c+FFKJXitYY2JY95898pd8G
	 LWXKV/alvTQUdE7j7gtZra3wY0aan2+uiREUEn3W32JGnrTL6nB+uEArwXLtDPCdUa5Vs
	 rq+x7O4rLSLeAHsTIdaC997GCgkP+ujCZXzOTia83yNUfRDRUzGvRfpdkXoTd/0l8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008751;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7L1B0IT7NP0vKOxgV0S0yEmWQsBTCsWlO1dTa/kmrU=;
	b=0Va03Izqc6Q87fUEZcZrw4LA/GyNsZMbc7vj/jmF46UOB6g9e9WFq4jY3U7RwplDmJF/
	 /pGk5b8XTayCKPoCFATsop6E0aPREObPNuQ/2tWTc9/yI/yXQCkHgoBoruEuOkfWWCgjO
	 mDrpaP2kwi8NldIOzs+2YUjw0tYEparWMCqje8HGd0mQ744wWfalbnE5ICQYt8wMRI9R0
	 KBYXl/oreyTQHRFZ0HGrb8O9BdwnW5JGHz5XNvviE4kJnHxjRWVqVshjKqmoTOJZiRpE7
	 lbVKTg+ABY+VSogMJxehV3uBv/hVMNlcszl6OQ0gYi6kvDF5UncGn5wQb++g3S/h0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="oZZ/MWzl";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F2A606A331;
	Mon, 30 Nov 2026 03:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F2A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=oZZ/MWzl
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 0199345857;
	Mon, 30 Nov 2026 14:19:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796008744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n7L1B0IT7NP0vKOxgV0S0yEmWQsBTCsWlO1dTa/kmrU=;
	b=oZZ/MWzlh8y4BLHSbi25GEVhGpge8upVzRawOQpctwaRgEEKZ+IzPne6JJ8tfHECT2D6VH
	jjSbIPAUDWGIvbj3fz+DcmXA1lJ0uaf/C+i+YQx+7IWFbSuOpjxLYqYf/76Vftw3m5KaSB
	HI1VKJwMx+kuiiyFoW0v8QwugMTrCUo/vCEgs/QUWKpSxehg5vySdcY33vUV3bu0SzsoKM
	i7YLI33uWe43tEoi0Cl/KiEn38kNHA6nNJyLq6Atv2BwYr4+4CjlOD5BWg5b5+Kp226NIw
	s9jeg5Ex5ZXVNJOkvh3u5YhTfk5FrGD/HGxU/DCaHCelJdAc4JZyrqXzxcw6mw==
X-GPT-Reason: The classification is legitimate. The content is
	a technical software patch (Linux kernel/device tree) which perfectly
	aligns with the personal mailbox "alastair@d-silva.org" and the
	sender's identity "alastair@d-silva.org". There are no phishing
	indicators, no links, no urgency, and the From/Return-Path domains
	are consistent with the recipient's own domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 3/3] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable SPI0 NOR flash
Date: Mon, 30 Nov 2026 14:18:40 +1100
Message-ID: <20261130031840.3709230-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130031840.3709230-1-alastair@d-silva.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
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

Enable the SPI0 controller and onboard JEDEC SPI NOR flash (Winbond
W25Q64FWZPIG, 8 MiB) on Radxa Cubie A7A, supplied by AXP318W CLDO5
(1.8 V, vcc-pc-combo).

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts    | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..d50d3f99d5e6 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -378,6 +378,19 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pc_pins>, <&spi0_cs0_pc_pin>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <50000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0

