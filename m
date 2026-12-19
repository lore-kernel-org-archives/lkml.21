Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700226;
	b=GwNkOWCtZvkqE0zwBFDnOcF5MSYluIQQIYiHQCs7K5cSWH8utN33abA00p1qKD7TfWpN
	 vu6FLkB+H6A6IS2MKc+QXGrICVckhEC+QPmCgmx6Ynk5AxbFY2Qyd52L9oUmECZWGcEUU
	 D0zdkhhb9hM74g/+FF3t9ln8I+neiPGgyW/pezGiiZiLB55K9ER6Mz8CS9zlevBTFoQdp
	 SgFN6U73Vr+4rVNbT2cJG4NlCrKqEanafTpYptBxN6S082M8ZKiZzIRd9QRiTJOh5gCOE
	 c35ynRqskUrHK8syPRB0FWPR6W8Pbc0U9YQZfdplvXpaMVUoBFQ3OCDfzlserCb7V8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=CpSP1msAxIWoQzYjGQa3pxjt+h4M1Dc1VZzcLKMhYe7w48KZmB0U/Q7tHe9D7nh/b4sB
	 hkKdWjamFk+fcnPWdNrlLZ9W9pFZtP2hnQ177TB5LMs6dCnSYpZEYhNup+JkKSZqdkr0y
	 FrgUkUIeTKEqXlsQ0wd+1XQ0pmuRidNVXa/Mrcd3JBbkR7wzEEhD0m02481IjjqrhpcJn
	 Jw/0SM7XaoA2pW3GXeOf5ZaEQPbzaITnM3kON+6fxS6irv3h8PZBl6QldtVlHZVqAosM6
	 LNcivu3W4k+6Z051fotEOnFFtyZMNFLInO4pGkkGcO3qkXgYmFan1MYC2ScPoIFbEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B4606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488B4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT2jnDur
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so1896365f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700225; x=1798305025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=RT2jnDursPkrsxfBVKOPnr/jMypd4AyeLZTkLInbXpYbLR7NX0lYRxxnUhdEwYuAHe
         GoBvT75cnxO+SLu/cv6Mtpr5+lPrUToykaXBJC6iR9qauejeN6La8Ah6u6X76VCaFB0m
         aibH1dy3lejLSoDH20kHUZMCYHvNLhzIf3whNxQPop0kLhpG7q3gnWrRMbUnjlZpcWHj
         YhlEBmlgtK00y2CKEXIrq+GaYVz5DLnLkeQ9jlLCW/uFPVRPaWL+1dAzqSiWs9d/4zcp
         D4a39GdbDy9Vy4UnWprPbdYSGWrVOkrl+ri4REepA29F/rEE/LvV552HVDJj3ZFm0U0n
         FCKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700225; x=1798305025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=mgpKIo8dQNRp66oGysbmman/3rEKuRV/aTBgr6R8QMeQDGSeXh2YBIBt7uNYh3MjFK
         Tj5lDP8AWDfVZFXUTpmF2FvzFuKuhq6oECk6sfWNledw/RRySOcuivD6qqc68Xzt9/GY
         iZK0SSy/3lrQvTjMJSH50z1yuALJxqtemJ0jtwTC8zkmSotoM3cju6Lp511Co/k2Q9W0
         DePtIHMwtglIlzb1TuFSjjv9fyyEMfMjczuKuakHrfN/OM3L3O0+DIMldg5VJcxNThmI
         loA89fymbYcfezAbLrou0pC0xlDf5MBB4SC+ZkYgkANmlLRN6QkmSBtdPdCcwzT/BS5k
         H6pA==
X-Forwarded-Encrypted: i=1; AL+hErE6Ol5uCfpKKENlPlW1Dn42E67JPVe2fF6KGufMu47Pb//3i/Tri9p1kZ2bBoRkWALUytedcIJ6bLcy2sA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2BnTe2hRcQtj4itinIj9KJ3E/KAGF5wQrd6pcfDvyKl7h47r4
	KW8Cqn8hwWKV5s0C7qaMxRYv1MlsgN8lfJGPXXEe0dIeOI+1rTc3baOo
X-Gm-Gg: AZFdTZdWnXA/4cVvWDUUf6CFTv1d30XgNy3+l8SMY+9BSUOzvnAsf6ScbeDSXXxTmLN
	RDnH5u5h1mzHYIwUCAEpgOp3277u/IZCTnx5qMFPIVs064YhROImix/Ket3tmkFdVGX4Sex16Xp
	d0vXv7+zI/tH1FXtKr4Pnky0SPiOw3FlGzOrm6JA9vORnB9q3iDlXuCNYCGG+iJH5PrsKGl9Mg9
	RYOEbsBaWi+Rx+qjWhKcOozu2xatqYbkVmMsmX8O/R6YXlsUOL8qOXfLREi2XTbhbNJPmuxo7PM
	9d0mNz+CdSidfx7eMx1BLTxMb785fHYh9K6yI2+JXnotHWCDSt/Ik7TN093T2Yxy3LvkQBC6H1R
	LzZB2jjfFB4x43EtlIBpHJvFW9ph7M6txNbjYAxPr3xrVbDqsfJqzHbLKhiNKhjfwDq6/uqQWsm
	qkEpvBMdq2WLzT4ZiPjBwv7pu/oIRQxoe6oDcPPs5SqzmW02XfSZtjvKeikIjXsggpnGSWAwF46
	ZVVe/KwXYE3HLpif0USMLLR1TlQQYkgNtiT+beRuM3CTUiL+xdKmsidmtAHyhuDiy/cA2ekfr6g
	doBBVOq816lGBGz0ErAL3DHoDgq/Vy5WRZzb38i3xwdcuQG21v1Ba3zEEKcgXghbaQX3ZvLk
X-Received: by 2002:a05:6000:25c1:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4eee1ccc6femr3581875f8f.31.1797700224642;
        Sat, 19 Dec 2026 09:10:24 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 19 Dec 2026 18:10:15 +0100
Message-ID: <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

