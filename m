Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844554;
	b=KN+vFAE9EQcA2EB6nZ1cduj+iOt2/wSIZDORqKjDCv5ONGOxpscxHzgPR1S/jK9kb341
	 nz5BjK94MIZa4YupZ/H1ijqU/MlJWEcy+3fqhbyLVBDhyoSiSdF+nxuiH5Llixt1bsoIb
	 eCteG+Rh8IZSPgphUTf39nzJ+6FWYQc2hdUA53eJngK5WwKEQQoIMYz3cyDFEgxSuTnaS
	 QLWyTqRN0neIU7gC82MLdfsiZUiKZqjhkwR3i1o/KRDJrHJNYCqJ8U2ws4NgPNtIAQv2J
	 FJidZBUIrJyJa0FXU8eJDbaOdW0vspGCwAHN0NgmpPTNJTHurbssQN7j6LhJKYE8CaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
	b=xs+N0X8Sfc/TktAePvtcBkmOeR7IFj3Xd9TvL1xyFFuGvkNXflCsys+uYmCmzmV6mrFm
	 Fpl0lT4Zclr2457HVNzuw5nV6vO06Dia352JI0HoeZYbRaK3tUycZ1ktiFmtwyOtIduli
	 AfuwfiQFpjJqy1Zh48K8vntC6hbuUEdUMU0+i/sgKklPPBCkkYHHPyee8yEJ2r+F0pFXH
	 zNLF/MvJbvUL1Vu4uCC1J7ym4dmy2w+zH3Me47NxM8WtPHP/AWqO86Et/1K4dTZZ8tU3+
	 xcMQ0OIjfgfcpF3guh/37HPDRD5yx6jizVoPB9rSQGXCxo0+wM2nx//DRg1ovI9DKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nslSTw/w";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282E760A381F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282E760A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nslSTw/w
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso12221625e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844552; x=1798449352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=nslSTw/wEkSwZbcqmNw45eWnqLEOojSj6aybiFn/Gh1VUCiec2rD/vwVr5uIExXbdi
         ACsI9P16XWP4u72lgONF+xPBpbaK4ythSjSiMnq8iVhdfzG4RlLnhuGblvv9nIO/OIf4
         ioqnOVsxDRLfzuKo8eUAXjbnI0HOg6t9rbyPdoQ8ZAxO8KjIvjD8EvG/UM1zckNXacmD
         eVhBpZwtiZsKhkXgKsVkRTAg5XRaiSDwITJCOdB8EfBoO1wvNREMBK+uAd5Vy8WC9hgF
         6WeYzA7lCVBfpx7N8vmaH1aRtFHO4ewYuMFeiDFRm9DXF7m/D1zinhmrQIYnAeKyE/jG
         lLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844552; x=1798449352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=UUfOB5EFsimYFga/jKdR6hk6Tm90wKPG47HlzYns/S0VG6Vrf/T5ajAfA0BuNoflum
         3VLoHgDBkpDGKfB9UmedGCeOVHDe0i74EqTy+UO55wJJjFpJFCPzTkysNeCppROVVzIH
         /QsZ1mGiRWjFjLLu2nfKdDidOzI7g1nqPVtDZJ3BmyhCYQbuZ0ESfEZyHxZIS6raZfad
         enIAmieeIPRumM1evAQbLmZqBRt4pDu/VSG1BpSIZQSR347QL4YDCAK1W/09rZy2kADE
         4cYuDvsyTW7zlRndc2fi6K87V3itzz8zyGZO7Q/TgD+oJwsWP7kVdyWbDmBpqF0Rpnza
         BUPg==
X-Gm-Message-State: AB4q+uFqzzXttvqctgrYmRgn/+NuojLMJgCmCwTFjc2rpfsfJ/YeF2DD
	dTmuWoEMPLmyxepTtrU1ccjqb+cdRRaC/6cb0YCOx6FLdUjGzhvKKWxJ68I3lARz
X-Gm-Gg: AZFdTZf4Kz9oITubEsw2BAKyE3HDPSF+vBRDUaMwU75TJIh2uVzolmHSh6Vh7srOB5Z
	EOxgUVCD7BwRCpS+uZvlR+LbZLYzdc1lWRvzw662Ys3g86T0U6aZsUouNyLh97hAMOixY84dr5Y
	PMDOU5hJf5a0rXTbSyWHcddWs5xREF2leYHXqx4Za9VT54zY35ooaPrZtEp23AGnql9QB42v0F0
	TLKcWDguMVFwW52Uuz4c39HS1+E19sK3shMHwLr0Bk1AwJ72bgLN8VBLzjKKH6vz5oxv00wiQih
	P1BnOG/ekKxyL+bJVXQcQMCu+Oz34erxzW6b9RG+sGpGN2qriGAeKXXUWQStHPWmDCvGi5OxDb2
	CnocNA4oStuudXu2zhQfnzmD3UTqCI1KCTa1gXpk4LoYuZhijxHXzpM31zKdCXiUOfAfyCiQtBA
	cr5a+k0ii+WFD9B2R7dvWLU39IzH6iuopZIRndtDJtA8TdWqFQNFLZHC7pyCBLSYngEoiPqZ8VN
	78bZqyzL6O3wztpbmlM57zYFMJeoV8cD9UywzDdTvF/EPfgXkVoJtF+0uDYrwXZwDT93bUIzQpl
	EIE8/1FF8gDX9mxJRcWBOWAXC3oukPdqqEuT9uu1LI6KJEsZ8jBnpZpBPbIMEvu4NzpgSSC46R8
	a9MB7edgjoATuATffwf0UxfTQYAz7nrFZLkBJK7Cm9Q==
X-Received: by 2002:a05:600c:3b97:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdc8526f7bmr12117955e9.6.1797844551830;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 10:15:46 +0100
Message-Id: <20261221091549.17221-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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
@@ -8,6 +8,36 @@
 / {
 	compatible = "rockchip,rk3568";
 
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
@@ -572,6 +581,6 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

