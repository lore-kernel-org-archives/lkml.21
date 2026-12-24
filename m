Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139056;
	b=q0pYKZU52F9Z7Te32PCj5FEmhDHm9UTO+DJ08+N9ZbT2yTsWpfMr5dzDL08yMUUxsK8V
	 B28nV2RBpAgDIACyJ3cpBnxWxxWEil1/mygy1iYfb8zNrN9DFrrrJ37nVOiY+oeKTu1b+
	 ZvzWU5FBpdtV0sJAqeWyY0EJ11n6JiVm+zShDohhR1TJFNbdPRVqq9RkzYByjeqdeEvUu
	 dWT+6sURa86ceiz2JF92SWqtUWAN+E4Q1VemNldV7JaIz88nHjg24f0x4GrHZ4H86G3+e
	 ijHuSAYT7BJynPPs8x698NVyMOlfmuf6n/hcaBGJAqQzAO5vtPNAjfwMzMbua2oCW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLcvcU+NGXBRyZ+KDmSmF8i3pCv5ZRyZNA2kpZ7tmwY=;
	b=lCzfxb1t5loVyTGAUu1Lmn5O9rdfoBSo3Y5pt15e2NPqI9pc9YMpS2tlklnVEgapBmHz
	 zd+IdkQk2Q/f6yJkyhdDQaKHzcJ4imhsJ7GJZT/rKZDTn2t6P8gUDxWCOWkuWGcoerSqC
	 jt6MWZc+MLBz8DTTnm4XYOWQDl8XwQtppoMQD6v5nwIEXs4uMXj5uuEhUoG+9LupA5skC
	 F8nvWzTlKTUaPaMdJI6QvTJ0F2JSucxhc7LX/gItW0Jyr19rYdt1TYKUnldygQzzW7oFH
	 El/J5MYgP+KhRHcYpTyqhlW7NiUPPf2/9jWtYZshgp2atX2AANwCuYRZJe53u8Att3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xVVu9OV/";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274A4606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVVu9OV/
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so3510858eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139055; x=1798743855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLcvcU+NGXBRyZ+KDmSmF8i3pCv5ZRyZNA2kpZ7tmwY=;
        b=xVVu9OV/rq/OLcI/gC1kEKJ8iGBw/V0/DodMK1JfdeF2/YVCb6eNMjh0teoRxKUYAV
         NK0CKsAUGaJetR6boOWh51uxKbTGZMWGiKM3KPRu3hScEk8f8DOv7tTXURQrWU412O5f
         1x6ZCyd+mpdQ3jkajQlhuOTfJMJ0iqMKKDL1a0I1J5SMkfM5AOXoQ7cIqesrvsUNXCO7
         hwxf6faHB84L+y6ESRx0SwCVwtK6fGHCPeb6WTRIEWWOeUhV23hPlGazImcBMO6nYRqE
         zntGW7GyuWdYiCT1lHZsVfo56ow6uq1TkyB5fwtjOtHRakRfFMRyyhjrzL/0NbBmcRAI
         8RJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139055; x=1798743855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLcvcU+NGXBRyZ+KDmSmF8i3pCv5ZRyZNA2kpZ7tmwY=;
        b=tNGDNa4eVSfmX2FA7FY96l2MU78NRWGeUCsE6L2Yyi33pH5PbpArrQnlgSYOoobnN7
         HYYdKaE+digT/MhN5KCW7aaqjxmMql+/TJG/w7d0Xms97jjI5dnK9sehwC1+h1RtEfvH
         aY4BMmbq7nsQAsoK54J8Bmi++6cZJ8/Lvqgn6/7QBdvn2ALKr0wgiyZwgIkvaqe4OY0W
         iAlmEqGnQILsxZicV1xWMFi2oWiMrpAAFYwxrRrV34RGTozYzmRHXul/uvfxyA2Y24tI
         VkhQrOzuRDhEyx4wvNJm4Kkj7ETB1OYOVGCvWtDODOjg+BCh8nWinv5zW0xkChuQQ+5a
         NETQ==
