Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655122;
	b=Cb+AWBsj0/oXLIdFYBfCyugpAQm8eqMoXvS3EmdUT0lEhNRiC9c0aLXAeVRyCNbygUOh
	 Tq+1kj48YBhEq9e8hrwv6iAD+xsG7dNLz+Dy9q6+JbyIUselQZnMfSjjnhwnjH3MEjEFI
	 PaFr3kh30iNiKPOCoY5Sq0t3X66X28VOVc4Ijo/zAQrSyfDt5nn6vY6RtJJ3tf9LcqVxr
	 Ch7TRA0Cg4Lg7E4PDO66vdLzW7inrL2L1s5IGzu8nQiuPlD4T7dwPhiIlgIfCvOAg/H0r
	 PDEDdmHPuo8KZCa7t2GhAgEBZOgWl18MXzDzFc7uOnUDAXirDxYNmsP84Q0MScleGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
	b=I4sRp1v5BD98ICcqwoGYU0HYV4b9DbQbY9tbrSd5XzF+LQmj/fFlAXjGQr+7lRjmTf6Z
	 JAG3yIrqkqtBi7IjBXBszrzeSIrMmo6/wWU/DCxPC4PeNnb7rjUgABXqI3jHf4F0KVKkA
	 FLWboyJv1lLmc1NTDLOloQMPn+3tiU16WetTrMIGTan/RKAHFxCulzqHGVutuPWYdE4Ia
	 1Gu5OCc7Nomdrja3Mdcwgx9rlNhGS9BFcZNq2vdrY+Q9oThJRhZlYA+Gwl9UgAZmPwXh0
	 0GHicOXF9N1CLhS7cZ8pYn67eyw3Uu2ukWeXPJKamzt4IYJQFYMGsz73Ojz1QyGlmzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D413D606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D413D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2lCbn1623368
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=; b=SRhQOkh6cpZzw5Wx
	Jhz1PnkQoQS+AftI1sHTVSpwVzhrk6BU3rwfpcGKgJ6esmjRXYU+j590jua4NBHC
	AflFFTU8XzWMRd/0ZMtXhgF0aDJcyJxyUsIQNPwitJeUciSyXMS/y4WlmPtW23KH
	4WEv44LRR+ev38r/DtDm/2Vk6NI3ZTNtyAWaPCkFD0ZMHnymq6jzHz13XyfqsHME
	XLZKnaP5RtPyyxn9gPIlS9fv2MQuKjKXhB9CxBOoFBttlphIboOwBKWVpt4baTTw
	7Nk7GoEtpBMnD+KGcBomPq6auiskKErASXy7fz7MHuoCkE4208BJ4bwPMPd0Ki1A
	prUYwg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nrhda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c04a487203so2502329c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655120; x=1798259920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=Y1SomHgsDrGxaM2f7ycmAQeNLvA66QjPJjH1Oqst+Tae73nJjhyBRHxO1+dyaVzmDT
         avK9nht0Jyx4ysM0NJP7ibowATZS40Wnt3AkjSmRP+ylbxXPqGhZqwrm5SvAbL3ru/7+
         uwn5dBhP8iUuId4kkL5hZJBtw8Km9n4+BJnRQNbOR7UpP/69wZgmPS83Fv5E6J5aWMYe
         8eh2u9t5ENPesOBStwqWpQ4+rrze+XXsly1sjqy7P3bMVA1Qh4f/w0vbofICXfQb/XMS
         XyLphPu0D5Q6mEr6RiGZrKFjsftfgWvjCHVpAOVUgnmjI7HTWM6vE1mRoYbxTbUo5rXQ
         mH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655120; x=1798259920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=pmZXDGcVjhW0lLX+Mg1AW0TSaKcaJ6aauB65O2wETg4Gnu+L91rfHmTXMjPUFjc0+l
         0MBmEwyI7UGKSJm+K62fR9Cu0fO4cKcRM7CnpFyadlmYIgYEh+Pz5+IRQ/cmqpS5Txa4
         cVNFuP0V6h04uJkP8NXnkTzX0mi1Jux5E2n+cn9P9DwZw0th2JFOfaRsXn0xyS3iD/81
         zs1drF97oPq5fn8TsqPXLZx3rY3Q0GqSSaJtHyQkl7yHHyNO+LjhZH1TKZLahN12gwny
         rBZ0zeCXHNm4XvNfOnOnWTkEsLiqy/eesu1lw4eHH6mDMfKm7wlxr6H8WESPHgKXotRK
         jwBw==
