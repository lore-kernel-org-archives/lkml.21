Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466661;
	b=luZ31FNVSCepNFa6CqTy6FV7ST7KTdDodX+N3PbEFe7I21YfMRkZ768ZNem690EgZTKb
	 SjieZQTkpUqCU7FKcH33GgMXvtvxIkPsUDo6EHIdWKFX/lbWxtUPWtxtbZHbGTzRphx3u
	 j6b148Qk5FGMISA8iTPF5GBRQteNwK2+jUsKxeq77MXpe9ULNXMidK7BxI4S3PQJLYSQf
	 x8F+estha+s4RR6QSxebMFH8KXXOpE3GUAR3vcflP7dIpUuVaQyQWTwQ1JahOU3VRwYHk
	 xCf8eltG5x2A5vDWMNlUmaRg2tn2HugtCFQrlFELsUUo9EoVmAMDx4mVI/8IHMU6p3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
	b=h1W3RM4QTZXTTCPBwLlDwbYMnuFD9zInFap5vZVNwoXQHPG5SaAXMSuMGzPg+KqH5NPS
	 uQlgY0lZD95sxelMVfs4nshm7862aTiGkbqpaoefPvbCQy5sEm6fDqyINanIWR6fmqFmJ
	 k7H8MxEMZHWi7KPMp5LB1t6tAZcw6si/BCCSFNKcpKnPqNTyOjCpG/GQ15yA+KkJXAJif
	 rfqMd6VS1jBEcjypa5aqBTEpzlJEB6zLLtjlG5WJDCRWB9Dh2Sy5dZqTMb4QMZpY/2GG2
	 pzmjTPnY+86mhUClUBHY95t4sAq7CBU+wMfxv8TuBlQxnqUEx5iGmko7uT0HYgYaV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2yJ1s6j;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A45606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A45606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2yJ1s6j
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso96450f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466659; x=1798071459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=M2yJ1s6jipjmf7aOUhLGxUp1Jn76/FtqJzRPm25tslaGFUoYr/aR6kTCaGreaaDLSt
         iFVuIQnAcDh7a4eNajXnltmz0ns/8tun8AAW9LBq3REXTUGLrjKH9cOFvSqz3T/+P0Lq
         YkAoeZ45+xhMAr77PQyKdb5nNp/k0F493g2ZE7V4ULId3mz4zCO24UNTjip5dcOVClm+
         xtB208nREAVZ20/5Z7Qs//De5JDnhYrFRtEBrxYrr4pc55cxgIxLGaTZrxbzeQts4qx2
         uoYQc5oS974nZsO7oT7WwYhOYQqQQ0a4X2DqHd6gsqPiK+iyYLQRwNEh8IK+ezvU3/lG
         32zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466659; x=1798071459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=rk9FvV1A0g3571HLRQlDM3Ex8FNtUgF28JoHdlWpJt9R6wj5kH1F4R4QzgSh/zcs04
         BzHPcAgIfIYPyo+fZRX3m+ArKWiY5E3YZmIVEoXtZv0SRb/bRv+ld4PNJCEqxglS2pCk
         1biw0fzO1pX5Au7uvfw6m8HnagwG6bhvAO4I4CP04tIS4zqBT6uWlKoQuGjcCR9MXEKv
         VlnwpEOfsmfpnUq0f075I32Rah+GDcAwauxceoxytj+ST1+Yp4FFJdU6ZwwQKKH3zJHj
         Tr9ScbnNGj2XqWJ73hGwnjmQg3vF+ocZcc/Z+W1C+opagRMU5oc87g7L69GUIXxYgBY2
         hpew==
X-Gm-Message-State: AB4q+uEhwrdPoMIAWnhj8CNpf2w14LoFQVFBZ6zyoSytapWZ3Altq8ic
	HE6BIUcBLy8nVhHew6F5N83o13XLC83L1+hPg49mqRQIrlPx0iVWUB+XXUavvpNg
X-Gm-Gg: AZFdTZeBs3WQvC0xWvs8f8fV2ViOD/wEcsi1QxeC+rZy2AMed0Q625BvlxBTcjrT3Lr
	j73exvzix6P6jvbM5BFNKNyLYGHN7FHIQsV50baDJq4+UOz93V2u1IuBf2mmI4k85xZ6HFjIG73
	wbe3hTXcDbNY0Z6l+CLzTDEa5gwELmoMs9w9FQXrmGYGuEIdVM1zUGYgZ4FAkuxsgFAJYsp85GS
	9uSjvMGstvaJgIa4Te3pGN00oiNBCAHy+xCeHo2oz8r+zkPrMKPC1Arxvz0sPVyfxQsLxS6riqT
	bECb3yaXo8XpBykqYhyW+sZbGGZqh0eX7wjx3KHpsOdO1XNTrq9pOOwERxl7eVjIWIHJtqSWL6V
	EqlcmgWEba7olT9fkszRNo+esOHo3Cs8lWHuHXnGY3EsgyWfJBaMZClmwD1qDjWOTOPZaQML0Fw
	bcqgmSMd1jul4SbZE6hxyJOoKzmuCLTZ9nqINNyksat250RMrSCk40QVdg6oQdXQVkt6WUE+RFG
	DpWbQrJAT1OCrQckWl287ncGojyrcuqgWI+D4DP52U2kYN/wP8C/P03zHMn++B/oMO5kwklBqTD
	GorV0zLlzHnuL9jhmm3csLZJeEs1Evv3xSY0rmWuyS0nfPi/89ggWfrB5biq5MJ/X4e4us7alF0
	/vl5fi4s/Ujycx1NQC4riA0rgHQ==
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr119966f8f.9.1797466659342;
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:38 -0800 (PST)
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
Subject: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Thu, 17 Dec 2026 01:17:24 +0100
Message-Id: <20261217001735.3242899-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..99d297167 100644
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
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

