Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104385;
	b=E2mHuhtgbtKnijLwOO18YWp5gaSgO733maf1AqPsIvzYQvlUJEv3rgQ5O3e2mqWh/mGG
	 0CIvKWVfEjLuUI5cStYf0B9Z9xH3cKCX7+72tjMtyhuK6nW8NIECSpJLCqjXKF8HX0T4W
	 d32NYxFtHRxoy8uYaTO4t2r1SaNlRRj/9dN6fHVavVIj4P7KIc/i78g7mo5pvDy72Vh8c
	 ZWuUQekmBqPJqIbolkutPJgGK9bxx8kzM75ZKYm1sNbfNExQUx1vXOO4YYIB4SMMy5PIu
	 f2NrxgiiU2bjYBrLyrlaUkl/GY1XZYefGtQAE0kTsQR2uy1dGQl2yY7CKgfMFcPMW2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
	b=Tg0Q1AmyIdiblaUamckEI5mD9WxLQttduKl7XC0U9OruhLvTLUT+jinEZsO2qyzkWag6
	 1HI7yiy4X+yLh3X3dq9fq7K1aKFzlUzRVI/xjp2224T9fauTjMvU+2ZVDrzw/PG/BarQ5
	 A24R0UTaB9eVAxS7vJAnXd9j9K2eDZ5m3eD0gkrctwYTQVHlFma8bQip4R5zWpbbdbKnS
	 qoj758nzSR/ymt8tyOs9ch3R7c+9ypAh5fd3fEpUMtDEnFk7peup86ZI3DHPprIHq23OH
	 EtsCd40nR2Nge9IvoXZVjIeCnHcfk2bKyfGw1UxlVa2nPvgKKngKcxzep0W1/BBjsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cx7aw4Nu;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CD5606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CD5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cx7aw4Nu
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so347625a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104384; x=1798709184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=Cx7aw4Nu0kBFcFlG5yOSGxyxy2p+3D1gY2rVMYdXJ8D1ub2yNzYBnrYTnU6ajQSFGD
         3YjN4irZ2n7LKlPAt4qeq6GZABRBZP+8fQZtsD8ITfi9SA62MGwU/B1i4iDMmdi2QYrb
         aRUcWz6IoT+G+OD/NchCbUM+5VY+BqS6C814X3ZLjgAw52g4IStJB+wWi+662t0UvAdO
         6181O17h/uUhw+sPfjuyFuPJjVPgCnh84PClae9dG+WW/gQIWoeMNN60C+X6THfwrt5M
         bGnm+9uD2BRRs7aCnjqoUD8szoqDq0il0hqsY2G375/VlDfSCdvSyr+riBclYIq4O4hV
         EvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104384; x=1798709184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=dXBWyKiy3a6gcHfvmZY/AJyjfRzxwyAYKz4F/G/2IsyegTo//tImZv3OKDzrcvMbCP
         aH9log9mNFZEjxIhi/8OE62/NkAMJhksnIx3sfEEiQQG0tKMB3BL6E6oEJ/t+Z7XpL/V
         kzHokD+BIl6nKVeB38t6TUfKja3DEU4h1Uvz7NxSGscm4v1CfHdd83hT81wzTEy3hhAx
         jt7uCAdLbJMVYHaFwpuQ83LjhxxNKg/VngsXw6LRQi1UOKwjwK80cIcDmkkopSAu/sYo
         zJ36j0KemjwrGBmbi8tqUxaUXgqSioEWlq470xtxYXzljSrwh00QUdLloKhGSzkRzJZj
         xuyw==
X-Forwarded-Encrypted: i=1; AL+hErHWl40Ne1Re2FTVGUI7sadRAzS5af9JWroVbU+9k7sE1eWD2LFDANKgMJ8g2tKBaGu9eszs3XjYx6P8lAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGERn5WI9Ro3II4B5TIIaFuQpNcteK0SWaxlg9cp6QzqAJvTftS
	S/GiIYROXlDHk+2iSuQSKF90c+Awe1LL+lDVSba0hkfGYk9e0ewU7DwC