X-Forwarded-Encrypted: i=1; AL+hErEc7w2N/VujewnTJZGxIC72lfSb3pNDYFSjMwVS7OJlvyBelLQeRtFsx92jlbxypFUSKJVvQG7vM4ZLK+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt8YWFaQ71TDMLmhpYBtdWyzFEd+qutiYJWiQphmzEFDl/3cQs
	lKIl2ij1iK0usdPx6AnkIrrcgOozOxRy51mQ2n9sDcguPvvCj/+CZXW3adbQRa0aPbY67QnJExq
	WeMcvLmHvdpqvjjjJbgKA4gEbvqIauo2Dbl+Q9ux8YtNy7ltpublIT8ls1wDuoENto4g=
X-Gm-Gg: AZFdTZeP6KMn1MwIBX5ii1TciP9UJq8udMdY+85p5orPueojroE2D1FlvGVvJppwNje
	FlAMN4utXhRHShEAy7tadrYZv8qzwpJEH6MzCbIqydRW+jBE+dZJ47S/q7+gGkEAppNE7QcxU2K
	DW/QnThq/KzKtQgWqHM0oigRJSOG8JuiFp0ob6aB91xE29GsBG3kZ/8W70SlCvjx3P6aQ7RN7kU
	lnmt9ptzo06jxIvqKhRQs1uuOvdBudB/bmkx5MdTuw8Sruc8hI2Co37wQ5EW4MJiuVZmBmGekG1
	bMcOlByF3St1IqkcVqvJjQECqmXLbZst5NDr1DI9cmv0MJlxcVd1EnKHW5ZVQvnqs95JG5uM45X
	nzdePZKJmdmvRoo1PQo3gslq6a6WpfQm3k2K287is0Ba+YrbAfoLrdMTlW8kq6uHxlCWUKdkcVA
	UXU2hCz6dd3N+GU8Pqa9QWG0JXMnIacPdTYdlB+6cPY3kNlBaQcMFV1IeDPPet8Lso59gIze3lE
	W7Iy1V0V2Js3Hj9
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143699eec.13.1797655119430;
        Fri, 18 Dec 2026 20:38:39 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143647eec.13.1797655118781;
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:12 +0530
Subject: [PATCH v10 02/12] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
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
Message-Id: <20261219-08-dts-v10-2-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b260a50 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=sBhH8NEu279NYU_71NoA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: x9X9EOEBxgsFmHwZvdudDJ03R4oswlDx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX8WLxq/+jJ6b6
 Ihy4OLjGQpAIrWbcbpzYY6LnQ1g93I0qRetJB+0RxdQeJF1ijYAZ7lC45GijBXgXzpM4qKp8AYq
 jrJYJG3zvtzaLbueswilp2EWSvCf1U3F9zC6bJ4kEwhQ69oyIdRHtU/965B68jh+XfwKFVgar4g
 6bURVfRcYlMWUjuPiJcQpbwG6OrZnC/YrJJ49EGzYkCuCokhXDkReQTNIzL2WO7cduI9QtUa/PE
 sHxvHFm2JCj5vXEYIMB6p42DkCv2hxHZulIjOr/jckZpD3D2z2JFJppPN/EYEl4F3eO0P2Bsbsu
 EauRjT/1Ba5vHsnLNm38TQqmLXLgKCn45VzxEw94K6L/OeHasGDGYqg7V9D7rCyRItnT8v/S/6w
 dwGlJPk4ccEZ/4Q+kWI6ExPj+qUNnuoRFbk38z6tIbO9nz8rScoLp85BnmPc90Er3bkUt0hu9sf
 px0KflyMqv/LZ9zfWxA==
X-Proofpoint-ORIG-GUID: x9X9EOEBxgsFmHwZvdudDJ03R4oswlDx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXx4g0Cz/uG1MR
 P16uyI7oG/y4CFNebbNaJEigK5UxhFGGYZGaujEkRRkZDw8wU+pjzG1XgRDyJEVDSwjq/69gTFS
 +C8B1vUkt8h0tvhY/7eBo7YeCjUiRVM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
share the GPIOs. The board has to be reworked to change from EMMC
to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
and include it in variant specific DTS file.

Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 231 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  86 +-------
 2 files changed, 235 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
