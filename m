Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808393;
	b=nR6T3EjccnkPj24CR6mzB/51QahC5iUtBkUc2RLrjxhRSYD8X7UW7eO13QQb6CuILAum
	 hJnpUWGNPmT1ypHJl+nWZvqMEA2U09PDfNDDf/cMjQmSxyvL8JKGj1YkF94+q4RnjHQON
	 6DX0DS1Ci20p+ojgF3Kkzd+JLlwP8QHaSTkDkeWfA3NqZUqnBPzPNiLGLCFz0VdMx0Sue
	 hnAtEpnXUojyMTlpaHbdrsoLE3Np/xvsPtlzTylMs7FRBl3aRuQJjIwGvJ06KvoeElUfP
	 v/yRJnfKOZggTYHachxxKFrz8SPpG/jwzAfgNkWLTDv0baKEkcUHoBuC8K+ta2he+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
	b=1++aYvWXfkMdhT+N4go7DHYDAMNh5VwloNP2maqnZA0D0vcTYOvyqj0I/OCZUVsSGLpV
	 /wdIkOyFH4P0dfEGFN5kCLkAJE5YjxvuOU2PkRjNE3HNtGLoBSZNwUNDckez69EmsJbwI
	 Oq8uiVWDv6dfRe9hMPy+OsDyuwXaeUCmwUT79vY63WKwvcZULoGvsMnSLb2Shebmmr4Vf
	 Q+rPWTEpncqImv+ahH+CNbs3hEBWkpaJZ76pz6dnSy2r0gzCX6mYA6XuYyLJBc7/RxMJS
	 L8JeENp1VjxhdvIialfDZc34mtzs6M8bgaLkCuPk/zB/vCCHyUgOUzMWUtIPDj8eY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7T0nj7L;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB89606A684
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB89606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7T0nj7L
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso5179755e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
        b=e7T0nj7Lirj6mfnHEvgByLdla0PGrv/Q/xKCiMsS0xH5dUL+vgYphmW1uAP4KMvnhl
         OkKqvYzfxp7QaomjObSNQbTFDZirX0MseWmjANHk+z0riPKSUTEjCDttqv+yQqOnFEtm
         2HDIBHqVreCBjfkP5T7ySumEwLQkgdE2cQM9QOHfo9WmkqIPH7dpOgGplL3URcNAj1dt
         FILuH+sx3Fa4EyPSACFEwpEytbR7Ea0qV0Q7gSG9Be9C91iLO2LygDBfXzltYIkIeqlb
         T8qPiFmmB4WoKrhgL5AC4YA5BjOTfaXJz4BWRDOP1D3ZtkWHv2USYStpup0XPa5lF5rl
         xMfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
        b=kbJDR4kNZNsEcFjbGHE4iVQxQXqSwui4ubCMStbV8IDSxnJk73I9OBzZRstm0nNXHg
         ZlSucCAKXLA32nT2sH/RNwn6GppXD9Nf4mnRIzc2fV3AeeD14IPzZ9lJCETUWI6aEGHo
         ppsAj0tG6dCQUlpx0nhzvXunjAz0380NEhTCAD86rKX1mkQrO9zQSCl81tRrEEEfw6X4
         lg/3/fbITXelkRJk5GZWWHjhsPtlgqzdZJ8E5SEupalMM3EMGmkDMiBfyFB2/E44dknb
         wTaZYPcuO+z65yOeTRyZqq9ysLPc+QfoxhB6xABvvQD3lcMusaBTxr9rMGI3NlcvgU/5
         JPPA==
X-Gm-Message-State: AB4q+uE+ygMPe7unMG4yIkarwJ/CjCjTo0R97Y1kNGjKJusJhviC1WxS
	Tlm2D0g0Ql6rzMsuyI3MoeMMTMnLlbRqSpmcOiC2A0dJhyf1TxkU5mXuofzJgplM
X-Gm-Gg: AZFdTZfyFu9Z80QNksM3KHElAqQqAAEkHKzcdkdyw4isRQWjAeHpolTLsm65JcittXi
	PcaNG/u2ooZldxDhnEOjYA6utHEWVtRI244YX19XHQWc84gkKsNz1ZTQcuXWoRxYUUv9+rhc+zd
	zz/K1cNJvSHZ/1/iT2mrADGHCjGGB9wlaYcVu8Xh0/vux3dGfY9tr8pMFT7ihcVqrhavSbsRuBj
	dF0Ba9Ml7KhtYd30r/FWvzARaOsye+xzHFod5H/VJrQRIPEBMUnsBDQSXXq3kilD7gE0OTxhgO4
	XfzkCOk2GovYb4fWHbnlFtdXtrbrVdcpuW1Svv+siK5RuguwLtcNQeGqEbHybtfAz4TxFiH92pl
	uZs5hGBKytM4oYOHv9viUFS5nHrEaeHYZnJz6wwKoOcCFJBqWbpdAotfZQ2SOKdrPqeuWyGOoSp
	XY0gzBEJyNhIo7rVDBey9LiBlkq+SKLe9gjOj3pFn+QDT4z+RTEMqCePwsmM7mTU66SqvcCNJvk
	AslvWFixmunLCJXxtr6isNJuucYheOT/9Wf1rMYLGEKZr5mDyNNOqojC50VJf0zgO9fjJm9zWcd
	kjL4TWTa4LCdszhjwUdC+G17//L5Rlp3RyAOPP1Vsg4u/j7zID4ggY1dGAUuaEX6lWdp2DggRS0
	yKXusiweuoi9qLV+weFzyopx3
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr32374095e9.11.1797808391286;
        Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 00:12:57 +0100
Message-Id: <20261220231308.40951-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
otherwise inherit the (disabled) nodes.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the domain powers up.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 ++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..7d16dbb27 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,37 @@
 / {
 	compatible = "rockchip,rk3568";
 
+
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
+		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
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
 	cpu0_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 		opp-shared;
diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..0cff4f920 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +581,7 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