X-Forwarded-Encrypted: i=1; AL+hErF27eBh8/76Baja1jOfyPW9YxZp//dTX5G310Q7g0IwIL0IWNpDdQ5IejR5x7G2V+CcMvf6WdSED606RBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx1BTiSdag0ExuVfjr2dBuADBm83OMFTh1iGHgvdL0gA1PiMth
	XS9sBlf7KPY5xMUshX6EvwNCoND1xrBGQVkZDD9CfRI00Ucuvh9en5/Y
X-Gm-Gg: AZFdTZc+kS58MM8NoC++Ux54FmMFJD5WIyFXWNOed2FmENWEkhzJLmA+4mhhNV0EhmO
	MGkc1tNoWcQFhEwwg4+N+r9L42dk1WaviGqrKQhbXfGHvhZdlggCJCV4tLaGcYXEbtx3RFRWGpv
	SniPvCgqP/tNqlcOTS3xXO5RuAbKMrwRfmorNzRlD4dCssr/EpNnFlUuEcF/s98uq5iiIcoFb7D
	fSQ1lKuXIGQb/k89RVccWMIbqUeBV/IA9FQk4Siik70zTlJlU6KU530igXyagLtjXP6yjHTU8hB
	mgfymnP2r2RTGt7bUglzeHB7mGohHXwikqq+GgajQRp014UlSvyn8NKnkGSLXFfLKHcq++JSHlo
	qbSTt5CcGPKcCO2B/kV5TSlFZjRH7nXOHhgrYSq0EBAfpFuyd9y2YjmEJkoZ/uLoOAVOmUm1dtD
	Bjx32D8WmFBrRR+Sy6uFI70lql/Y8MBGXYN1+fXQxmL8yKwe02WUTwJVheGhxo7wNvRVEFvMOXT
	uRCq6qoFcsJozdF9YdHHDEm47btRDEEKq05S8F5UX9OmPml5hnBs5inPzsT1lUvXZV8/q31pXhE
	o9Z6qsq6bGw9bn62+0WL+5jOzqmr3mU4pKxVR9lXMFK46eMG1K4XcCXf+XVj7cq/TIn6Qm6vuQ=
	=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr14458016eec.32.1798139054999;
        Thu, 24 Dec 2026 11:04:14 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:14 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 2/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:36 +0000
Message-ID: <20261224190336.1439-3-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224190336.1439-1-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

Add minimal Device Tree support for the OnePlus Nord CE 5G (ebba),
based on the Qualcomm Snapdragon 750G (SM7225) SoC.

Supported in this initial submission:
- RPMH regulators (PM6350 + PM6150L), verified against stock live DT
- UFS storage controller and PHY (GPIO 156 UFS_RESET pad)
- USB Type-C / DWC3 controller and PHYs (PM7250B)
- PMK8350 RTC and PM6350 volume-down key
- WCN3990 Wi-Fi (ath10k_snoc) and modem remoteproc (rmtfs 0x280000)

Note on gpio-reserved-ranges:
Removing &tlmm { gpio-reserved-ranges = <13 4>, <45 2>, <56 2>; };
caused the device to hang/blank during boot in two separate
single-variable bare-metal tests on OxygenOS 13 F.64 firmware.

Intentionally omitted for future patches:
- Display panel (s6e3fc3 AMOLED cmd-mode panel driver not yet upstream)
- Battery charger / fuel gauge nodes (not yet in torvalds/linux
  pm7250b.dtsi)

Tool-assisted-content disclosure (per generated-content.rst):
- Drafted and iteratively audited with an AI coding assistant across an
  interactive bring-up session using the device's stock F.64 DT dump
  and sm7225-fairphone-fp4.dts as reference.
- Prompts covered DTS scaffolding, phandle/regulator verification,
  upstream schema cleanup, single-variable boot testing, and patch
  formatting.
- Validated locally with dt_binding_check, CHECK_DTBS=y, and
  checkpatch.pl --strict.
- Hardware-tested on OnePlus Nord CE 5G (EB2101, OxygenOS 13 F.64)
  booting Linux 7.4.0 (569b416e5): 8/8 CPUs, 7.4 GB RAM, UFS, USB NCM,
  WCN3990 Wi-Fi, modem remoteproc, Docker, and WireGuard verified live.

Signed-off-by: Bhushan B <sinofsovereignty@gmail.com>

