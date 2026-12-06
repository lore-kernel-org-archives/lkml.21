Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578704;
	b=ZnbbkN8YWy1A2/4AI6lCgUdiNuEdPZQy0s1NC6GnB/zhsUFS/zKDbf6Jk1VjfIHAy080
	 IN6TEHkQAT4sV7F3L7ZnTe5rp+ODJoqSs2LJddDwaf1QC7PGi2Z//Pxmw1rx6sNhLR+F5
	 CNVk3Dd87dD7FRqPh4YdCmdWznyFZ8AE+G+A6pkV+OydvsoWdChDxVt3bBBlq/eqTIoo4
	 Y8dmUr1NRQxYn4npqxeB4AJ3LjHi2BWS6/iF7kFh4Nt2I+hZPilBgquV/XQxLbCWPJq33
	 Oxb7VLaySe6J8vR/Zt573tsn+NwFZuJkGvfnpifgpmoncrOBtNOehxwev/eBRTwW00Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=;
	b=zDQgYYpLmxiYx/7xZRp2vuEhxBQK+dNREuy9Lvegzlxgqxv07/Ze4JKN8+cc0u5r7bFn
	 L1tBA07L+9NU4rIxg3ish/n5Fh4mXCKjA449QeJfyqRRKx+jtpZ8OUQdnheSAcQkn9riK
	 e9XYzu4g688sy6+0aoF7hwufO3TkPr7OmYF7nbos4p19lsgZZAfbFLvG7Gbr1VeMah0dC
	 Ps0q4WEvI00ABrchbK4tcRo25VGwf0pjqzXbiVMidAYt+y/oDxk1hiw241Q0JOTK2ZZC4
	 fu8m4pWlhpvDn3jbXnuDZFVWbZwccCwM9HjV2UFu5FNBjw6xSGcHK5CkIenInK1QFYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdDKqsS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E490606A335;
	Sun,  6 Dec 2026 17:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdDKqsS2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578704;
	b=1cw+QXLdyUsfz5Dg1LlQRvLLHRbHgkKhsAXqPley+eqMs5TGtEOnGV/Gj6Shfbg5bZOI
	 hO4UKMcMZ7tGuOjqQQCWR7Wss6T52+plytIOEUi8mw7N7ilYpL1FF3clfMUABPhi3eSWW
	 b/Z1rQXKKQkENn5XEchxiub15N499JGwR++HzlIRUcmjpWokBgF3XcDeT4L/AtmFqZ5sK
	 /kvRt3zBQK3f7feof4KS8CdPomk4JeJVkjbsk5uKVnCbXtxU4BeEpgSr3REvqpqZNy5dj
	 LjvQ+9wnt40RI8itaofz9FSY9JIdZIF/6s7CEE/4aBdvASWRmiK9ARnU0Ywj2xJu3CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=;
	b=hRQkUTcHclFj1WefNB2xAIQB5inIEMp39TQxF1pIsCxjVJcas3QblCURVA02GK8ch0dA
	 2k2zywO80FLfziSpcNYBvZUl/x9v61/ezLCU55P6S1Awwqc3RHWkxhgsX5vygAVhgmbz+
	 GSDjtOHBeitWAIpa6HTIQuYSeNRQuYAl0VTRI3QnPH64z/vZPjLvS8VPNBP5pUxrBIBYd
	 C60lq7rqGvYl3gcMLnzcP208JCGhljsMz9MtNnIgdqS2t1AK37hpdJu2aqTmxWA5Qv9AZ
	 hOOs8A697vYVDSinLO8X2JSoY4WRoE3910lDGttb7NG4CFBdlRzy9SGOO1pBRMmmDSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438AB1F00A17;
	Sun,  6 Dec 2026 17:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578704;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VdDKqsS2T9OgZ8p4w9wx9fS9F21cB1SoWgDFxTS5yqdMRjg9msG+BZR4kU6Qttngh
	 8tgrm12SJfnTUFQjlJcbz+U/xyNC9kDMVUjCHdvZk0gBENLaCqFNx6IdSP+Fkbn++S
	 ZXuoqRjpGaOZMp24LzrlEx1gukg0qvFzmW6EE4cBKwOThxVP/W+FCySCB8CAHj9gIO
	 OafF36bmBzgh82YjXf3dzt4V5EXdzVf2DkKmFguOV4Y7PgOgjeZsXPuRZmS4louisY
	 DYP2JzeGOr7ciVqL7iRtuWsyiVbBnjWXJgLGFQr+d1q6R9u5DccCGjM9+ymGUpcL7W
	 PwqtazyEfMAHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C060F50834;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sun, 06 Dec 2026 18:38:06 +0100
