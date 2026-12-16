Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420256;
	b=JutQvFqrH4Q/RuVRYRVAIxNq1/w7+qvCKgfGNMrCWIxXfQ+97++hdGyjXEpMjC0QdKgi
	 5p4RjXO4r0QcuinSMazthrpzoVdLpx+U4HFt8tGqqYwI2wiGOKQn3NwilGzN3J38DtswQ
	 5ryUlbeSjwXuTkEem1cSd7uKvzX12B49bKqyfGk51oa/hV7t10ataChaH4+kykjGoAAK4
	 3AcMATmtxE6Rtme7eyxtzrT4dv92QyH2O/hQ0Tqpj8TGe9K8qslQrOU1lo9CjtwB+A5/h
	 1E+j2NB8gIe7o2XhJvmnf+KeXkeWERryiso4WKsQ75SMP87gqU8+T5g3VDyRAmtKQ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A08Mi4rArUCO530L1aY1jm+SxqWQP/Iqf79sRPtZdpw=;
	b=krmL88dygtS9F/k0uChLBMRkoOpK+zAXentSrZXW6+URYv93k4SVlZLKMuDT5wn/g4jW
	 NQw4AXqYRe0uWLLDa/0TAYsU8MIvoSketvS5ZwgYQNzedCxqNprDGCPqHAsqSRddAOzDQ
	 +DmG5JoXopbs1qAMayGv1QCrPDWITevk6x8hRGeSag36M3q7IAMSDwnTmxiquAhdTsJ9C
	 iOaP5ElJegMr/HF1xZ0qz3rBnHCOsdkm1RFcpnhD2ScWxm5DmkiVLAgWAVOCIa4a8C4MB
	 9V2c8Oi4pPsskE898pTtmI/nVQrxu5jfHHLer3nwq7VlmRcK4hATrSJQKbMK2i+tMbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQkaScJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE547606A6A8;
	Wed, 16 Dec 2026 11:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQkaScJp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420256;
	b=oxnN+eXnqGPDQ04mwDO1XlWzHq0sQIP8U4JNZAnFqGSOoiRkvKiTZt4L3DQNA3zsTsEZ
	 4hxZDLHwBw/NBmNgu8F1rvcx+PRTsdEit5WuKjGA8vIumlc4ZxmNAC/EGw/mD5hLWs1au
	 l8wsNRylE4b57oj2IN/VAHOodgMWMKhA/MOQuBMRAr6hanFYC/0IcNfXEs18kSvTFkHen
	 kMyDhsHK5cuj1ND+gxelyivCWL7EaD/k0gar0XlIrk1lefK4+Eq1fVTJuwt6YOVZ3cTeE
	 b8Ldbr2kNiWSCmxVFdq6rr2Xzpw8ttEELT1anxF5Rq+jyhGrkSAyOSoqgI3l4XJPMSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A08Mi4rArUCO530L1aY1jm+SxqWQP/Iqf79sRPtZdpw=;
	b=WZakaatlGOcSF+dZNdLlrGXMQW/+jZlSn8FW2nYW63S3Jrl4beJZXWYuLC+b0Eetcv9B
	 1Mx1c42yHjsArKnAJqpGt4lEcPxb7GcIhRY4XlTf3n3ROaufdHurM4+pHRgh0IEdAk0gE
	 Ii9uZI4rM9GP3j9I0+Vf5QBL67LdIEokEN8fFJXHGAqXt4ZlPbJO3Ryt9yIhhMKxi5Ik6
	 bnOD+6JyvjF1LuYIgXzIShluCCCWVKcX2V570d03Od4tGKAtbB11GNZq9ik+0AQ9M6dMU
	 2eGHxSZSV0MJ7T86URR7FpBB7piZKUzXCfYMegLF1tLQ7HMeqxK4jtlpZ+hZg+aTozA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 057B61F01566;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420256;
	bh=A08Mi4rArUCO530L1aY1jm+SxqWQP/Iqf79sRPtZdpw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZQkaScJp08M+1Bfjo7qevJwROAJ2HaQj1UJtgbyTg2zjEpczoHjgyaueDKofEsgFN
	 aHd+2u5dFlOEDti6SWxjIxAu+EJhXeaG2an7itUyibV3ibcsFAO28pVSzKmiUq/vXK
	 1wmDdqFWrJvJqn/GTgEDPOE6cQbxd3dF41Ba+FZIpZIg2vH/04s/H0hk9+4YE8gGYL
	 h+othWCt28nmlVn9Fwcm7RbrhS6Pvr5ksEyUoJqAVWTXulQdSrXk/7i+y3S0t0mhCQ
	 bZFK904OKb3jWIN0dYsOM2CghcJAQCLt5ShpRbuQX1SvTWScHCI5rIatHwgVNPNQcA
	 yuXa7zoWqUzLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80FB254657;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:48 +0100
