Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274809;
	b=PWDxW/gziNGhRk+oVu0K1/cvnDvlYRLuNwPXDiY6Ag0Upv6fBl+c+/Ss6mZrGp6AlFxD
	 Ixxg7tnApYl2wEJ4rCvP3HC+cxQZF6okKxZ1pxoshiDM4gEFweLzpOioK68Au/HGq0256
	 7VrLyOFt81WcY15SzXXlmUnp2t+JNabt+AxrM8bkjJOeiVzaqOtlToc4PkXcTyma1Gr2K
	 BfZ7DUrborIyORELwm53OWmUPv0cijglHTc6EeYhBgvHQp5KbjoajY5HM/qnxKP8jZ4TE
	 fbfjqQss6GHI+6KihBFJbJ20DUxTSbCRAz958KY4OuVogFQcoMLegdJD40EwRqOZFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
	b=vgZzUYnrJ/+YTmWdC1kRutxHB8M0foZjjkOSGD8yerma4GweiDfhkgOVBChBw0AFY6/D
	 LaCnRaB9lfGHvLWIHl6FyePYj9JnhlN4pX3SkSmX4Eu58+CtTcM1ENqpWtkmZ1MQWky9j
	 q1h14cOXcoMdRL90QhzTAxe3QXEU0uwxQtz4qIuRg4rRSjLmxrGyUxWppJNFiMq0yge/H
	 Od9THSFqVrl9IMUUPw9vlVL+U8NJBhkkfZu2T/bsXzuYXBYhyvd1N+3G67yA3S6ytwX7N
	 iOucbNIKwz5cNKBqW+mNidQKgqefnccJmpGtSCCKijLu0a0bjAQwydEW2AUdwhdu1tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ogev/C1k";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DAB606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogev/C1k
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3530750f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274807; x=1798879607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=ogev/C1kQMraZCgON7fKg2El8VqYgwnHv6m23167thxMLy9ppJUTZ37QlqmScNOPXZ
         CE134+C0/ve/O+yGSE8SQ86Csc6NxNWQrevHO1OT6jsxC14DJPLLAzoIQWj6PprDg9/P
         kmHYBNWyL2zxLstlUmn78Dgro9w+OB81C6H+fKtsHR8d3EXm3pjJnn6fW/X2t7Fys1vv
         aUsQNnbNZ5QtDvkjz8corGfk33ZfS+8cYSs3cGuaJHBlpfqbFiuRybKcqEKKAFW21P3B
         OuvgSK/HWWZr27bmlMniwgbmsUKSTMlhYdBO82R4D9f5Ngi9Z/frQkxhYzy8ChBIJc8i
         SoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274807; x=1798879607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=qeNsctP6zsO7uppSZq6In7a4nBYqwpoT5ytLQBEG91cmnKhzciPEbA/Hq+GBHA61bB
         nIXY5jPuRjoDxAiYslbplUBAZkSn/EK3S8vXKhj5jSIWVEwGDhO0FkL50fTaS7tm9aSm
         3HRmNVd1qp9RFnENPQwnb/C0tsx/OTRddbF8zG7WiYtGM3fMGQvyoV/XcQivbXq3+eqc
         03JOxDYu3hs6Cs1cja/RWRY/wyLCChtqCgAYcZeQqKCsmdypDC4GYuVXbAoK0Gnx9+pG
         0B58eObmcTaNpqworIJp6IrkrT9cLbiSG+sca7+x72Vkr4cTGW4v4E4te8Mg/ZnNTLZ4
         Wq+w==
X-Forwarded-Encrypted: i=1; AL+hErEoTTXxKLb9573EPmU22811Ycxz5uHaOioJRRrOubm+Glo/qAtFK48V/1cCykuBfF4qDCkK/6DpECHZWwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP50KhLAttkbtqD4FrioHzMp4pJ/k0GTTxRtGMt4MORXAKsK5U
	Gnu0XaY5SUJIJZNTQ28Jcov4YcDOVL6DLRfS8hej13NHnUvCw+axfiD+
X-Gm-Gg: AZFdTZd9nnuwOEiX8lAEPTK+3p7yl1YOej3no0XZrhgm+pQV5SmeqnoNsLMQs9bj9nr
	+jos90n6W+FUyYIym9UlGoPSWR97M8R0uNm4HF1sW/ymcUbcOE1Bsu9aAAOjDIJvIsWsmGMW9ux
	KWVPA8X6Q2Hfwv8qgW7kZBwynQHE6pjS5m39VMl44a0j4dFMeatXiomGWeMdAG8TegV8Ltb/BIm
	4ycPgLpR9U+RssqVpX/TFnqJtRXa9FeZXEZ2Rel0FAcovh/og7f8eDU800zxHmtivSCvN/pyTq0
	tyboc0qEsC1P46wZzcJFaAQKdUiHSW7l+JmQUOiHOWp39vNOFmp9NHV4EtTRgjXcw6y4RzxMFg1
	i31V52y9i0LEBAsOqAlJiCBlf5RxoeFqG5ZE/jDJ91dufNyYdtfrfYbVL5VApcjxlavVYTAvnCE
	2QRXq1A2fYLVouPAvMW8smbUQbKWlStL6jpPQnxNnHj3XwYc/Vop46AUmtKajpknJSJNLuK27Jc
	uKtYGHlh71bFzLnaIjBRnTYj0ZylhEV+9IWHBv2ht/CBjXNXd4XtRL5z543P4aTU8FibASUOVb7
	Zux3RYq0exRMnmBcQSba4AX6u5OqbZAjAg7PRfKZJ0cWE33GUIKo+/SDIWgmSh/4kmACtnMv
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24853879f8f.1.1798274807152;
        Sat, 26 Dec 2026 00:46:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:46 -0800 (PST)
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
Subject: [PATCH v3 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 26 Dec 2026 09:46:39 +0100
Message-ID: <20261226084639.784618-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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
0.85 V to 0.99 V for it, 0.95 V typical. The T113-S3 boards in mainline
use a fixed 0.88 V regulator. So each OPP asks for the typical 0.95 V,
but accepts the whole datasheet range.

Only the 1104 MHz OPP needs at least 0.9 V, the lowest voltage tested
at that frequency. The boards at 0.88 V stop at 1008 MHz.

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