Subject: [PATCH 4/4] arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe
 endpoint overlay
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
Message-Id: <20261206-rk3588-mixtile-blade3-v1-4-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4434;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=ZseBKSRDS/ij38M0wZmHouACJ96WCl/NAPrTFuQV9Fo=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2MQ0zFxNKeTlcja4YihgpZJJLuBYWGNE1iZ
 bhPMTjoQ36JATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdjAAKCRA7Xj/jnsft
 6TJhCACkEjwxvEmcMyzCeMvAsQrJ1t4UA3CIVKMavB6uKg+UE5MslkHi8ZtNmj3nfk+2HZtGKQ+
 +RKRUvzw2oy1Fv2KauX9f39tUYTNlYHeJLNLImapc6RP+gS9h+vqYmf8pZQqGaXTuUCg3a6NVIb
 PY7wOXi8BuwUZbupXSnF3ySpB+FGScRRoOMqbbeycG6++Qowwgu3GC+QHo61GI2tfqeiMLbje2p
 SQioG50gdKIwI/oXyn0F5KNUlL+AOFwrrteM8CAXOk9yAiKVc20yCL5fnRuys4aFwpzoBqr4F2k
 3vShc1OewY7uOX/exJMsTIb1RiH4DaT09E98hUs9VUvLdTXL
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net
Content-Transfer-Encoding: 7bit

From: Ricardo Pardini <ricardo@pardini.net>

The Blade 3 U.2 connector carries the RK3588 PCIe 3.0 x4 lanes. The
Mixtile U.2 breakout board splits them into two x2 ports on SFF-8643
connectors: J2 (PHY lanes 0/1) and J3 (lanes 2/3). With a cable from
one board's J2 to another board's J3, two Blade 3 can be linked.

Add an overlay for that setup, loaded on both boards: the PCIe3_4L
Dual Mode controller, the only one with endpoint mode, runs as a x2
endpoint on J2, and the PCIe3_2L controller as a x2 root complex on
J3. The board whose J2 holds the cable is the endpoint. PERST# for J3
is on GPIO4_B4, CLKREQ# on the U.2 connector, which the breakout board
uses as PORT1_RESET.

As in the ROCK 5B endpoint overlay, each board uses its own reference
clock (SRNS) and the PCIe SMMU is disabled.

Mixtile's U.2 documentation labels the two ports the other way round;
the board (pages 12 and 18) and breakout schematics agree with this
overlay.

Tested Gen3 x2 with pci-epf-test between two Blade 3.

Link: https://damwold5pt25n.cloudfront.net/blade3/file/Schematic_Blade_3_v1.2.0.pdf
Link: https://downloads.mixtile.com/blade3/file/BLADE3_U2_Breakout_Board_Schematic_V110.pdf
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm64/boot/dts/rockchip/Makefile              |  5 ++
 .../rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso | 56 ++++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index a9ba38d8ff42..82e1e689d2a8 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -207,6 +207,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-lubancat-5io.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3-u2-pcie-ep.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mnt-reform2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6-lts.dtb
@@ -345,6 +346,10 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
 rk3588-jaguar-pre-ict-tester-dtbs := rk3588-jaguar.dtb \
 	rk3588-jaguar-pre-ict-tester.dtbo
 
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3-u2-pcie-ep.dtb
+rk3588-mixtile-blade3-u2-pcie-ep-dtbs := rk3588-mixtile-blade3.dtb \
+	rk3588-mixtile-blade3-u2-pcie-ep.dtbo
+
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
 rk3588-rock-5b-pcie-ep-dtbs := rk3588-rock-5b.dtb \
 	rk3588-rock-5b-pcie-ep.dtbo
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso
new file mode 100644
index 000000000000..54c6e0fb40fe
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Mixtile Blade 3: split the U.2 PCIe 3.0 x4 into two x2 links for a
+ * board-to-board link through two U.2 breakout boards and an SFF-8643
+ * cable (one board's Port A to the other board's Port B).
+ *
+ * - breakout J2 (PHY lanes 0/1, PCIe3_4L Dual Mode controller): endpoint
+ * - breakout J3 (PHY lanes 2/3, PCIe3_2L controller): root complex,
+ *   PERST# on GPIO4_B4 (CLKREQ# on the U.2 connector, the breakout's
+ *   PORT1_RESET)
+ *
+ * Load it on both boards: the board whose J2 holds the cable is the
+ * endpoint. Each board uses its own reference clock (SRNS).
+ * This takes the U.2 connector away from NVMe and the Cluster Box.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/pinctrl/rockchip.h>
+
+&mmu600_pcie {
+	status = "disabled";
+};
+
+&pcie30phy {
+	data-lanes = <1 1 2 2>;
+	rockchip,rx-common-refclk-mode = <0 0 0 0>;
+};
+
+&pcie3x2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie30x2_rst>;
+	reset-gpios = <&gpio4 RK_PB4 GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply = <&vcc3v3_pcie_refclk>;
+	status = "okay";
+};
+
+&pcie3x4 {
+	status = "disabled";
+};
+
+&pcie3x4_ep {
+	num-lanes = <2>;
+	vpcie3v3-supply = <&vcc3v3_pcie_refclk>;
+	status = "okay";
+};
+
+&pinctrl {
+	pcie {
+		pcie30x2_rst: pcie30x2-rst {
+			rockchip,pins = <4 RK_PB4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+};

-- 
2.47.3