Subject: [PATCH v2 3/7] arm64: dts: qcom: Add Purwa IdeaCentre Mini 01Q8X10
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=2808;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=kq2K02IbxBcfuopCPCnZ1ry5ew7omNcQc7Lqfd3jRUw=;
 b=TLz64TYP3hGW+IVK1Nhy99JCoeGNWyObgIwC1v4NAdJxEJMOq9Ih4JCy1O/FVfRkKNGjXrfiq
 l8pFYpsJuPaAoEUAuqilcBBmkm6GBX6kE0khebn8lCtHr6NEQi1AVD2
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Add the Purwa SKU of the Lenovo IdeaCentre Mini 01Q8X10. The chassis is
described by the common x1-lenovo-ideacentre-mini-01q8x10.dtsi; this
file supplies the Purwa SoC include, firmware paths, and removes the
PMC8380_6 nodes (including its thermal zone and die temperature ADC
channel) that are absent on this board.

Also build the EL2 variant of the DTB, as is done for the Purwa IoT EVK.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  5 +++
 .../qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts  | 45 ++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea..5451d4f00c96d 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -218,6 +218,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk-edp.dtb
 purwa-iot-evk-el2-dtbs	:= purwa-iot-evk.dtb x1-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk-el2.dtb
+
+purwa-lenovo-ideacentre-mini-01q8x10-el2-dtbs	:= purwa-lenovo-ideacentre-mini-01q8x10.dtb x1-el2.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= purwa-lenovo-ideacentre-mini-01q8x10.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= purwa-lenovo-ideacentre-mini-01q8x10-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcm6490-fairphone-fp5.dtb
 
 dtb-$(CONFIG_ARCH_QCOM)	+= qcm6490-idp.dtb
diff --git a/arch/arm64/boot/dts/qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts b/arch/arm64/boot/dts/qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts
new file mode 100644
index 0000000000000..36c7b2d2cea95
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * Copyright (c) Jens Glathe, 2026
+ */
+
+/dts-v1/;
+
+#include "purwa.dtsi"
+#include "x1-lenovo-ideacentre-mini-01q8x10.dtsi"
+
+/delete-node/ &pmc8380_6;
+/delete-node/ &pmc8380_6_thermal;
+/delete-node/ &pmc8380_6_die_temp;
+
+/ {
+	model = "Lenovo IdeaCentre Mini 01Q8X10 (Purwa)";
+	compatible = "lenovo,purwa-ideacentre-mini-01q8x10",
+		     "lenovo,ideacentre-mini-01q8x10",
+		     "qcom,x1p42100";
+};
+
+&iris {
+	firmware-name = "qcom/x1p42100/LENOVO/91B6/qcvss8380_pa.mbn";
+
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/x1p42100/LENOVO/91B6/qcdxkmsucpurwa.mbn";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/x1p42100/LENOVO/91B6/qcadsp8380.mbn",
+			"qcom/x1p42100/LENOVO/91B6/adsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/x1p42100/LENOVO/91B6/qccdsp8380.mbn",
+			"qcom/x1p42100/LENOVO/91B6/cdsp_dtbs.elf";
+
+	status = "okay";
+};

-- 
2.53.0


