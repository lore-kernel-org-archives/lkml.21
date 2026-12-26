Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245727;
	b=aLvec2b9u8bzMyrbr5MSBJAJQM06oxHmX+mNoqnrlr76yk+tMTmnbIM6ZBbr77SfcByc
	 cR9J52A/0yztDQgXfRjz1d1383cFhxsmjdcRIBnt6bhROCcZC+FX7XP8YbfwgQcT9JYpw
	 ZvqyCAmZgX5hm8XES+9L4HwLxRWlGNR8iLuO97dLg6Pbn/rCYwUAlcsfFAPD+y7yrEliO
	 613hogNqOhXW4E5gba72jD4m+ApB3LnCf01xT9HO1YDBTsnAln7pSDdvfYK5PBlYpuaSq
	 lo0VZuAxuPtWxguyI/tCMnUuTtmOY4dFn7Bx0enM79M3dPolkzrjLJEY95H4UzyRbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245727;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=s8L5fW/boTtaTbZb1Qwg2SklG7WMbtc2Rk4VABELQC4=;
	b=sKyihDHJRSUkc2gyNnypU1R9dAypMq4v1++0nC2oKP+4gGeesvv7EiRLYdKMVwcDF2lQ
	 Mnu5zzFXYJN7o1uSGJbkGswhxMxe2haQ+ZzI/+ss6UtCV3HqU9QavxytSKSVd6VscJ91O
	 dW2DS45UVmX70zjwzm8LxHK1FERdZejUTQXdLxg+5aMlYRR2HhDJNJnxY/NKzNDu+I3/2
	 7pF/iBrjtx+oIk+evLDUC88+kq7GCQgQ8x9sMr4g3NQsRTUGb7eJwbjK+e4UiHqxCFWEW
	 ntYRtJ+5n6kossNeMAECCiu+aKaFaIcfzB6UBgD0C4cBy89STka/PSOW5Ku9PlHCefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A6d5R6q8;
	arc=none smtp.remote-ip=62.149.156.102
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B33606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A6d5R6q8
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id hFrBxwRoBW41bhFrBxdrvb; Sat, 26 Dec 2026 01:41:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798245717; bh=e4vwTxuSFzwns5PUSyA+iaN3lJDXJeAPdK3BrNgRduc=;
	h=From:To:Subject:Date:MIME-Version;
	b=A6d5R6q8gnZXjKpEhObmUyGq6QzwOhdf83nUCmGQmepzyUbDhEJrfb8Ocq9fM/9bG
	 UbOVAU/ST7dhYaMiDrq/nb7+jD/rHFPjObRRxMMEB6ZVLPiSbLoCC3RXoeyu32sCvJ
	 dDcuLjDUa98ExTQfnQuP4rx7CA5gCZClAEjIn9M5Jr+uR5gUcTNkaKrEvjR1K1PcUp
	 umXAavWYAtpaHY7WwZDaT9MvxCplNqy8vhq5lLVQTkKlJSyG6WVFAAIT5ZBGFlDgvJ
	 /WTnkkcj08FaflgxBg4ZhHnwrjcvEYCkHY3HPDscHDsJFMUTLMTfZwAUYHRJxFK83g
	 9rDZ/g9xHh5Tw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH] arm64: dts: rockchip: fix Ethernet PHY not found on PX30 EVB
Date: Sat, 26 Dec 2026 01:41:56 +0100
Message-ID: <20261226004156.160282-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfJVw9lzDRa3dJ/rhIADIEoodWpMeTDXUraDtKY6UQUqDqpxrJW3oFjhBGmos68PngnW+VasSlgAPfedagfRfi15LTXsjrnNGbvLSHZXPEIlKuNoYqMio
 Kbjts4SF6JLckGopS7h4Z4QyJc8bH87NuvYFF/VxGIuS6KO9eFykkxvoAKG/3LZw3gjXB3CJDQEDYblSKLf0TlzP+sNNDloCefvgpdm462RMiv4JgQdshcZV
 1soxFZbT4fUsVHBqko3etKON+pO0hDWq1y8xindCsp5LcLpQt4iMH83A2ehwQbm7CyJvuQK6DDgX1QEqfPBr/lLipaodmi1zWw3+Rv48ltR0BrpfZO/7pEDm
 0sdXtPQOUrccfOpGRVHp/A49yaCgTLKxhTRy4ofMkXqNrYhU7hBuVkmWSub2g+u/aN0MLMi47A7Z0PAprcBAUt5FkqfEvELXsV20OSDlKWesHrKVe78Dxn69
 bTrOOBR2N7GkT6+vwiG0FcSQAjmFQstdUnZBStM0M/apLzHqvZs9vn1eGUCFbUmZHsn0KBH5s9plb2Wsd0J+FNYAbI2Sh/fQGbKYttVTSZKkKeBwGuXBYdET
 Efs=

Since the px30 gmac got an mdio subnode, the MDIO bus is registered
with of_mdiobus_register(), which only probes the PHYs described in
the device tree instead of scanning the whole bus. The PX30 EVB does
not describe its RTL8201F PHY, so no PHY is found and Ethernet no
longer works:

  rk_gmac-dwmac ff360000.ethernet eth0: no phy found

Describe the PHY, at address 0 on the MDIO bus, and point the gmac
to it.

Fixes: ede4837a504c ("arm64: dts: rockchip: add basic mdio node to px30")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Tested on a PX30 Mini EVB with Linux 7.3.9: the RTL8201F is found,
the link comes up at 100Mbps/Full and DHCP and ping work.

AI assistance: Claude Code (Anthropic) was used to find the cause from the
driver code, to write the change and this commit message, and to run
checkpatch and dtbs_check. I reviewed and tested it on the board.

 arch/arm64/boot/dts/rockchip/px30-evb.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/px30-evb.dts b/arch/arm64/boot/dts/rockchip/px30-evb.dts
index 85d1642eb9be..5e161250aea5 100644
--- a/arch/arm64/boot/dts/rockchip/px30-evb.dts
+++ b/arch/arm64/boot/dts/rockchip/px30-evb.dts
@@ -169,6 +169,7 @@ &emmc {
 
 &gmac {
 	clock_in_out = "output";
+	phy-handle = <&rtl8201f>;
 	phy-supply = <&vcc_rmii>;
 	snps,reset-gpio = <&gpio2 13 GPIO_ACTIVE_LOW>;
 	snps,reset-active-low;
@@ -497,6 +498,13 @@ &isp_mmu {
 	status = "okay";
 };
 
+&mdio {
+	rtl8201f: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &pinctrl {
 	headphone {
 		hp_det: hp-det {
-- 
2.47.3

