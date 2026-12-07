Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617607;
	b=CbF8NR+HFVlMunWRB0FTKUtC9gLLkpQ6Von84kXItLu48Xfkki+c4hMx5N6PzNZqH4TO
	 5Ve981nFQ8W7Jboy9qmAfbLgd9I1e9q7qX3w4SSmrup/zF5C6o9L84uX2sTmg5Je69jNF
	 XtUp1nKwOcQUkJL814bzDzlHhJtnRkiEyd/mw9H8eIGYhJ9dWLBoKxCYWFSOQgqsAWtlF
	 cBlAKh8VccVTalTkvvxnhDcBRAN3jc87GGEM2JW6agYIyii2raNrLcihGj87OAzdNYVhK
	 B1vO3CSa6RmukTV3XF73KUgMqKUm0pFPoX+WbMoGUZBCji2CEk9FudvfYXHl31PqWAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=;
	b=kPvGY/9b2ExzF2SbItRn84k2MjjVhXkXe1Cy0+RIZANTTIVKpVWhxiuomamtdo2s22D4
	 1VUvoOaODfrgZoxwwfmmUhL+hPo4t+HFExWTlfv5a8xzmpRR6W3nPX09puxUBsn4HCpCP
	 MqTLfdPwrKctJWbRK0oGvsf73YvZ22Aa2+Z9cNU2dVwQGZWm70BR+lhdFQnxx/+kXVjsA
	 xQhkFb75eVleKcxN6QbB1/aSIo2kFt9Qw3WGsCNYyAIJJZQl4zzwUhwMCwJvB0uuv+R1R
	 FNzQ9T+R5C0j8G8tiGY2gaJVNdm+GOtCw8X81aeFqSC4cw60ea9ZVgadaaLGF+KS0Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzB+COG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4459606A337;
	Mon,  7 Dec 2026 04:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzB+COG6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796617607;
	b=WshrUg0viwV6/GaY3c28h+/zg6RZWnOviGgmhGDN67Ro6IjBO89rCYbrwU3h3FVTlg49
	 MS3yctCx/csAhkUZtHLRdBxcbo/6xvScxTyliIzw01LzyJfc2vciFXZZ7WMqWNLzeuDlM
	 QGPKtfLcJICqx7PXdb/ZyxyBjK3u+V1Zc78lt6LvULW4TNeo4uLmXSYGzv7g10MuTyG7R
	 qHdUUjV9B9kknmLjFB45TsRRbQ4V2WezulUd6PPjWeSnikJqFgbrKhuvQDO4nW1gJQ8N/
	 1kblF69MtwUQJyPtoK/V79eu8+NlZbSexBjNiRlkBjh7ZxDe21KITyseY6L0PxlRn0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796617607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=;
	b=kzGAw8jDSt6h5ifqEJMTgtMXO6PCrghYpoLegfWIsv4f1wmh493hW2rj+9KCsdlw5lwA
	 53XgauY25FAGkRO1yy62m38HqKAdEv8KySK/SfBfQEl0MO5Dkh70b8AjkcHTBBc7Uvx2/
	 C3t4aAiuJRp7hCLvAgXTpRl5afIJ1r+X/+dL0A6v1fmC+qoaid7jYEPy3ytanDOracDHT
	 LcFgkXSfr+JdVsGAybYQfxOy9V442fgLCsZZp5ONeshLAfM6C7oq39c+XY1X2LhWYhipw
	 pXLVv1Gq+kZqGduCih06W3dB6oFTLoJaT30oSCCVyZFR+xKpC+QySlKE56+SknNTipg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA1091F00A07;
	Mon,  7 Dec 2026 04:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617607;
	bh=nsXr4g2o5oS/vIEopqsT/sGCPYcKYM22WdHGkJF/Ji4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PzB+COG6+x1Sz7R4Tv77k3fAtuQHslKmQo6Wbl2B/1weV8jNGQb8bDzqpdDE2axsX
	 50ROrV/7wBnosfvBOIM5yeTTJ4lmo8mqNwE30tMfAtGslvVSLXVohA7xSa/ue8hSwH
	 b7B2aWktWkNPB2zS+7MZkgCthQ28e/vEKqIYX5FaHVl3frB8bZtsCJveHVQo2rOmNL
	 tUnsO2U28uLs+AsXpjl73Vq2O3NFZAU0JfLWMM4bDX4rBpTGwesty6U4KsVKYzNgSN
	 y6OVTQGDOt8qrIJ+ahjYyavn0qA+Moh9/1Je03e2jKvxmdksIwUy/NuEyEhpQ3BNFW
	 lNHJcdBZWkEDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E39050AD9;
	Mon,  7 Dec 2026 04:26:46 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 04:26:45 +0000
