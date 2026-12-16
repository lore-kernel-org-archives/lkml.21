Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408708;
	b=5rRcrxTQAjr5+qhZukIbS/H6MU87Ob0OreAURS5SrkqXb0I4nqox68HAcYFTq2D5MI9S
	 3i1ZFopLffDRjtlHOkNCuYEwjx1O/yvsgdAivKk6IRc74j6xcfgUNEg1aAV4t40+SBOeM
	 DquT8/KwtOBDfLa1Tp53K+EZqo9kRz9Mw06ZiHHmoOxAUqwkkDQX8xHLVsMde+r4hdxQ1
	 IEIrDCCnczaGbucZihDcKfGUrsbUjC+nvfh6t6BFXPvc5CYE0wy69ZpwrI+g8LCUF9S6o
	 K0CKSJxkDTAonU88NuZkCuBVMMIKTEQgXC+zdhM9/d5Eo8khNHe1pmvm5DC2Ok3UiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
	b=2/UqpF3O1EIRZviIV5C6H4Xy3k0yuhDnVBg6VrKd4HVeULo1BnSs4r/r4PzNFemkE8Uf
	 E1wcJ9dGFP2Z8RR51SL89nm5jDrr8HRwbajriA+vPtQF4w8e8ZO81GtCt6UpJjVu89Trc
	 4eVMr6JgnxEodAQl+SBQmxW5mjd8L2lZ/WUxPFRuVHl4pcYn9NWu6ctwJ3sgqljHOztLr
	 ipD4mocWH0XtQ3XWY5IoB4GP4uiZjDl9wceUZohPXwWAozd3Q4fHW7YqpK0oCN8za9qA/
	 UtnkDXqhY47X3Jp0vqGIwKM8wUOJABZeuNXKgmTfAeAxGNODovn9pH7aZ9lRPDBWSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFrb67nz;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63428606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63428606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFrb67nz
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1409343f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408707; x=1798013507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=JFrb67nz9hLip2Cx7FhW1Yv1+cf1Ta8jv3AWxGNndK7hvyZI5s0G8ISi+m8YkEfqCX
         7OdOniYDYMM0j1oOLg/JZsN1shLz2GIr3V0GvSzP3h5giyMxVgYsfCIjrXmp/e/3W0oe
         mW5SbUezzfQNfJcb7xyy2jRSa2nAS96jtXYVNKHM8Fely9Wmt/PfoltM/heMjjJL9esj
         MRFs1qx/RvTFC4hH9EbGLr6nRH1PNaEuJurPWgaS2Whwer2DtFHrVufhIvXl3da19WCX
         23RIWuWblspGxRf0eK9nn+S+b9fUwDbaqPoPdFfHs4eZA2vxBdUszRNnh+0k+MN8akpj
         ip3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408707; x=1798013507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=pHNR+T8+3JdUgstml0liEfGLjtDZfgmc7E+57opVq5xAMRwJDmN9lhdyf8GZcR2LNh
         czwFxckdAbUAxFeqvSZuujtVc5m6eIomNJEyF8K1BopSCfvDNGi2daaAaiPaY0oVw3P6
         O7Tas1Q2HSFv9p6/14Y5utXh5tould/APQ/FknlEZK2NqnF+ZvXbeYlgWoeA5CS738lr
         PDiHjtuPkKczdvSVvKUBrAAwnkCBpsrDK1VtLSfO/yiEWJa41r7ugw3LRrCH2xbtvyMy
         /sZTDH5yJP9Q7fWknIi9XI3dszIWBEnylsT2FDdeMg6upj9asFCBcNvKf+3BOa3Kzqnj
         drcQ==
X-Gm-Message-State: AB4q+uFd3qpjPCsZymgPkHhkd0/ThYB1CoSmkufTUKeZ3pfuYE+61qom
	4nK2aLP7xMLT4FiVtaaModwLhjKPNGrSUP1yQ+36+r32yKFRCGZsyZLPMBzg3Lj/
X-Gm-Gg: AZFdTZcfP78mIweMllW8EvYPJjw/kQmPkN3AgLiAcgoJqxbRShG0duxXt9hrf3NO/bW
	N6lIFAbQMRvVC/CqgE9MkyjvmBbsynvkXIPiJseKG58tzkdMujiqiYI4Lyr1ehq6SUwHwJsLa3r
	d8q90TfIKxPHV5BZFVgJjuXy39ZLl/JANGZfbTs0x8WYhLvrGvjq7J/8Rqlq8F2xrJpiUM48+HF
	XUGsEcq3PtKI4UW1yggd7fVp69nY3Sqbg3vIMUC/xdT5fs9Zg3DQ6ytuEmxLDbuvhP1/qtnjCQ5
	mboqtu0LzshBcUYMzVogS/SPmYRCdEWRB6S7iPaKrihlTLJdWtdYwIADBMthXUZo6ouvx2sVxdA
	Q4N/tyErBMiuIy7mBvmsBHiS8GpDNSsSYDCwLRM8lGjJugBahBJycGX06z/io/WA/YIk3iIuNBX
	dCLrNgTjqdqqIEQGIWtL7A+yXKHgTigIPJaEe8ShdwHUbDd+ZqToRKp9qzF0XKpmgPEZbNrlCKl
	Kv7ttyCHxWlY1NgyKYsLeeGabhIAQA/hFM1bSrAyNEVWwIvhUX59GbbIRpMzx8w1tPEuWyc8Hz7
	Miguoemb/cgSuspOI1fkuAqWmuzTHv2aasPNNOG0Q+uxfKFfayAMHSC7AlggrlyFHnBzjM3kC3g
	H0XZ/4G9A2IHA6olEaviM
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4ea5cea918fmr3326621f8f.56.1797408706835;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 09:11:32 +0100
Message-Id: <20261216081143.2332759-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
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

