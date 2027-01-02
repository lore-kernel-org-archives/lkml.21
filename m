Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889541;
	b=wQrUbG6GIi8uHRnwfYASEUiTTjqbHVjQC0g0mt8220VfM5xT1gOPKauRKNRvBkArcj8S
	 R4Tr3cik1aYaqx7JV83tGTt5FHaodiLdT0m9XzfjYLRAaEpHKOUliQMGx7D2NnBZc0uAY
	 TFdgvi7JTBFCZXXvlcFxKSSI/UJ8RhDQCGn696ARgp9QAeqqgKvlu+7FBUT7iIcD4Hm4D
	 4uOvLpywWDqFw1c8c6NR/oA20aQ1b0EIARskdggMkMiMPNYpTotJPJLZ6sT1kBGnGUviN
	 hD2WMrnbIOIJVP2SodP0GywprVsyF7vjRtA3Dn1fTpg3YvYLWD4w2X6W5IVSNArjxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889541;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pCSLQqRGo5CUMruN3j3Vmn9ajVxHTw//T7GBMBTcFMs=;
	b=tdN5rSdXurvbGLsJFEleSX9BUXQ0lcCMLDqxVUyvcVunfVmnL5zvXub0Jd9U34+Ev8Wf
	 sQp51MlfPh5Apsto0OJ2FilSV+GRFcs/+7zhkd/ybdNfIad9x6z5plUSml09EKcdI7kgH
	 7/+7fklzoD6JNqsgGf4XYGD6BkczC72hhKVJaHLVc7XqHbSdRfGW433ZrxMY4rqXKuKkG
	 vswAH01ob5fb0NH103EmsI+n51/3viF5eAChs5GT4k7ctMmSAbBH3Y3ICUxwpxh8dT1Cp
	 mRzQvbGS5c+3Xf8G8SU/3C1eg5SqL/1dK5Mgt3hOqV5tVkPsxzXkKOJWHtFq3zPH6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ozfmxs1Y;
	arc=none smtp.remote-ip=203.205.221.250
Received: from out203-205-221-250.mail.qq.com (out203-205-221-250.mail.qq.com [203.205.221.250])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12971606A687;
	Sat,  2 Jan 2027 11:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12971606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ozfmxs1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798889537; bh=pCSLQqRGo5CUMruN3j3Vmn9ajVxHTw//T7GBMBTcFMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ozfmxs1YkbIQMOj+ryFXwem/QnogihbSkuBU4qkrVDZFHaBj1UbMGCQID4i49IjEl
	 S2oro1OYdN8Clb6BvMPr3j+XXD2VjHa5KzGMptukXK6isgs7wkIp163KLGy5IYy/Yy
	 hBTbDV3Dg1eW0IH9rRYvDGHWT22IEnHqfxNjGHng=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 80523A75; Sat, 02 Jan 2027 19:32:05 +0800
X-QQ-mid: xmsmtpt1798889535t9s0kxnc4
Message-ID: <tencent_80C1B09BEAB3C90F6422782FAF4693394E08@qq.com>
X-QQ-XMAILINFO: NmJmobg+FomVMkTsZGk/NJx3AzAbJHAXcdyGSeaJ4LljTFzi2TvBbVNSo+eykZ
	 pxTwjFwtkd04KS7MUp3kd6zXyRDxyr9/bsoYdhYWMQRHjd4vxoMpS4rSvxaiXQdaGJk2z0HEuT16
	 EBoOLxzfDAvpS92Uhik4VfmMJJZPxW5Fly9Yyt5v0li8nqrJA0lEm4SEORKYZItxwxj1vOJJchc7
	 ysOopH41q4VSf0RkFQNdKvNeBeg7zx/wb4xjfqUccMh7vbUW24ZHTNHv+zRkJPnWj4635nmoL8t5
	 +SQhNmrXxzldmH67Zc6J83epm6De6xWufRjR7DIJBCmk5p4WDP/kYlxZXxbf61hgu0sir8mj0914
	 eVVFjzgiGOOesOv2TOEug6CwaEBfYfRqjZq+4ranLvfm770wXee37/yQH6eEZnZWyb4qoMsLfsG5
	 aXKPr4VGOSmlJMR750KE/efxqrimHhoGT7Sk4Qu2oBgBHIAL1XhZjrXGWGabqdZwEJSU6nuoR2G7
	 F8dFvPz4u+KWMXTCs74JqP379bk4VglptQERij2hwd/WfNsX9w9fEWUiLW2lrGY05BkqcyQafIoJ
	 QkIDUr+CwTAtU0V3O/u+Ay+3XGWcf0JKMbl7D9bfLyamHv6eEibAdZyghms2w1aoyeGvNTar+5Bp
	 /M/jwLQOFZyFmPsn2rRrqXWWiJrtsz1UwVeulGT45SwUQCn9P6ce6A1yRrbs7yATGBeKMSkrW3W2
	 rLLF6D74HuEAiwKxShaWJMo1Uh12KvbeyHXO3bCI1Zn1j6yQSITigp9NuMVIrtubY0z5IofAJJcS
	 7LwJZ/1Z5BwlYb91fAiGGmq8dqGSOJPrm6wnF4/acouarwao7EfmMqXz0UZ99hshcyo8p/KHSkr6
	 GBAeCSYm4JoMGqo663YJoogUYWWXlToKnZbhQFtvJniM+pRx8jrm8eiF/0LqZgtemJTByKlnP0Mq
	 8zTVZnxMTljfZXfG5LTNIfKsGTxpBZsaSXK6d1hBOjlp110r+aZOOaYC2sRlv2k8o5pQVe3WHJh3
	 htHTGSYwlFtoA5FQZzqh5wQ/GXf5ilIBJivs4AyivGGriKfrvQMZG7ehH+4hV1MG4zY6rbWFxDen
	 /DjuVUFquX/5MwSed4KVanZzczldtqqHw1FHKX/VcTSPd2AsM2VLP9eJcTaRXV1Q4utN7wn8P332
	 gz1yvXRsMJ00e3cU59c+x7GXBI
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH v2 3/3] arm64: dts: rockchip: add support for the Firefly AIO-3399C
Date: Sat,  2 Jan 2027 19:31:24 +0800
X-OQ-MSGID: <20270102113124.114108-3-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102113124.114108-1-3168522529@qq.com>
References: <20270102113124.114108-1-3168522529@qq.com>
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

