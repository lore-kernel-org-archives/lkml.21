Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912515;
	b=zuh87aQPlBAC9RJVX9BipOryxz6ykndaZQ9qVQVDRWnLm8ZegQUmP9SgMYmngKpyAwLS
	 haa26WKLzYtYplSwnHRdOIzMe/aEIA9S7oNibyJKNFMwX1P+daZZfFLebe0QtIYxxxgnv
	 IL+woAnbabjHhIVwDBPYiujw47dk1777qTmept93I1Xorh1fvKBvTxyAqVH/3VM2Me6ZB
	 2hMNBngz9hwFDgEx7B2cuyJEEknTc+jpCVfG5odEy1FSzQOAnPozgBCpxl44k7Dm0WpkO
	 dclyNI2/FK6yW1d4Np96H5sgbmNdGeqRh3JnaSHAHoEXrUk5OT8q8xr2gL66c2PTLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
	b=qyNU/RuachW8OKbBf6E8qNmFUEYbCQc5J/vPbMeSoJk8QhKN6YDeiAHPSoJ1m+I9Ar++
	 vN6UXj7GDy0NDNQvn0IUxvLtw+5bMQQ3ixXYcn44SSSEa4kMCS2LjC4TXoZ5NfqxFy4B4
	 GhQ7vVS0czME/eo1kyBSdnPA8VWpU+b1M1KPnu/ueFpKscRdGL1Nf1CSO6RVXpe2rS/+O
	 CXXEt+Ffh3MPYmG2n5IboBao6Ev0+9U04iW4MAsUmZdaobwpwcDLwwbArZxf8b2FfD0L1
	 5g4zOzVvsFh5E0Nw0SHd/EsKfLRJgqgdYF3ox8HJenOCNFud+qpYiySozIeB+iow8tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E38btQUv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3997960A380B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3997960A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E38btQUv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso1747375e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912513; x=1797517313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=E38btQUv5mZNuv9bRfFR4P2cOM+C48NC5t3lQ8m9yK2AZ3g34mRmOhDR1vGxe9MdN6
         QvYFMkzJ7C7LJt7neNbDH7lXTiPErq/8EKZlUCq+l7rFNzrHp6+niYfQS56zIbOe6SxA
         Zea0SmuC7xslFSB36xxZwe3iw3NDhy/6Xj0OQZu0AWi6br45V4Gmrx1UK+ZUpJgkbQQt
         mVQAuoDfMmmzU+Fe38iiDJ36OSmvxD4e5jgcGtzVgZYO54x9T2Jx3EICi/wzL8idhmKa
         0Ikv8K5q2eIXruA6LF/iBjWoQb+2NUwwpYAeP2g4Io72s0oVPiu4zWjN8LW2yqn5G6fV
         FCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912513; x=1797517313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=TXgxlGme86v8LgfG/H6k3SCZ+uyF/RyzrUmYPHRInFzAPQLlyaGU43OR2JtExe2bnH
         TfXBdgovA4ht9RVzuhqtzR5HLrdWI0G8kLhiIgbWDZxVwPyDljMmy9zfn+OmOnJR35x1
         Q8O1JX9n5IiKnM/dm69Dxpjyn6PM4ccVpfvA+V1CxvWyDmoH5RWkWX47t1cTDUcXaLVZ
         uwMZtjRkNweDiRiOklqgEGM4HXXOy/kyIOBywmtvXA1bLE4GkSV/fWVFFfbLk/G034yB
         aBss/L/dlt70ClJuI7ut7sPRD5G54vaUq6nav1b2tRoT/B/2+fnW/hnff/PDtRI9aXMf
         9MoQ==
X-Forwarded-Encrypted: i=1; AL+hErFz5uRd53LiQGXsJf5oOu/LjpZPilQdEX41OA5TGgiQbBbgz+nVWLPCK6jZjWWBDWM1qbwsVVID4lursco=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gK/wsZDrPoPHZnk4OYHu5NR7e86VZDAME7Pn2q2u6B3RfaZV+
	b3zEWmKAszLKfZU6y9TIeEBArdb+z2PJqvzk4XtPrO05TWoBS8/Z50kH
X-Gm-Gg: AZFdTZeWg+QquVu7A4S+igK7bmwWNDK9RXONGdibWPgs3ceT3eR+wmHkIziWhbWoZjj
	h1bNtxyFf+CAmPoAH7ikVY1eZb7hAxpxas9fBn9GtnJ9QuLleZ+Yuj6YFJirUDYiKlipqbIXNcM
	njxL5pwoiD2DFb1Y7ZCVnGFSoEdUC2amRQiw/YFTrAMcv6Zfr+b7mauNeehkh8QkmHS5aiyk+sj
	ResAwQhBO7HfQU8JAbW/WQmr8+ztFjo4kDvFUDLKce3TCQELeAGKp8ZCNiMgYsGDVfJQcyU+BQT
	HtvzZ4tT8daWs/U0jE0QH3OBY58MSlSqoCoaLeNif47ntJReVIMRVDMRXrPPgbzz0UHc7ZOLSJx
	v9bPLzCVEqIOdCfRZmkTgaOaxr5H+OHtlHN7PGq0GnyGhKw69i6faYC0DGv9qdVAh0dwmNkhnkU
	IvcbcDieoxA8Mj7URQHtyXMbJRzTJT9TyxXH27oB64M8M84UqR9Zpu2UQ/XAslmem9PWumZM/Uq
	eQPJd0c0C9f6dduRWyI2PCkHdObCoyQy2Wove/K94V7BQ1IwfyBxr5T/DkDgk9lGmMyuGmFjSxL
	TRX3oFCxRtX1VfZo8n2aytPcY1oR/o67sIECR9mCUQJ7vwKey6DJaJL9fQYHPVIIPP56OvPgaP8
	U
