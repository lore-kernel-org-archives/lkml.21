Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864109;
	b=nKqEKeGlXBmchaiF+SnYXf8o19hqJ8Ajuzq5+s7o1SJverZWk3KpJPLLaREfNluZTTNu
	 yrCSDMqETCcw/iG3UUFqautQl9i4cAEmknwF7xCgG4bl+q2WF0GMRilprWYsvsPA7UUxB
	 pllYVUWp2nu/IO6B1F2qP8475yjJkK/ioynazqw9AejeSuJxk/LFO0kaX7yPuNRUARSet
	 K5ssHIXncTRs5V4mjkkBh/g9+SBzdZCgDoVzPrNSOMRg+qhAZk+W8KeUdR6NJn/3jVnjA
	 DWeBI8EQEUI3KOSRfz+srt5IEC3BvziLVl4xArD4K2QOX4ED3rtcqgsWiSJfrp9fYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864109;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hh+KTCqvOEg+Z3HGQmDgHoKunts7mSlWF2j9JNV/1CY=;
	b=lWIq2XvpTRXppcMmPsDhwhWLuj8Qve+LgpB6EQ+liXErT9uQYxp5oKvt508Gb8PvW4vi
	 prf+W26X2suvXHPhkUo8QyrHeLU+lJxrgOwVqEBjbymFypBUl2vllMbiUMWHDUKJOkm5C
	 9QQJm+5uO3ZCg6rIOR9m1Ey3X0YuljS5cLTQXVgsnkv801GUeAmHkJpJxf/1oaay0u58S
	 ExbMrNxLdmkVwY2mZ17947so3LrGa2/0081fefYIMvcJ7mTlVykTGt+UKSzqITQB69sYB
	 ar0xYX52q5fKfCDQ5J61BM5jhy5dGcGmp5ae/UOZLW5o6kGIiPIbz/Ugq+uGEIUwjmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RDskAa+o;
	arc=none smtp.remote-ip=203.205.221.250
Received: from out203-205-221-250.mail.qq.com (out203-205-221-250.mail.qq.com [203.205.221.250])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22E5606A31F;
	Sat,  2 Jan 2027 04:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RDskAa+o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798864099; bh=Hh+KTCqvOEg+Z3HGQmDgHoKunts7mSlWF2j9JNV/1CY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RDskAa+oD60HOzhelYa6DhG5t3aZgd6CFNgkfJ8MEQm4NEHLMrsUfkQi3opQ9Ihyr
	 TJ0CDHOgrmcdstesVRYPPbU0LPu3mGmebux90Ig5/C2HNzyXyTs0Uvd72gWmDDF73d
	 HEFIfM0FjKF7Dodn0ZexmKgSB1a2Jcw03W3vQTno=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 702A2CA2; Sat, 02 Jan 2027 12:28:02 +0800
X-QQ-mid: xmsmtpt1798864097tqyzcce8h
Message-ID: <tencent_8BC5DF082AA729787B337CB6E0014304FF05@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+ALrUDh95qogUNNo01fHy1VEL8vu5q8fZr8Kp21smUS2Ll/dG00
	 XvttbD3jtp0AQ1blgm2eqmfxWUKwus9Gc7riC4nceFSSDlA8WjdaZGVWDoeAxO93ZUfsDgiU37v0
	 Z5CuveL9GJittAAS6j9NyyYWx7bb95EQoa1t7jj3nfQCzV85bBdB1+42AAmzri6dqHn5I0A5insf
	 HwgakaMcj7AEweSikSN1wiYT9hamw64XcnvEwBA00FhSeyf+5ABDpSWM99tuegD0j0m68Mg1lwb/
	 u2E66zhvIPk0mBq3SaQepATUMoVQJzuHetbgyLDi0k0H1OQ2f0b2JL6RQ+Q5xKc1fjRNdvLRf5gX
	 vkn1EVuZ8KrpmgNXGT8c1Cjsc96Q2Da2M/C08ThjLj0WCmpL8OIVzirqhJkioQfEmw5x9JnwKRYM
	 awWQSjz2vLCUPbN9xZfT3yWNHcasehqZSa3QrsVk2khW+EdK9EXPnzDfXOzM7Tfv+JaWuE5jQNZo
	 42Wm5JaPwPNQbFu+ZnYvR2vAmVEdc87cp+t+NrIZiPx8O4J0GHEPkjzpFN7uh76rok5w+ITyIn/W
	 lYmOO5XwX5bOhRe4NsZhws2PgH7vaNR0CkWJCXjLhwoCvwtBxaBvDrceARXfL492NSbBU7NNwKd5
	 55TaITuRudGa0FoANtdC13lxxPeIRKZWYvuD7UcgbZa/znRaMPLJC/gOmShqNJ2XJPZ8eM+RYorq
	 68r7Giql9MwgARDVMtwDtPB+skowfw8p3e6o03AUFrkGRdmu3gxSvONck9W9Qp6I/6pFJfQJ7fgP
	 JAOw9I9HOEdIWtYt1fCtCqCm6j2oP+/IU8cJkM2ekuGH5wDAmPhOJ4rPy6n/xYMQhY1CBoVyWHCJ
	 ClNEqT2kE2+D8m7g+UXRuQDT1p6lmWOMHti7TivepvFBzWSWZeAC4kvMMYd+7M2QwQj+ZZUGhb1/
	 cx6oe2gW1TL2FfcRmI/00RR1T/z/Ri11kYFtpK3NG/eep1js27PcAzm2NWaH6KVA9jI1tlvBhnaN
	 uqGUBUUaqA65eg8xrKAaRr2+XAEBWGywgSvZHfQa3YgHnwlakSjdM9qsPwC/Osww4RF4AOdSoZuA
	 rD+Netzh5hETwutjzMdhAArfWgaA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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
Subject: [PATCH 3/3] arm64: dts: rockchip: add support for the Firefly AIO-3399C
Date: Sat,  2 Jan 2027 12:27:55 +0800
X-OQ-MSGID: <20270102042755.113414-3-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102042755.113414-1-3168522529@qq.com>
References: <20270102042755.113414-1-3168522529@qq.com>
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

Tested: UART, eMMC (HS400), USB host, GMAC, audio (RT5640).
Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |  1 +
 .../boot/dts/rockchip/rk3399-firefly-aioc.dts | 77 +++++++++++++++++++
 2 files changed, 78 insertions(+)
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
index 0000000..d65bc3f
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly-aioc.dts
@@ -0,0 +1,77 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Device Tree for the Firefly AIO-3399C board.
+ */
+
+// rk3399-firefly-aioc.dts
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

