Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156289;
	b=ccAjmVdWYswYoGhGtxCo4Q2ZDWUab/9C5tE1V0lVfbVg6PAnCpVeiQin7x+ian7sTqpT
	 ZDiF8YOBm8CSIdWyQIrfPFojGnuB3D8UmRBRnhpvlXBr+KLAMCl02B0L9iojaebln1uIu
	 U9Z1vOslRHFAhqXJKnDuONwi0OLwPWB6QP08krz8CbyodTzH3t7qRjM2U5W4dmpXBM+ll
	 upPSmpXLNlVrFzoxAVTCjjXyML5k+BCq0t2pn4AZWjmL9M7CZ1rPcILAJktTdhNvzBPG1
	 nbvOqDnz6EzfiljM0GRuvWd/mInysH11r0KJN23Ed0e38RSUyhK6idcCy3umaGNpoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156289;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
	b=xX2tMoN9JvT7gkCNHZCpQygApE9s6pCezVNuSl6WiReA5W9OZv0g3OziXtQKKKZb/k3W
	 um5NBN94rI/PvItdSi21QgSYL5taabHcLrDlR00V7A7g+kZWgspjsrEmlvpZM/tUQwdPH
	 y5YZVcn/YC4Vh/L+Sgk/EmInZcNhOtPW+yiM807GMs50t8TVhp9/JsXiACpmpSEy9+Ko0
	 iUHSkxTHyU9El4qnTRBL0U3jHOVGcBER7swk93Nkp2XnJo3tJdrneMkKrz/rPzDCN1h/n
	 Lrw6H3svPGwhf6XvtrbE0sAlX1K0xsm0YCDGvCThwIKIZOkChCF0QpSLioy0MFwW7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B194606AD3B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B194606AD3B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23298715e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=EgL4AkfPFblWhb7ZsWgdqXY9RoSlLa+K+bAUA7oaQVgENm75MEU/+YTBXKQzEt7Em1
         Y8KxETTPErASovucNfDhlbQdIRZe+bqGXKZYIM7mi+ERzegQtIOvd9HkLOdPes6fzwRW
         LDX1oHdqkJEfZ5D3/uiahWFLvmIntastkogJBEmkNKXcXAhKQM4mIybLSSe1dcyqQAZ8
         RYvnwNfvNbWSlfzQhhKLPJ+LIKptKR5vrpjdyvHmbtXi6KiSLtti7VDgnCnXwyRjcTOO
         TmbngF+KgBl1Qt5txQ4xLdTBvRuddIdvXgpHQAbpC1FF9o8A8nCIV7CTN4oq9ZGriyok
         KVTQ==
X-Forwarded-Encrypted: i=1; AL+hErElryLVvTYzGP5mn0hf9pWF852apRowzeqp0MqoLX65hkBHolelkpxv+E6kafHG5Fu1xrSsIZovwEq47X4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F1C6v/EfSQnTppC5YYfz48SCK8JsJzLRG9ra5YlDxGu5n7uB3
	UHHU6WaV/5lWbWszUC6G9Lv49NB3mTUEEaQ6/fWRtqewrZ2jwz8G+FyK
X-Gm-Gg: AZFdTZdIojpmtBad81NHIT1VjMRgwa6bfGu7cfK8vtr2KcEfDEZtt8rWRIW/Y6O7iN4
	asUzLGfM00TIE7X19Xj4qNpnjbxyZ+iBGvuRuAsMXceD0q+lFfogOpwyCUlSgDVGMCKyQ7qBpKd
	Ue3yznYmV8tJBtLw4DSXnj4SaRDrXsmbQhmS1rJJ/EXCYxPrfTf+h3QjKTmhRfiwU+2vO1ZW4lh
	oh2+9LRB/OoINuu5MeAz5k2P5jOWYemddl9+455ae85d+7oy43MsqVNCV3aXchH38wsWzf3bBGi
	XzisIWA5gympl4cE5Pwb1KUFFBPLTxZAutA7CFTPkuV1mrpMphPpFX9aDQtS1hS+WosdZkKAZ2F
	7suiYQrF9dJUMgjaYVISvfZY+Xq0hRJtlSpzcx4XhDPM2voYWYntTtaoOBMiTu5akc+GKJpiC1k
	z1Up51sidV87bMS/BFhmdvEpsPdq/6lVvcHHCXUbWbcFmZEFNiDdzCCEZV1IszK5U8KVQ30Ka13
	FK5tnWDTf001Ssre9z9lXkmb7aUmPC1qSjK+ls85fhFYO8nlvG++VvXj6rOn3o1i6Buh1/gPj2B
	8gzCTbfquT/s/9eDAYKFZ4Ei/SYvokGyG+ShQ21Fe7zqT5R4d8QPUn1OfUQhv+8E9en+Ezw34oC
	z0XBdGPJtq3ddh2TzguyaiS0qlL6nSiAMUmydjOl6/j/fqA==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