---
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/sm7225-oneplus-ebba.dts     | 312 ++++++++++++++++++
 2 files changed, 313 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 616596156..824e465ec 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -459,6 +459,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7125-samsung-a72q.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7125-xiaomi-curtana.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7125-xiaomi-joyeuse.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7225-fairphone-fp4.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm7225-oneplus-ebba.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-csot.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-tianma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts b/arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts
new file mode 100644
index 000000000..6bbd6294c
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts
@@ -0,0 +1,312 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Bhushan B <sinofsovereignty@gmail.com>
+ */
+
+/dts-v1/;
+
+/* PM7250B is configured to use SID2/3 */
+#define PM7250B_SID 2
+#define PM7250B_SID1 3
+
+/* PMK8350 is configured to use SID6 */
+#define PMK8350_SID 6
+
+#include <dt-bindings/firmware/qcom,scm.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+#include <dt-bindings/usb/pd.h>
+#include "sm7225.dtsi"
+#include "pm6150l.dtsi"
+#include "pm6350.dtsi"
+#include "pm7250b.dtsi"
+#include "pmk8350.dtsi"
+
+/ {
+	model = "OnePlus Nord CE 5G";
+	compatible = "oneplus,ebba", "qcom,sm7225";
+	chassis-type = "handset";
+
+	reserved-memory {
+		rmtfs_mem: memory@efe01000 {
+			compatible = "qcom,rmtfs-mem";
+			reg = <0 0xefe01000 0 0x280000>;
+			no-map;
+			qcom,client-id = <1>;
+			qcom,vmid = <QCOM_SCM_VMID_MSS_MSA>;
+		};
+	};
+
+	vph_pwr: vph-pwr-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm6350-rpmh-regulators";
+		qcom,pmic-id = "a";
+
+		vdd-l2-l5-l7-supply = <&vreg_s2a>;
+		vdd-l3-l6-l8-l9-l10-supply = <&vreg_bob>;
+		vdd-l11-supply = <&vreg_s2a>;
+		vdd-l12-l14-supply = <&vreg_s2a>;
+		vdd-l15-l19-l22-supply = <&vreg_s8e>;
+		vdd-s2-supply = <&vph_pwr>;
+
+		vreg_s2a: smps2 {
+			regulator-name = "vreg_s2a";
+			regulator-min-microvolt = <1503000>;
+			regulator-max-microvolt = <2048000>;
+		};
+
+		vreg_l2a: ldo2 {
+			regulator-name = "vreg_l2a";
+			regulator-min-microvolt = <1503000>;
+			regulator-max-microvolt = <1980000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3a: ldo3 {
+			regulator-name = "vreg_l3a";
+			regulator-min-microvolt = <2700000>;
+			regulator-max-microvolt = <3300000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4a: ldo4 {
+			regulator-name = "vreg_l4a";
+			regulator-min-microvolt = <352000>;
+			regulator-max-microvolt = <801000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7a: ldo7 {
+			regulator-name = "vreg_l7a";
+			regulator-min-microvolt = <1620000>;
+			regulator-max-microvolt = <1980000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l12a: ldo12 {
+			regulator-name = "vreg_l12a";
+			regulator-min-microvolt = <1620000>;
+			regulator-max-microvolt = <1980000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l16a: ldo16 {
+			regulator-name = "vreg_l16a";
+			regulator-min-microvolt = <830000>;
+			regulator-max-microvolt = <921000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l18a: ldo18 {
+			regulator-name = "vreg_l18a";
+			regulator-min-microvolt = <788000>;
+			regulator-max-microvolt = <1049000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l22a: ldo22 {
+			regulator-name = "vreg_l22a";
+			regulator-min-microvolt = <1080000>;
+			regulator-max-microvolt = <1305000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm6150l-rpmh-regulators";
+		qcom,pmic-id = "e";
+
+		vdd-bob-supply = <&vph_pwr>;
+		vdd-l1-l8-supply = <&vreg_s2a>;
+		vdd-l2-l3-supply = <&vreg_s8e>;
+		vdd-l4-l5-l6-supply = <&vreg_bob>;
+		vdd-l7-l11-supply = <&vreg_bob>;
+		vdd-l9-l10-supply = <&vreg_bob>;
+		vdd-s8-supply = <&vph_pwr>;
+
+		vreg_s8e: smps8 {
+			regulator-name = "vreg_s8e";
+			regulator-min-microvolt = <313000>;
+			regulator-max-microvolt = <1395000>;
+		};
+
+		vreg_l2e: ldo2 {
+			regulator-name = "vreg_l2e";
+			regulator-min-microvolt = <1170000>;
+			regulator-max-microvolt = <1305000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7e: ldo7 {
+			regulator-name = "vreg_l7e";
+			regulator-min-microvolt = <2700000>;
+			regulator-max-microvolt = <3544000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10e: ldo10 {
+			regulator-name = "vreg_l10e";
+			regulator-min-microvolt = <3000000>;
+			regulator-max-microvolt = <3401000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l11e: ldo11 {
+			regulator-name = "vreg_l11e";
+			regulator-min-microvolt = <3000000>;
+			regulator-max-microvolt = <3401000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_bob: bob {
+			regulator-name = "vreg_bob";
+			regulator-min-microvolt = <1620000>;
+			regulator-max-microvolt = <5492000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
+			regulator-allow-bypass;
+		};
+	};
+};
+
+&mpss {
+	firmware-name = "qcom/sm7225/oneplus-ebba/modem.mbn";
+	status = "okay";
+};
+
+&pm6350_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+	status = "okay";
+};
+
+&pm7250b_typec {
+	vdd-pdphy-supply = <&vreg_l3a>;
+	status = "okay";
+
+	connector {
+		compatible = "usb-c-connector";
+		power-role = "dual";
+		data-role = "dual";
+		self-powered;
+
+		source-pdos = <PDO_FIXED(5000, 500,
+					 PDO_FIXED_DUAL_ROLE |
+					 PDO_FIXED_USB_COMM |
+					 PDO_FIXED_DATA_SWAP)>;
+
+		sink-pdos = <PDO_FIXED(5000, 2000,
+				       PDO_FIXED_DUAL_ROLE |
+				       PDO_FIXED_USB_COMM |
+				       PDO_FIXED_DATA_SWAP)>;
+
+		op-sink-microwatt = <2500000>;
+		vbus-supply = <&pm7250b_vbus>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				pm7250b_hs_in: endpoint {
+					remote-endpoint = <&usb_1_dwc3_hs_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				pm7250b_ss_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out>;
+				};
+			};
+		};
+	};
+};
+
+&pm7250b_vbus {
+	regulator-min-microamp = <500000>;
+	regulator-max-microamp = <1500000>;
+	status = "okay";
+};
+
+&pmk8350_pon {
+	status = "disabled";
+};
+
+&pmk8350_rtc {
+	status = "okay";
+};
+
+&pmk8350_vadc {
+	status = "disabled";
+};
+
+&tlmm {
+	/* Required on SM7225/ebba: omitting causes immediate hang/fault during boot */
+	gpio-reserved-ranges = <13 4>, <45 2>, <56 2>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 156 GPIO_ACTIVE_LOW>;
+	vcc-supply = <&vreg_l7e>;
+	vcc-max-microamp = <800000>;
+	vccq2-supply = <&vreg_l12a>;
+	vccq2-max-microamp = <800000>;
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l18a>;
+	vdda-pll-supply = <&vreg_l22a>;
+	status = "okay";
+};
+
+&usb_1 {
+	status = "okay";
+};
+
+&usb_1_dwc3 {
+	maximum-speed = "super-speed";
+	dr_mode = "otg";
+};
+
+&usb_1_dwc3_hs_out {
+	remote-endpoint = <&pm7250b_hs_in>;
+};
+
+&usb_1_hsphy {
+	vdd-supply = <&vreg_l18a>;
+	vdda-pll-supply = <&vreg_l2a>;
+	vdda-phy-dpdm-supply = <&vreg_l3a>;
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	vdda-phy-supply = <&vreg_l22a>;
+	vdda-pll-supply = <&vreg_l16a>;
+	status = "okay";
+};
+
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pm7250b_ss_in>;
+};
+
+&wifi {
+	vdd-0.8-cx-mx-supply = <&vreg_l4a>;
+	vdd-1.8-xo-supply = <&vreg_l7a>;
+	vdd-1.3-rfa-supply = <&vreg_l2e>;
+	vdd-3.3-ch0-supply = <&vreg_l10e>;
+	vdd-3.3-ch1-supply = <&vreg_l11e>;
+	status = "okay";
+};
-- 
2.53.0