new file mode 100644
index 000000000000..d8b6a8e412d7
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include "ipq5210.dtsi"
+
+/ {
+	aliases {
+		serial0 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial0";
+	};
+
+	vreg_misc_0p925: regulator-usb-0p925 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdd_core_usb";
+		regulator-min-microvolt = <925000>;
+		regulator-max-microvolt = <925000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_1p8: regulator-usb-1p8 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdda_1p8_usb";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_3p3: regulator-usb-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "usb_hs_vdda_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&pcie0 {
+	pinctrl-0 = <&pcie0_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie0_phy {
+	status = "okay";
+};
+
+&pcie0_port0 {
+	reset-gpios = <&tlmm 32 GPIO_ACTIVE_LOW>;
+};
+
+&pcie1 {
+	pinctrl-0 = <&pcie1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie1_phy {
+	status = "okay";
+};
+
+&pcie1_port0 {
+	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
+};
+
+&qpic_nand {
+	pinctrl-0 = <&qpic_snand_default_state>;
+	pinctrl-names = "default";
+
+	flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		nand-ecc-engine = <&qpic_nand>;
+		nand-ecc-strength = <4>;
+		nand-ecc-step-size = <512>;
+	};
+};
+
+&qusb_phy_0 {
+	vdd-supply = <&vreg_misc_0p925>;
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-dpdm-supply = <&vreg_misc_3p3>;
+
+	status = "okay";
+};
+
+/*
+ * The bootstrap pins for the board select the XO clock frequency that
+ * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
+ * enables the right dividers, to ensure the reference clock output
+ * from WiFi to the CMN PLL is 48 MHz.
+ */
+&ref_48mhz_clk {
+	clock-div = <1>;
+	clock-mult = <1>;
+};
+
+&sdhc {
+	max-frequency = <192000000>;
+	bus-width = <4>;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	pinctrl-0 = <&sdhc_default_state>;
+	pinctrl-names = "default";
+};
+
+&sleep_clk {
+	clock-frequency = <32000>;
+};
+
+&ssphy_0 {
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-supply = <&vreg_misc_0p925>;
+
+	status = "okay";
+};
+
+&tlmm {
+	pcie1_default_state: pcie1-default-state {
+		pins = "gpio29";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	pcie0_default_state: pcie0-default-state {
+		pins = "gpio32";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	qpic_snand_default_state: qpic-snand-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "qspi_data";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		cs-pins {
+			pins = "gpio4";
+			function = "qspi_cs_n";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		clock-pins {
+			pins = "gpio5";
+			function = "qspi_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	qup_uart1_default_state: qup-uart1-default-state {
+		pins = "gpio38", "gpio39";
+		function = "qup_se1";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	sdhc_default_state: sdhc-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "sdc_data";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		cmd-pins {
+			pins = "gpio4";
+			function = "sdc_cmd";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		clk-pins {
+			pins = "gpio5";
+			function = "sdc_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+};
+
+&uart1 {
+	pinctrl-0 = <&qup_uart1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&usb3 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+/*
+ * The frequency of xo_board is fixed to 24 MHz, which is routed
+ * from WiFi output clock 48 MHz divided by 2.
+ */
+&xo_board {
+	clock-div = <2>;
+	clock-mult = <1>;
+};
+
+&xo_clk {
+	clock-frequency = <48000000>;
+};
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
index 519307c6b61e..7e5d46776219 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
@@ -5,95 +5,17 @@
 
 /dts-v1/;
 
-#include "ipq5210.dtsi"
+#include "ipq5210-rdp504-common.dtsi"
 
 / {
-	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504";
+	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504 (eMMC)";
 	compatible = "qcom,ipq5210-rdp504", "qcom,ipq5210";
-
-	aliases {
-		serial0 = &uart1;
-	};
-
-	chosen {
-		stdout-path = "serial0";
-	};
 };
 
-/*
- * The bootstrap pins for the board select the XO clock frequency that
- * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
- * enables the right dividers, to ensure the reference clock output
- * from WiFi to the CMN PLL is 48 MHz.
- */
-&ref_48mhz_clk {
-	clock-div = <1>;
-	clock-mult = <1>;
+&qpic_bam {
+	status = "disabled";
 };
 
 &sdhc {
-	max-frequency = <192000000>;
-	bus-width = <4>;
-	mmc-ddr-1_8v;
-	mmc-hs200-1_8v;
-	pinctrl-0 = <&sdhc_default_state>;
-	pinctrl-names = "default";
-
 	status = "okay";
 };
-
-&sleep_clk {
-	clock-frequency = <32000>;
-};
-
-&tlmm {
-	qup_uart1_default_state: qup-uart1-default-state {
-		pins = "gpio38", "gpio39";
-		function = "qup_se1";
-		drive-strength = <6>;
-		bias-pull-down;
-	};
-
-	sdhc_default_state: sdhc-default-state {
-		clk-pins {
-			pins = "gpio5";
-			function = "sdc_clk";
-			drive-strength = <8>;
-			bias-disable;
-		};
-
-		cmd-pins {
-			pins = "gpio4";
-			function = "sdc_cmd";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-
-		data-pins {
-			pins = "gpio0", "gpio1", "gpio2", "gpio3";
-			function = "sdc_data";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-	};
-};
-
-&uart1 {
-	pinctrl-0 = <&qup_uart1_default_state>;
-	pinctrl-names = "default";
-
-	status = "okay";
-};
-
-/*
- * The frequency of xo_board is fixed to 24 MHz, which is routed
- * from WiFi output clock 48 MHz divided by 2.
- */
-&xo_board {
-	clock-div = <2>;
-	clock-mult = <1>;
-};
-
-&xo_clk {
-	clock-frequency = <48000000>;
-};

-- 
2.34.1