Add a device tree for the Firefly AIO-3399C board, an RK3399 based
board from Firefly.

The board is largely compatible with the Firefly-RK3399 and reuses
rk3399-firefly.dtsi. Compared to that, the AIO-3399C needs:

  - a fixed regulator for the USB hub enable (GPIO1_A0) and the USB
    host supply on GPIO4_D5, with the hub power pins driven high;
  - the suspend voltage selector of vdd_cpu_b set;
  - i2c7 enabled at 400 kHz for the external connector;
  - GPIO1_C6 (hp-con) hogged high, which is required for the analog
    audio path on this board.

The UART, eMMC (HS400), USB host, GMAC and audio (RT5640) were tested.
Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |  1 +
 .../boot/dts/rockchip/rk3399-firefly-aioc.dts | 76 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 0942307..6e041fc 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -154,3 +154,4 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-nanopi-r6c.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-rock-5a.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-odroid-m2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588s-orangepi-5.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-firefly-aioc.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts
new file mode 100644
index 0000000..f6d4e21
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Device Tree for the Firefly AIO-3399C board.
+ */
+
+
+/dts-v1/;
+#include "rk3399-firefly.dtsi"
+
+/ {
+	model = "Firefly AIO-3399C";
+	compatible = "firefly,aio-3399c", "rockchip,rk3399";
+
+	vcc5v0-hub-en {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PA0 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&usb30_hub_en>;
+		regulator-always-on;
+		regulator-name = "vcc5v0_HUB_EN";
+	};
+
+};
+
+&io_domains {
+	bt656-supply = <&vcc_3v0>;
+};
+
+&vdd_cpu_b {
+	fcs,suspend-voltage-selector = <1>;
+};
+
+&usbdrd_dwc3_0 {
+	dr_mode = "host";
+};
+
+&vcc5v0_host {
+	gpio = <&gpio4 RK_PD5 GPIO_ACTIVE_HIGH>;
+};
+
+&vcc5v0_host_en {
+	rockchip,pins = <4 RK_PD5 RK_FUNC_GPIO &pcfg_pull_none>;
+};
+
+&i2c7 {
+	status = "okay";
+	clock-frequency = <400000>;
+};
+
+&pinctrl {
+	pinctrl-names = "default";
+	pinctrl-0 = <&host_hub_vcc>;
+
+	host-hub-vcc {
+		host_hub_vcc: host-hub-vcc {
+			rockchip,pins = <1 RK_PC7 RK_FUNC_GPIO &pcfg_output_high>,
+					<2 RK_PA4 RK_FUNC_GPIO &pcfg_output_high>;
+		};
+	};
+
+	usb3 {
+		usb30_hub_en: usb30-hub-en {
+			rockchip,pins = <1 RK_PA0 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+};
+
+&gpio1 {
+	hp-con-hog {
+		gpio-hog;
+		gpios = <RK_PC6 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "hp-con";
+	};
+};
-- 
2.43.0

