Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588679;
	b=b+evtShW9GnuTI8DwcTFNM4VS7ZUvZ0vcW20sExUromvNxI2wpsV0e4bIGk4fTKrKPsg
	 Y7P9dOURmsEoV1GgHd+0PU1iYhD/dOpvYTAKIPd16A4TRlwi04Bfs5Zrbh5hWHHbzX8K6
	 7tAO8qN76PjdX3Qt6uzTLdS01JOAKR1zD73M5lb7+LJ2esH8KxoAO74b8uebQuDDzmdHd
	 VofZV8IRr4ecDQrTLiQCUOGyJbR8GYYi0MdUfq4P7eNDB+jrIuHoE1Cr3ssvx1lmM3fBQ
	 uuBct9SWXr8GpWMCk9J0mvWX/11mGn4/rKbA99nxReVAeBTVGKUsJ+1CkatLaYVQyug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	b=0+4+cUYe12c4jYLS+lfRIrXRhnYSwkM3MqA8hAnbEKsdYjiL1X3cmaXsn6uBNpgBksla
	 1sxAWI4b0bPiOX3ptlzTlxhuH9pShIbf2JWcnpY9IwnH/eTXWhJMBVfaG1ANkOxyksmGr
	 pTJiljH2Dyms4N/aU4Ckcxgg36i/CHbZN73h9Z2y2u7a2XaLxyX8jzJ3m4HFNfRuz8ilQ
	 QNBnXSkDnrWkG6pEnVTKSMqGnwa4oiKPoW1OF9huzEnC2RzP6Wk7GGZJcUosI256YlguF
	 wNRA4UTlEcpGUF3sOqh46moTb9TWHfoQvseP4m0B7OwOExcYWH9K3Vgjj/xPxQu6C6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=givKqam4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB04606A334;
	Sun,  6 Dec 2026 20:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=givKqam4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588679;
	b=TTqWaf9LYDRtdKC4QaeSE8hidVMlYpvqk696KBZ27F4veX77XTylEeAqmud6G6Ef5jzI
	 j9LbrudGnra9jjdkzJB1hCzRr4en2trdvUAH0S6cWIxm1+CADDRiMu7mBXPtNxJtf4l/U
	 ZioNQIyAF4Qf31lHdj2QIlxmXftSHkHcpxTM+SCxFuHnKg++u4a1HFe2NwgXthk1mXo9P
	 V7/eaNb7uwuHqv6u0MAKYNiPX6OIHgKOF7JWUSBcTtCvqo0TzEiDLPQhD0+n7heyrScNR
	 1V5xl9ZAuKWJKUYs7XZIr5lukiTN4WNNhrI45HP7htvMSEnATKm+XF43gZ+eDOJbojw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588679;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	b=mszRIqTBJhhoULx7MbtuPGDtf55R1RsYa2j/xgSISCvMErvTnDIKqItOchw9IhMJCKpa
	 v2QNyyHeczf9gNi3IjkgQ9L+lL+H66qZP+mVbTeuLNCoKA4nn35bf5v/CTD7uLLU898CM
	 SqutiFU0Ji/nWEXlmtldaPs9/7c1tU8n1gSgGlJG/q+pAPw3a3kEyhv+cyma50VtZmFOw
	 BuVIhRq5EYVpQm6pPvXP3k+Z1rXd5zroS8D/uuiOxtHfsUoewyKMnjK2XyxWrbbqx5WCR
	 KxHRM+Cn85zirQdHPAZd3kfXl8Ho1xEJ7sFIILBPfsZcxvEa6SJBA2GuWAPVwn2t1pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 724C71F0093B;
	Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588679;
	bh=vrjGl6huAkUoi6kpRBA6GihwH8SABHo8ML7qhwumytE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=givKqam4/hJW1tbUTSRDay4fxgsaKWUqkFmnz65vOsAB7HcEtdhMCzrLTCg/lJYud
	 /rZ4zZT0PHY1hyp8U9lEj4K3K4nBxqF9xOTGcH79bUphiiMdj4P9B4cQC6msENObCU
	 U72+EXjqBkUSCrnt+rZ9F+JCnnvnkseLWvhskY8fu/JnK81/tSgIKTcT7CxNokTgRa
	 1HCESseEcs6mCPF2JGveVyWNmvzALhS2Yxw0YL5l2lT0A4TitDvK1jIKHnxcuLwdsc
	 nT73+duNk7XlBkpJHwr31I+If0sNW5nCmsWRIJ1mzaiEGZa21PSzU9VV26PrdZ8fkX
	 ZhRMTtmFbr0AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00D045091B;
	Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Sun, 06 Dec 2026 21:24:15 +0100
Subject: [PATCH v4 3/3] arm64: dts: qcom: sm8250: add device tree for the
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
Message-Id: <20261206-sm8250-xiaomi-enuma-v4-3-1128494edd0e@dawidwrobel.com>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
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
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSLHmlxuBEtISvV+U7q2QWBu+fDjP7ubpljZJSv+UU8P
 ytg5p7FHaUsDGJcDLJiiix6aUF7rIJffn/34nc4zBxWJpAhDFycAjARnyyG/4mHqsx9Tcx2HfL4
 kJjKsnvyztNJT3/U3Snh6V5sfNfhzASGf2bb7O90zuh779BqxWTcUcaptUtw1mR+cRbJBS75P0X
 z2AE=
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


