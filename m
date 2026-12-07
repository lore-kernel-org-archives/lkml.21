Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653024;
	b=lCfhThu/415OLuxoHc1rCpDcve554iWybu2okdCBAYEjjNqH4RDssh9Olho4VXJBXv3u
	 ImivcbNSv5tL8jOaBdFPdDDAkj5BsDYdJW221Vk8g+RcaxsXDt2cekeCDz3VmMxJdRw3c
	 8u4tCA76PeAPVldxlsoLajVwHdpYute6sIOJVIY2NqDwdeo0VIFgkC3A5ifVdf9NHfLbz
	 TFbCes/8zYJgp6vipNQdbwKwyt40Yf82AMgWfKkMx4Za8rQmDw02UWb8tMP/rZjPcKh//
	 zxjiLMK091+g80crudKahWkF4FyRparn3AXWwfaagp0iGBQS38cSQ7KjQnk5BmEercw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653024;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	b=1Xcvu5b7JMSVmV//iCIRRcacen3KBOAj6RiDfp84XKDVNTLtxEk3knkKtaeres3R9ped
	 uO9ZiJ2Gf26H/MTXztOtGVNW2nHOS9s2UvX7ht3loTuCHvUb/hzMurlsmZVl5PwqAwwCm
	 bX3Dq8/mYxUORqcMoJ6Dw/+WLeGUYI5WVIl9Cy2G9hMTogMR2G/vktfAo28GxAP6KWxHx
	 eDsA9dhrmZflYZukQFTisjbZG/kvwXiAxeTnqnBBoqD4gfPM1H4rdbGz4t3//LS6Szsql
	 ho5ADyKydMbndYrepe0MuLydSmJc3ndNXoeeM6BWFdTAP+HvqNmctZFu5achNXY56TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/1vkzCj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FE4606A326;
	Mon,  7 Dec 2026 14:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/1vkzCj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653024;
	b=i7Zq8mF4m+WdZbHyJEyYElGTgtZlXQUdZuIYajp59GIAyKpvalE17nL6kt6AtH2aMopY
	 DFWzvMSWi/78ucLc0zkHlpmvCrb6iX6WnZ2ekW43vB0RJLz9P/MM6SCeccWaEInS8Dv1R
	 PV0ZpFlwfo4af5lcIHy2tyF9vFtEPMW9dit+2J7+y+AvkvORJdRpQRTKrM/05d3eAHFMe
	 F2DslhrIjtyQ+9hQeBhQ/dkNtReYcjAS/6O/OgG14J+1GNvWX0iSsY0u3R4n0q1cv2ngi
	 tGcHqUuQVjBkjRDjV9/5gLB4cAbBBdPOooWwPFOeHGTcAApqiPcfUpu9TCCBtCRfuWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653024;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	b=QhriDawsQUe31damu1gIj/FzpF2bUj3mqSjXpSkcPr93deZ9UJkNrSiUjOJoem1ySYDJ
	 5qhBr4aNJpozPxnqxvyk25qgvGGngOhkzozdE6xxPr7s5rhjJL1AwFL72OxMejWN9O6nJ
	 qss7PDO02jw+Iw2XoPdWLIg5zj2yHSSgEjxeaf7RL+gwxKfa9y0G41La34xxRxztYBfRB
	 neicWvbjDzILReBzpYWobSCb/RwG93YJhT7PjenXj7o2Dw2NNU4Cr0wCbPW/uue4hfaGq
	 +VXBe0AYmST+7aVzUvxaTyS1a2m4h+Do6FEVX3LFEakSOIKfuV22dw06sIf0aNpl2RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C2401F00A12;
	Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653024;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O/1vkzCjtltKd+cXFjNrjv5rWVpaahvsbKjQJdVo3sPt6Hz19TO4IPeX62dFfKbui
	 WpitMvm+Z2HDVtyomQFLRDxBjAvPEGlnanWaO541vb+/w6xirXXnRISI0UkMaffiDR
	 AaEemunN2xUN91Y8vXZPVybTn65BvpR9UambSFhOdRoPbAfx2EnSdxIIyY0eR89BMd
	 B4FLxNYKIa4ZNb9TaIYPAFymc/kS6lzejgvbTBDzsWAxAIkJzZyYJjPGEJmRIi1hGW
	 oUmHG70vr98sAF5XRkr3qSNu3tOh01+Ig7WoyIiZMiIdzvw3/f0rbDEwwtqhfMrJGV
	 R5S/mxS5FL0Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06FF550D72;
	Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 15:16:58 +0100
Subject: [PATCH v5 3/3] arm64: dts: qcom: sm8250: add device tree for the
 Xiaomi Mi Pad 5 Pro 5G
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
Message-Id: <20261207-sm8250-xiaomi-enuma-v5-3-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2931; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=4GtBcQF6Xqdh10lsWnb9QD8Acr7bt/LploCyhDCyBkg=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL7b/r2qk4fU1IL8cj708n99gvc/ZMlY+cvkJyqqPYM
 m1dn74VHaUsDGJcDLJiiix6aUF7rIJffn/34nc4zBxWJpAhDFycAjCRLQsZ/sqceBwQLudhHpI0
 3X5a1OZG85cHeA/xn5CbdrNre/iai1EM/yvkWu7o18q//Moze/5ngbnzVm3RMAwsK5nTbvROTNt
 tGycA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
Mi Pad 5 Pro. The board is otherwise the elish design, so describe it as
the common device tree plus its own board ID, panel compatible and WiFi
board data variant.

Unlike elish, this model shipped with a single display variant, so there
is one device tree rather than a per-panel pair.

The WiFi node in the common device tree gains a label, so this board can
override its calibration variant.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  1 +
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  2 +-
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts   | 27 ++++++++++++++++++++++
 3 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 9072da5c3848..ba0cb2ee58e4 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -477,6 +477,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-sony-xperia-edo-pdx203.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-sony-xperia-edo-pdx206.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-xiaomi-elish-boe.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-xiaomi-elish-csot.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-xiaomi-enuma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8250-xiaomi-pipa.dtb
 
 sm8350-hdk-display-card-dtbs	:= sm8350-hdk.dtb sm8350-hdk-display-card.dtbo
diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc82..77821fca8873 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -817,7 +817,7 @@ &pcie0_phy {
 };
 
 &pcieport0 {
-	wifi@0 {
+	wifi_0: wifi@0 {
 		compatible = "pci17cb,1101";
 		reg = <0x10000 0x0 0x0 0x0 0x0>;
 
diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts
new file mode 100644
index 000000000000..45bcc0438138
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2025-2026 Dawid Wróbel <me@dawidwrobel.com>
+ */
+
+/dts-v1/;
+
+#include "sm8250-xiaomi-elish-common.dtsi"
+
+/ {
+	model = "Xiaomi Mi Pad 5 Pro 5G";
+	compatible = "xiaomi,enuma", "xiaomi,elish", "qcom,sm8250";
+
+	/* Platform type differs from elish; msm-id is inherited unchanged. */
+	qcom,board-id = <0x2e 0>;
+};
+
+&display_panel {
+	compatible = "xiaomi,enuma-csot-nt36523", "xiaomi,elish-csot-nt36523",
+		     "novatek,nt36523";
+
+	status = "okay";
+};
+
+&wifi_0 {
+	qcom,calibration-variant = "Xiaomi_Pad_5Pro_5G";
+};

-- 
2.56.1


