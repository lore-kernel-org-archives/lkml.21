Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900088;
	b=AoW8249Cbpc7Wo3qu6chQ34sdzh18CWoh+6sRW29Y9Sx9IPLdQJm4B7I2lPeUsuCadxE
	 NlmJ++rAhLKWeS+F2HGNoM7GZVbP0TmTyK2svNfxVz7W35LFFUvMY2raIDeV6DJAKizBy
	 zsT+Luoij+1cdPuLlAlFRG2X6Few9SDGCn6Zmo8O8bLiOgsAcXG6l3C46fYo1JUvnDSUZ
	 Fzc3qeduVyKfXYuQSDyCgaOAtE7fGuspH2kEY37cpsQ5U4InKZWEDuZAz4xaW152ugAqY
	 lWINIOSblxmRLVADhjIj5VY8KLrtfkU2wPBmMTELzRs4fMhKfD987CyzjDMEilG0tPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
	b=TeEJXRdGUS14F/pNIeqAsyTVL3y84RBnhVX+qqO1pmES9/8NEoPI2oKtuVNV0sRuZa8b
	 uGFzaEzk2yCnsjGi5W9ZDtj2wyivA+SmmVwBDRAm6PqeXqjPGMd3mT1iFrPLIxdizkK4U
	 sh0k+6JK7tmRQvuj9zhr2oSDKfGAeViUnYJdyRbZ6RSWr2nKn8G14TSrLXK4NpquG75DD
	 m4SJdH4JX7gHRnt3Fx5sVxmZ4FVdiX3i6EsyNZT5PyCd2gztdpHqnygr/yp4tweCAYy0A
	 u/vlzeZVpvr67TF8Q7KUTGATaDn5CBfise12uDlwCuAvJKPlh9H61avRCgGHMTKj4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXiGCaKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYoFnrtZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AB6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXiGCaKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYoFnrtZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6nS3p2749072
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mt0pQONXVuk
	FGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=; b=TXiGCaKRFpHbdkY36WaWefybxtH
	+D2RXiYiBRXEF6ERF+hZY0vJrcfSWNTWTHlTq084IOtdHm0VQKiNHuIQUOJcXvUB
	hn0pHFnkSN/tfT/2gff1j9Z9cQcMtT/FqcqwKIP3iJ5UgjLYv4jTI2HZ/rQdhCRv
	/X0q3oUpD+0PY0xAJ5QrVuM6CET4S+FiyaoqCeBs44nv7y19HD4P/AIO2Ez6M3du
	9XWa1lLsxITe9y24WLmZVawA0ti+sYeCkGWDrncFDdP0tABMLKcdvzWvxX/1ZB//
	JMbu9TLX7W+T2fKCrvi/ltZ4ir74oFuE5U+6y7HOn88EQOt0/rrMSdMdOVA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbu0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so2273987a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900087; x=1797504887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
        b=VYoFnrtZT09iGHpwfG+aagezzWiUEW+k1ZBcYqQQbmvyP24Wq2aOj3+1hl8CZqlUpZ
         yy0lMSjlXiLOE3h0pI2eET34unE+oK751ch6b+XY51tiq9FCTcrzhUWcbz6OZJ7XpMOi
         viF1uTnQjAFe+L5DHFMEFb7N2RUa+ieNMQh8Mu6SKbHoNp64Q4xeZo19rhvKKcYGWar6
         RHxgVnaSvCLt6sIayR9CylatxOW19BIKdJ4oEh6fOPa79a1uRXygfWmubh45sRcVBZgp
         M4k1amh5WTsL3d+4VmfDx6gQ63LdmXBq/sTojH8yh0wJxKGOJff8HvrCcau3LborlEnK
         BMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900087; x=1797504887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
        b=SMmQzQbxmV0lBlDfsz4BlPYfnJjckpSsOWFEUeH4a1NCwtbviQnRP/ik8sVzmpAsQy
         gYEq8WDSXuTrcjpP7UfakoEHma2NK+0U3XTcHJpS2EFWWWRlsWBVrhU5RUPwynN9SLVL
         hStvqougqwyAmVYu1u3Olq07YGuimWBIQGa/aKGvYoQNbyyWu1ZeczZtRZnU1M+5uQS1
         tcZ3u04runPNbf7iQpZtoBxYih0KacfWA2us5I6VpV7EuSqEWnUCt19MZHJRxccZzFjj
         d46c5sFMH0OAdMAhKjfYUv5aM7Dbo/+pEdERyfSfdoN1RXYKlsUrLRqSCWULcENjNHgK
         3UdQ==
X-Forwarded-Encrypted: i=1; AL+hErFYKuTpzhhAu6w89uZBFpmI0ZURnXGDP5qcFCCSitwSRTX8ROKLGKL+NxbThYAJ4ki8AOvvtN3ON0UqXZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jae710RmJgx6hP1r9+SLBSWVEOexDp6ebm+8Jm45AiVLjwZH2
	79fd9eOHPN/d5K3CobNfc3OLYkcX0DIR+DHc41uwbooDw0EZsvkY3OYhUwBSHyPUBbrXjII6L23
	0jhqVeAXhHcie1N4gGu+aLg4eH+zfwkJ1ePGEfK86kABXYrqzH/hiqSUZDtBtYa7JcAo=
