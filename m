Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942838;
	b=gBDeYfKCiQznm6YZTXDns6wzN89tThRCvAtYTQq9sKr5O7HfWdsyrQQXY5OXOiIET+xV
	 F2myseuVGJ2DYGChFesv4gQPjXCK3JaMXwaCHyBuIyZNM9L9okfiZCv9jD9AiYU2EKV22
	 oHxtCrkl5REdZLEl4akpBKuY4R6HE7Omqvmg/NPl3xXmuuzeovxVN5y1rtkJ2+CLcxyCm
	 dTBHg9GZ0sRUeE0mfZnAmpnDgTu0jz5MvLTT8AAPrsnVifdtcp3dSRbzX8QaSV/daiKq8
	 JVPfcVWUIqbBeff1AmQxScp3fHhiGuYRIxWF/jHjUlb9mkIqEiH58BFzl9N7l0kIdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
	b=yTEZ1gdUdoPgNlxrSQjseGUWoXiqsWVWF/IjQ838OtVUiIMg8XLdHe1aaQcl6XwwRK0M
	 HrXmH/KqDtjJt261gUBLWmGGaFDzb1aA/G1RShuXOtBenLKp9iVK6VcXPpRaI11IqjAwy
	 6wExffH+j8cw0won0l1ME1OK30s8t0Ks8LPBM1F2FiYVn8Xli9knBrx6pL1rkYI1tqc3E
	 rAho42IgN8e046Cd5EIJjGLDigFKX+F6yxq0o0XHUUejk8c0ZIUT4NOK4bS8sKg3KHNf8
	 oerbmGiF5E91mcESZjM4pQA93HmhLgsS05u6TtMNeSbXJpx3cxahXPWBM0RQxWOG3DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/RNCnSl";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F53760A263F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F53760A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/RNCnSl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7253275e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=N/RNCnSlFJ2coTUUYEAHlwVJuVZz0ZJmzB5Kvu8IgKdQcLFQy8VamGPSX1k4vyNOi3
         8u7U5FrFo121GOtPnZ6clTagKpRuQLsWMWMoC6qMhMA+T1r30NwCf2X8IlQUEC0CvAvK
         E+VMBbnHnGSrCkaD6TqbMq/S4rEXkpqzW34Xh0HeUig+c7yE5PLPk5qk24zhNOqOQvT4
         CMxqe5vIy/GQZ5IjFdWXnQ5kRjaFikb0I48mk3+Cn8vv+MbCoXS13WU3rlqRhoHzYAml
         AETvoAvbUEEGYeXM4k2znc1COaQbd+KxbNqFVvOkq7UMCiPald52F6ubA1V3GfkESZSd
         1VPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=N2Ok4MTJraDRIKgs/v5fMxA3fApzC0+QsjG5iulMyvHKC68CMBWw/Cdf9N4suu7DSY
         pSOwOR+L3mz08BwoUTzY4IBa4c2mGxNbKBXcIOlS1zFY0W7HRxdoau7ldxSVMNY9lSxB
         UrSWq0I9vq9vWbqQkLsYlarGAu7a//adQaXUmiLklDqUSVUTp6vSXbbfwsg3cZkpVkzP
         nxzG2lGGM7Kz2SvrHeChbcQxqcn0H7jvSOvGSL4zUa8/7IqVnh8eQx7xII11E27eR3zH
         OJNX1HdsKlI+dWrV6bJpdYDMMMP+CbU4zcNkPGUCO9unRFr0IX0svk1Pe9yZfOdwBkim
         AuoQ==
X-Gm-Message-State: AB4q+uGqYhTuDqFnbk+gd1bHFJ9GoojM9LkLpsOidS2WZUOldQ7ZYBth
	NBF+vgQmnSISLSOwxuybbOHoOp7LY7Y0TpThDomBxfNKi79S/0qZeO4GUWJGwvNU
X-Gm-Gg: AZFdTZdhpTf2PqY2pfG08rYZvsB0ElRtJjGKDA3y2SwiENCiLjipL2+s5434xrJvhll
	S4GkUmPZ7InY0Y9VbstPqOnJ3pUVVZi0MhDw+14SOPW8kSmar8WfyD5T8sHxr+jQB+SssN37MMC
	wYjbgSK80ZlllqExH7bvybY2cuM211l86h8ml+JPNJx3nMfwPqhZMBXqx94fCYKjbxJb24HG8wS
	DAxxLItuBntQ+0951RGhhY0eFgChTepeTIXIqmiM+QwVd5TOhv8EbqcFOcv1NW4xuvCjSIHMKF4
	IpuM4c04ZBuY+prdmWQBI2mL+c7O0Hn7vBmF+Mp8G0imesPZavRDlRvzNKMCGzyYk4kLgK3VjyP
	JC9l5NxKCcgE3erJTGtBUQhG/AVpzcaFgnCgJuPvrYnMQah0IprC9PoVDya2Cwb90rzov/YJPcN
	M7mipR+o2/H4n1vjK8g79CLnpaLCNkvH3qrgYJ9YBVyAek807/xpPg8o4Y1VVXBPfj+puTB2eFc
	3i/l/GGAocbwgelG/zzDy6hRbpxgsNkaQQe7QlCOnoxEYPp60G2dKG/3DHWnVpjrjS9LI2Z9pPE
	4CvCOue55mQnLAc51nh5gRXNmMoybR6B6iU3m+tqkHq1ngXmmkQOxQQqRV8sc3n/hz+TV26kgVp
	P8wAtu8mJLIej0KykCabu
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr28055865e9.7.1797942836695;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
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
Subject: [PATCH v12 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 13:33:51 +0100
Message-Id: <20261222123354.89289-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi. The RK3566
has an NPU too and works with this driver (verified by Jiaxing Hu on a
TaishanPi 1M), but its MMU is a v2 revision using the generic
rockchip,rk3568-iommu compatible, while the RK3568 NPU MMU is an
earlier v1 revision with 32-bit DTE/PT fetch (the NPU-specific
compatible added later in this series); keeping the nodes here avoids
giving the other SoCs sharing rk356x-base.dtsi an NPU node wired to the
wrong MMU. (rk3562.dtsi does not include rk356x-base.dtsi.)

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
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 38 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 +++++
 2 files changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..94ee0c6f7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,44 @@
 / {
 	compatible = "rockchip,rk3568";
 
+	/*
+	 * NPU and its dedicated MMU. The RK3566 has an NPU too and works
+	 * with this driver, but its MMU is a v2 revision using the generic
+	 * rockchip,rk3568-iommu compatible; the RK3568 NPU MMU is an
+	 * earlier v1 revision with 32-bit DTE/PT fetch (see the
+	 * rockchip,rk3568-npu-iommu compatible), so these nodes stay in
+	 * rk3568.dtsi and must not move to the shared rk356x-base.dtsi.
+	 */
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
index 1a4562df2..76ffb110b 100644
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
-- 
2.39.5