Subject: [PATCH] arm64: dts: rockchip: Describe the Ethernet PHY on ROCK64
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
Message-Id: <20261207-b4-rock64-gmac-phy-v1-1-cabf0c1852e1@iav.lv>
X-B4-Tracking: v=1; b=H4sIAIQ1FmsC/x3MQQqAIBBA0avErBsoC62uEi3MxhwiDYUoorsnL
 d/i/wcSRaYEQ/FApJMTB59RlwUYp/1KyEs2iErIWlQK5xZjMJtscd21wcPdqPulsbYTUnYKcnh
 Esnz903F63w8WYFh1ZAAAAA==
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1957; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=ijE5GBzmPuh5zvKuhO7xF+yK8D2ze6awflx4jD1BG2c=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlipq3bwo24NvQfjd7qP9P/5tlfLc1HFpzfbqTz6tgfC
 Yk5wlNvdZSyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJpK9i+O/ksO2ZlO7/6KNm
 h1LF46/K/AuOad/owvE+Q1o/Ni19636Gf0o5O1WlXZUyOtzZVn2tkzzqqtJRukr5StXHFxrdQYu
 UOQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The ROCK64 GMAC node has no mdio subnode and no phy-handle, so stmmac
scans the whole MDIO bus. The RTL8211F answers at address 1 and at the
Realtek broadcast address 0, so two phy_devices are created for one
chip, and the netdev attaches to the one at address 0.

On system suspend mdio_bus_phy_suspend() leaves the attached PHY to the
MAC (mac_managed_pm) but suspends the unattached one, which writes
BMCR_PDOWN into the same chip. With s2idle and a MAC Wake-on-LAN magic
packet, none of 6 cycles woke on the packet; after an RTC alarm woke
the board, the link came up but passed no traffic.

Describe the PHY at address 1 and point phy-handle at it, so only one
phy_device is created. With that, 20 of 20 s2idle cycles woke on a
magic packet sent 15 s into sleep.

Fixes: 955bebde057e ("arm64: dts: rockchip: add rk3328-rock64 board")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3328-rock64.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts b/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
index 592fd8ca21df..7742d53dc1b5 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3328-rock64.dts
@@ -142,6 +142,7 @@ &gmac2io {
 	clock_in_out = "input";
 	phy-supply = <&vcc_io>;
 	phy-mode = "rgmii";
+	phy-handle = <&rgmii_phy>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmiim1_pins>;
 	snps,reset-gpio = <&gpio1 RK_PC2 GPIO_ACTIVE_LOW>;
@@ -150,6 +151,16 @@ &gmac2io {
 	tx_delay = <0x24>;
 	rx_delay = <0x18>;
 	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@1 {
+			reg = <1>;
+		};
+	};
 };
 
 &gpu {

---
base-commit: ef6427a0fcc86af4f434bc92b9d01fdc5c094e5c
change-id: 20261207-b4-rock64-gmac-phy-a9d3ff826687

Best regards,
-- 
Igor Velkov <iav@iav.lv>