X-Received: by 2002:a05:600c:3e0c:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bc0ed141aamr115134425e9.11.1796912513549;
        Thu, 10 Dec 2026 06:21:53 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:52 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:50 +0000
Subject: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=8134;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=MUbN6TsYNMzwTU43dtqhIt9vDN94ULaGUwfoRoPWYc0=;
 b=MIyTb6zolMVE47x7R9ogGx/6m6CatRf9OBuKTLWQ7d1XKnbqLckFSkI7xriueZLNRcchU0/OB
 R4G9Io7rpqPDaeq6EaLBrRAANVRgvAjxrsRQeLLFTXZVdb4X4rfJj8U
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the device tree for the Samsung Galaxy XR headset, which is based on
the Qualcomm Halliday SoC (SXR2250P).

Supported so far: the PMICs and their regulators, the power and volume
down keys, USB in high-speed peripheral mode and UFS storage.

The vendor firmware has separate device trees for rev22 and rev25.
They differ in hardware that is not described here yet: the display
panels, their supplies and the DMIC drive strength. So the two .dts
files only set the model and the compatible for now, and the rest is
in halliday-samsung-xrvst2.dtsi.

Tested on a headset with board id 24, which gets rev22. The rev25 one
is not tested on hardware.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |  13 ++
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |  13 ++
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     | 214 +++++++++++++++++++++
 4 files changed, 242 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..b6851fd4c0dd 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -27,6 +27,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-omnibook-ultra-kg0xxx.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev22.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev25.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830.dtb
 
 hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
new file mode 100644
index 000000000000..10d34ed9b264
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 22)";
+	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
new file mode 100644
index 000000000000..0d022c2ec125
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 25)";
+	compatible = "samsung,xrvst2-rev25", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
new file mode 100644
index 000000000000..cc225c78016d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+#define PMK8550VE_SID 5
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "halliday.dtsi"
+#include "pm7550.dtsi"
+#include "pm8550ve.dtsi"
+#include "pm8550vs.dtsi"
+#include "pmk8550.dtsi"
+
+/delete-node/ &adsp_mem;
+/delete-node/ &cdsp_mem;
+/delete-node/ &video_mem;
+
+/ {
+	chassis-type = "headset";
+
+	reserved-memory {
+		video_mem: video-region@87c00000 {
+			reg = <0x0 0x87c00000 0x0 0x700000>;
+			no-map;
+		};
+
+		adsp_mem: adsp-region@88300000 {
+			reg = <0x0 0x88300000 0x0 0x3400000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp-region@8b700000 {
+			reg = <0x0 0x8b700000 0x0 0xf00000>;
+			no-map;
+		};
+
+		sec_xbl_ramdump_mem: sec-xbl-ramdump-region@a7d00000 {
+			reg = <0x0 0xa7d00000 0x0 0x300000>;
+			no-map;
+		};
+
+		uh_heap_mem: uh-heap-region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x40000>;
+			no-map;
+		};
+
+		uh_guest_mem: uh-guest-region@b1000000 {
+			reg = <0x0 0xb1000000 0x0 0x1e00000>;
+			no-map;
+		};
+
+		splash_mem: splash-region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x7e90000>;
+			no-map;
+		};
+
+		sec_debug_pool_mem: sec-debug-pool-region@800100000 {
+			reg = <0x8 0x00100000 0x0 0xff000>;
+			no-map;
+		};
+
+		sec_debug_log_mem: sec-debug-log-region@8001ff000 {
+			reg = <0x8 0x001ff000 0x0 0x901000>;
+			no-map;
+		};
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm7550-rpmh-regulators";
+		qcom,pmic-id = "b";
+
+		vreg_l1b_0p912: ldo1 {
+			regulator-name = "vreg_l1b_0p912";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3b_1p2: ldo3 {
+			regulator-name = "vreg_l3b_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10b_1p8: ldo10 {
+			regulator-name = "vreg_l10b_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l13b_2p504: ldo13 {
+			regulator-name = "vreg_l13b_2p504";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l15b_3p072: ldo15 {
+			regulator-name = "vreg_l15b_3p072";
+			regulator-min-microvolt = <3072000>;
+			regulator-max-microvolt = <3072000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "c";
+
+		vreg_l2c_1p2: ldo2 {
+			regulator-name = "vreg_l2c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-2 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-3 {
+		compatible = "qcom,pm8550ve-rpmh-regulators";
+		qcom,pmic-id = "f";
+
+		vreg_l2f_0p88: ldo2 {
+			regulator-name = "vreg_l2f_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&gcc {
+	vdda-refgen-0p9-supply = <&vreg_l2f_0p88>;
+	vdda-refgen-1p2-supply = <&vreg_l2c_1p2>;
+};
+
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pon_pwrkey {
+	status = "okay";
+};
+
+&pon_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&sleep_clk {
+	clock-frequency = <32764>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 224 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l13b_2p504>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l3b_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l2f_0p88>;
+	vdda-pll-supply = <&vreg_l2c_1p2>;
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	qcom,select-utmi-as-pipe-clk;
+
+	status = "okay";
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l1d_0p88>;
+	vdda18-supply = <&vreg_l10b_1p8>;
+	vdda33-supply = <&vreg_l15b_3p072>;
+
+	status = "okay";
+};
+
+&xo_board {
+	clock-frequency = <76800000>;
+};

-- 
2.56.1

