Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331421;
	b=XXXjndWkZvHdao6oI5R4tb2d8I1NfQHzppi/RM9Y3yRCnozvwo3UM96bJyWl4Zova3Yv
	 NP1j29Q4oAM4Y27fsFqeJLIoMc7VRzHb1BFelIvqjkfB+MH977rN8mq9CBADOvjvkFPlo
	 VodkEIgLI853p5HGRKlxP5uDHvMqRQu0QGDiP8nCoJDzZQEyS4nAGee9fJfoll7N3caXf
	 5Ek8aYoHJYnftJWTkiUW1ET3Cwi11h4esvkq5RsR3eP1HV2xjTTRp9E+T9oteSezBBSJY
	 Oqrg8aE5Tb50I5+PgSUmiQPUrhs1qdOG5lwQiD3jYKv5iR8TgFKzNAh8K8zpDzEQPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
	b=HqhfYZMwvZO3Wjf8TDtx8ClkHxesZu8qBLzWBtkkjPUFrgwqv9uUgdwPa1PAlJsh7VUe
	 x0kWc9qhjehaWOr9lmh2I4TtxVY7J59Rjgyb/+TmqfnaxBKX7HX5bykRE02TSzpljTwn6
	 VNByQLVRcqINvzRipLRkF9/+ZIMtRITDOIMeq38UeYAUa8PaDmlfI9Q/Y9EYBtqrmtzjv
	 D8MFPUMTsw832oly09qUuUY4e5ma9imSBAsVZ+I69arlMaxuswLG5ABTPTnGbAn6x5XfS
	 KGcirdgzA1ojSzrQDGAHaGCsj7qB7R+UTnsj8rVVXAQLRzDAForCMdG4OffUrLRH4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsuKYVE7;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF4160A2601
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF4160A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsuKYVE7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so358871f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331419; x=1797936219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=PsuKYVE7/LzEcfb97+71A8oL0vPcto6ffInBxKSsPBs9A2XBhM2KS96THJuvA4YWOA
         xsz7SnWU9Xe/EWj39sGct5lEBeZGvxhqcbJw/vP2h6hk0TCrf4X9iXbnoGvQtrjVB5+E
         gQUH9PZQ1wXiTsyRgzhFwcO9tpReATrtRF9WDeGkTT7eRkkKNMCrXg+Dg8B4f4/a5W6T
         E5bQDFOMWF5neZcDjOf4+P+YjEwhv7AQu5Rdz3pc4KYPrBXJw8QrMaJX6A71uzW+UEAW
         7UA3ACveXI4VazqVQ54w4jEtdeIgTWdQnbeb+vyp8BuXlwNpLMPbqKpT5PBCNzfFCNKN
         1MUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331419; x=1797936219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=EsxgxDkrVuXxT5Qg1U9k4gzUl0VOTQ13jK89m+bZuhEWgxiQX/htcUPbLoBqTHYTSS
         m/OpTGEcvHmBI07uuA+ofzt2r7iC6BOOCTaeQIPnXGUsBRSf3QUi0vI5NOUu7CEk8NIq
         M8OkW1bpYkLqLNqy3x6m7EPMAbv/ZPBkv9YkTfZxHIiFbVG5Vkur5z1jT4JdxvMK1G5w
         VM3JUBG/ZDDlUXZ4Rn66lWOYYD8+aYRsQ4gff4nfoHMOtN/eyzmPVGTZj1zB/AZDXWLg
         SuFCfO35r/BFlzk4gSUIMRkujSkmdClFZMawCsjwKr6HrKIxM6j8tqUz38vihoQnd6lF
         PQFg==
X-Gm-Message-State: AB4q+uFCAEYZ/JfsV6N0q+Un8ngU8qrTP6etoMXq8OIr4wshz+q5d2tp
	D6fEzH8VE+nYar0jybwoflexxhLBilPhQqe9mkGFngxMLXzuySdF2JSyGuO07XFD
X-Gm-Gg: AZFdTZe5WbQ8/Q6KdSXguuVYYJ8Y1cHeFyKYsP20aS9tHgLBGH9mG0wfL4lYLOM6hCj
	/NvqWXIgcYOW56Bnd5/1p9cnT6oZrp4yhGwhRp/PFqLBt/Kig9tCOxpO1dyJai3u4d9/aIXFp7u
	yLtL5x0f8r77N1EzdVzILnEyrtXVX8341LgnsNxdp3Ofamo3PnkOR+kOBvJaqzCq1vqWXpzLAKU
	fwblXX9xdxRPqgLUrF10aPnCiQIZXqqrTiaur09+6katMturlhkN1xCBrx9mI3VA9EzbqvPK7e0
	4sW+P5sPzvFsPadGVzxpuGuMLA4YZQWpOdyVuanmRiGxbQx2VwsW2HNNfwM6jElDK1+kIJwupAM
	6XJcusSemLD3RmFSt5Nqt1POyr+Py1DmfOagjTMQ3sU26xh3LzWWnnvdtA3D339mnc+tg+6qvPV
	wpqnycMOrvJAWkRp0yrGatVJhNAvaaV5hUFCDd0ri5fnVJFBRj/avfvQEjEl3uw8cDAoOJTM4GP
	srvZ0QEAMZBOuAeUY9vGUxH/UnTWU3Pb3MRR8Eyl3Lj25qYbP4WT012VdKd1QF1crl900sfvv98
	XENi/yRO2Hdu6g1OJmjWECu/JcFX4RBWxfTufpCwIHdHhJTgH28v/u1PwOYavDbz2NPOQPl9GHY
	=
X-Received: by 2002:a05:6000:4205:b0:49a:9499:7909 with SMTP id ffacd0b85a97d-4e9240c863fmr2760122f8f.35.1797331419370;
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Date: Tue, 15 Dec 2026 11:43:24 +0100
Message-Id: <20261215104332.1959585-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 its IOMMU

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, and point rockchip,pmu at the PMU
syscon that controls the NPU NoC bus-idle.

Besides the SCMI compute clock, assign the CRU CLK_NPU so the NPU AXI
bus clock comes up at 200 MHz rather than the 12 MHz boot default.

The power-domain deliberately carries no pm_qos: qos_npu sits behind the
NPU NoC, which is gated until the NPU is brought up, so a genpd power-off
QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..d10934c47 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>, <600000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		rockchip,pmu = <&pmu>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