X-Gm-Gg: AZFdTZet54Tsb9WsRqGpvgeN6KGo95/3TfKl3JzR71O3ps1+V5TrIcqGt8uTyz1MrdV
	vzK6kfP70pbD5DRoJnGOFpA8wrpdQc8UWGmSKk8w6cV+g7YCZu0eCXwwwsZ2/wQV3DgognkzCTP
	wfklee+MY3WiGHsP5IZzsV5/eFZFqCwzgb8cEpoujFrF3vGsVDIivgMN4kZ9I84jkkPf8D02iOm
	EgLwZ+eGYp5S6ZMTIrLAOD5WgVJsguPMOS2ZPb9iACSV/QLvy0rmEi3rWKjdo3ihW+afeX2ejl5
	xGiIS+bBFBARX3KoMm3zD/3De196pHi+vYgKSw9sqBaEHm1/wXgkOFa0yV6KnRZT55e5RDI2ly7
	7yQVRcfmN4AIVJ7agl2LaItIauNf2bPkuxhNkWq4+lDeHmFwdYyL82xY003Wiw4Uq3z1b+pVsfp
	TkivHk6XhT
X-Received: by 2002:a05:6a20:d48c:b0:41b:ac60:59a0 with SMTP id adf61e73a8af0-41c5c7a319bmr6063388637.70.1796900087007;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
X-Received: by 2002:a05:6a20:d48c:b0:41b:ac60:59a0 with SMTP id adf61e73a8af0-41c5c7a319bmr6063375637.70.1796900086548;
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH V3 1/3] arm64: dts: qcom: lemans-evk: Move SD card support to overlay
Date: Thu, 10 Dec 2026 16:24:26 +0530
Message-Id: <20261210105428.1539374-2-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX9qrHDCzpkm7j
 1sCHAF9o/c05vZLx+taCRXYo8vb3t6PTacdWKq2UbxVRmPBzj8hpbYUrZv4TPLcZBf71rSzf1Rn
 AoBQyiR9XXlDtvDlHCGOTDFooKIraNI=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a84f7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nblfyQX-hUCxYkD8Lz0A:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: WS_Rz_RyxiETRi47xNL-VpF3Ky0P-JpO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX38/BpaGdUWrC
 XPyhYV2bdvR2wGhOwmNGc4rGznH+vspL1AAuz6MU8BJwDGNbhxz/Ja+pfwTwYxGCLC6uQlNa3VY
 MOfuVeflkpLIWN/m5nwuTA+bFYaHBcGA9lHkATuXX1yDqLAjhjNIfaWpXOCh64kmgMwh7HAidk6
 Fh+//DFhPEurY2LZJNg565V8AGK+ZFsZZL1a0THnGadTwXn31FDPC8OMfZdHHJs49WE0WFp3Vk2
 v2rrWYhJOsXl4q5xsPESk8EnPTkoPLrlt+LGAId/aTTuIUmgE25IbumfOHQJ5+JpRLOmn45vGYC
 4g6IB375gb5xFBfYT2CTXHkzp0ek1QQq7M22EVjnRPKAxqtHUEQ/l6dJ0tzfe9o8H8rLp+ZpYXc
 mTLYgkSmsYYDsTZPX0AEVlOXWH5TwDhYPJUE+jT130AZHWsEqygslc4tIo+v7Npw28/8yK9UxQQ
 mGgascsKv6ASjQEf2fQ==
X-Proofpoint-ORIG-GUID: WS_Rz_RyxiETRi47xNL-VpF3Ky0P-JpO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

The lemans EVK board supports either eMMC or SD-card, but only one can
be active at a time.

Move the SDHC node for SD card into a dedicated device tree overlay.
This decoupling allows the storage medium to be selected dynamically by
applying the appropriate overlay for either SD card or eMMC support.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime, in line with [1].

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/ [1]
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 +++
 .../boot/dts/qcom/lemans-evk-sd-card.dtso     | 25 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts       | 16 ------------
 3 files changed, 29 insertions(+), 16 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..5db3e55129bc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -73,6 +73,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
+lemans-evk-sd-card-dtbs := lemans-evk.dtb lemans-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtb
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtbo
+
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
 lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo
 
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso
new file mode 100644
index 000000000000..007ab6347349
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso
@@ -0,0 +1,25 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&sdhc {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc_default>, <&sd_cd>;
+	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 36 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18994..05a6e0c27538 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -962,22 +962,6 @@ &remoteproc_gpdsp1 {
 	status = "okay";
 };
 
-&sdhc {
-	vmmc-supply = <&vmmc_sdc>;
-	vqmmc-supply = <&vreg_sdc>;
-
-	pinctrl-0 = <&sdc_default>, <&sd_cd>;
-	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
-	pinctrl-names = "default", "sleep";
-
-	bus-width = <4>;
-	cd-gpios = <&tlmm 36 GPIO_ACTIVE_LOW>;
-	no-mmc;
-	no-sdio;
-
-	status = "okay";
-};
-
 &serdes0 {
 	vdda-0p9-supply = <&vreg_l4a>;
 	vdda-1p2-supply = <&vreg_l1c>;
-- 
2.34.1