X-Gm-Gg: AZFdTZez0cNJ62CPACpyFGcBlnNapzJ+VcSfduSuGo+Do4hnRUwGj9tPxezx0hAyhXK
	AQHQYpaPsWE9Pw6U6HVE++twCzDnID+FtfzKdkdrrKET6nVfvFJop3xZoFDL2wXjlk14HDZGvsT
	6TXACCx/GpX21Grf4Zi7YvvhQkS7kQDVN+0u3IxmW0VLRsud/42RuDlFy2HmGU5BlIlLf5aOvFz
	zzd7T1jYlj/BsvTyKsAgv0jb3u2yq26H5BVfBJV2FcjJVJTPeO/86q1hWkQONdHqWJuKUBoCuVC
	hgwfwelRZ+y+qZL8SyvKS/3X39TwJslm2ZRleC1XG2/f9jzurSRfGihntKQ4pyVSq6GQMdfff6f
	fmkjDOvHD0rRPQK1eo3E6pyphD/kDu2e950LuJXVXKmoTTcMs73w8Zg+RcteiUIn4QBa/sZtElY
	miH5hku6BmzRVFjzWz0hF18KZTYZrmjBpgArZT/CFPkBAX6qkYaq8OyVOwdpKvFuRB3kbpgpGDP
	CmJn06hMim4G7xCzsa8i9T2tUux02mvMAIAcIbuJ/JLSV74idkX2EPtStSY/qrZdMB63KSCvunq
	BidGPI9oKR6jP6/XuaeygY8WGiLHcUTRg0BpEWcV1bxlLWbJcPdDM+kCZ+5+a5x7lC/lvhrgzMJ
	UXwr+S1wgHhrwoj9s60X2chqfZBim2i9jT9ZFYx6vNw==
X-Received: by 2002:a17:90b:1c8b:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3bbbaf08868mr11825336a91.2.1798104383925;
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:15 +0800
Subject: [PATCH v10 10/10] arm64: dts: rockchip: add the dcphy mipi csi-2
 receiver nodes to rk3588
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-10-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3669;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=mCbGI7nDQ5u5THa2yjsMAlYB/JPN49k162MTCmRiFmc=;
 b=E3q+a+j/wk1bWuMo5eMkMeLp6jB8A2UwWIw+fbdJLs/Jgue6cWEtN9JIGd5oWAv87ef/Aub4G
 7gKzXbgquvvBW5SLsjn5f0CxgVbhgICSADf/1nfDTZOyUIcK1cfHTYA
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The MIPI0 and MIPI1 receiver units are connected to MIPI DCPHY0 and
MIPI DCPHY1, whose receiver side is now supported. Add the two nodes and
wire them to the VICAP ports.

The csi nodes select the PHY receiver with the new PHY_DIRECTION_RX from
the dt-bindings header. The phy nodes need no phy-type: the DSI host and
the CSI-2 host both run the block in D-PHY mode, the default.

PHY_DIRECTION_RX is an ABI change: an older kernel takes any cell value
as the mode of the block. The csi nodes are disabled, so an older kernel
is not affected until a board enables csi0 or csi1.

Before v7.0, there is no CSI-2 host driver, so enabling csi0 or csi1
changes nothing. Since v7.0, a CSI-2 host driver probes the enabled csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..c7174c2f15c3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1516,10 +1516,18 @@ vicap_dvp: port@0 {
 
 			vicap_mipi0: port@1 {
 				reg = <0x1>;
+
+				vicap_mipi0_input: endpoint {
+					remote-endpoint = <&csi0_output>;
+				};
 			};
 
 			vicap_mipi1: port@2 {
 				reg = <0x2>;
+
+				vicap_mipi1_input: endpoint {
+					remote-endpoint = <&csi1_output>;
+				};
 			};
 
 			vicap_mipi2: port@3 {
@@ -1568,6 +1576,66 @@ vicap_mmu: iommu@fdce0800 {
 		status = "disabled";
 	};
 
+	csi0: csi@fdd10000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd10000 0x0 0x10000>;
+		interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_0>;
+		phys = <&mipidcphy0 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_0>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi0_in: port@0 {
+				reg = <0>;
+			};
+
+			csi0_out: port@1 {
+				reg = <1>;
+
+				csi0_output: endpoint {
+					remote-endpoint = <&vicap_mipi0_input>;
+				};
+			};
+		};
+	};
+
+	csi1: csi@fdd20000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd20000 0x0 0x10000>;
+		interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_1>;
+		phys = <&mipidcphy1 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_1>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi1_in: port@0 {
+				reg = <0>;
+			};
+
+			csi1_out: port@1 {
+				reg = <1>;
+
+				csi1_output: endpoint {
+					remote-endpoint = <&vicap_mipi1_input>;
+				};
+			};
+		};
+	};
+
 	csi2: csi@fdd30000 {
 		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
 		reg = <0x0 0xfdd30000 0x0 0x10000>;

-- 
2.56.1

