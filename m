Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329246;
	b=m0epSrV08AHD2hAsb094T5OgVChv6h4ANgFCV8nuCeO5b8kSJqLj7SpEZjP9nDdX1aUM
	 sASp/W3e416gADYfufMHpTMbb5Mskl+avL2uc9mUYxk7DR1M9thmr3eDDIluRCuMZxjw5
	 k4IOtKvBhM+8YYDxnisYA0QH1y5geuaJlIt0DQVgK+3ubvBCx5nxj+wVbITdMKy7sbVFF
	 DIGZfBXEV84TJT7g8no1bcSDvOdmdtahtEQsCIy/bbEt8hd+SS5XFDx0wmP7nAPdTP1kf
	 mY9Iz7B4b5nQPBT3r9YWZ/vvTXD8MGvYX5MbvmlfN5vltDApdn5Y7RpUnE9k7whIZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
	b=AJhKHqDvzpJehAE3gsiJpUWuqg8ppiXpoGCflW6mFvB6/kr4ELA0oKZuK+9G+2BgqwqV
	 yd2WDQBgsi6CwFnAjo0YZ3H/7A0Z1doGPv2qLkL09E3IOrK+RKiRUEanPBcpQ5PZb98sJ
	 uojKRNqEmcGruRY0+YQ0seie4Blys0GIpG8BQBmMs6OQ/OXrYsbAMfLR+vBGzZVGcfY4q
	 AHNjAhcAZonQomLsxPURR5uvnByElE0sqVKQqaJnBv5o1P8R1Qk0neZ8lxl9jMQEufqPx
	 ycSgwBwBA+2fLatXBqakClGpY97cizrepHdWd98AmRFBYFb3JrcSzZcy8EteFienOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3784606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3784606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3itSn70;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8VgpVz9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF94U5v2763124
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=; b=e3itSn70gpyznAmM
	d4u7EJ+aJtn1hKRLgum7sCo4oeI4DKkSSCFL4yhQ41j3LKhU9d7ARjAR5HRu1z50
	a/XyLmsoXu4UZZPnOTrXKVkf40iBAJ/KAy5hncQFWXVgd0ESz0KaCX53HBdE7biY
	TwcETeTow3UXp5zJFPgyR+UgQdv7x3Tu3QKCTZMABhaxqoFrFKz6fpByOupGTTXj
	zzsTSvfRqG04UgbWgjK0eCyJs7a+h9ULbsVCqhD+JNHYuD9zmijgXTXjsmm1aANJ
	vlngUG7YeTZWA2MtC4l1f7XvwCiIQGZDLlEVuNUdtf0iS4I7pl5jQPF4NR39c/Rj
	tXO5hQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saq94-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:24 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92422c9f7fdso5420946d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329244; x=1797934044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=g8VgpVz9lptRU0mi4qYsZ+aTisKZYPScosKNUZCQQKQVXvMdeBv7sqQkhev1d4t+R8
         sEqb7UFsaw+lgk+lWI5OX93hCaIstMuPltskmkukWkL2IfOuMvFjKLVMKs1KBz5DRgnl
         crJfFkHwrPlWRmbdJQJlaJPseY3gLCpUa9NZ2gGE5wSl2vOI2McJWc8dV/iFjGDs09YB
         kXCXAiZsGscIuzsBqgqngt43Lcu2yHh75Oa5+bRKxHdu1LtlwckfNng0DbXZTSH9nprO
         1YJ52EVmSYbTPPmhXRXp0i5h0ejRl+Ltu4TaOMLbiUfeXf0qKGjEC+B2qGQwau+SJmxW
         jdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329244; x=1797934044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+a/AQZ435r6vAIVxZ0niZCr5qVLfaGChAQw1Gc+x1s=;
        b=MXr1TyAsKZJydd8KBCRMF83ULlN+CBUekLpo7pz9ys58lRF2pGQrp4FSE1DRXn2uBM
         hDaQeztyBAuF3p7rKh6t0zlzVf9SIDKas18XtUv2jHvD3qunKJBlP4edgcIvWAx0hzTh
         n83wbqokduxkhcdZtSFLy3FesEkj/dBZ0VTT0PnKKrv2Yz1/KtNToN1Q+UC9w5fE9zbR
         letk14Ruk0JmvXYgfkjaU6GCDI/k9WFou2VAqy7Yb4ym4kQZwo2Qx0CN42kO8WmjBrm4
         iK7gpmL4OPrI/YWFH3rwn4BfSWp4Oc7KuSCjzvt944UxSeCg9syFJalpxIdk0Y4irnTy
         aAwQ==
X-Forwarded-Encrypted: i=1; AL+hErHz/nINiQsXkX2OoG+20VJJsOeWzGIR56YyRjtr7AqVIT2jaB2QPj4JP5bff9q8UFiR9JR8+iMO0rmw9u8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZg/sOoX7at8hDKSFzc7tCqPbxAB9sJlodL0tY7Cvd2lAUcfZY
	by8x1mtsTtVi68cRyOpd6yvJjfvFT+Mx2aCKuAp97UF23lv0IXLljuMuHndNx68yFb0AZggfd8+
	Y+1AaJiFY5miCHdxKiXE0y/WRz4RnnbSfhZ0kbGcwnIKPOybh544/sj98KMlShgRZ7qY=
X-Gm-Gg: AZFdTZcRF+APHsby++YrjojY1zvWhqmR7/mQinxkiEJcWdWDHdS4y+AQJuVtCigVB+v
	40uduESRp+5Q29IJ8Cj/zRQ7U93RXt8UGuPqGKVpc2iohCKLvJtHepDmPc1WloXu+Y8LXHE3Tmh
	GKNtGtLNUfj2JrMI54/9du8oxRsj5amtOCh1ltNToDcU+Rd95A8IdIoy9zqTrMLF3UKLBqm2sI1
	t4f7E3qKD9bb6eWDr7GYYpuo4L3m8cCflxdjuWwX5Z5GWzzI1w3OL5aj0K5hU5yfi/TiwkfH2ZK
	CURRRwkUBHaIcwYFqsXzIGAs2hUfo0pFdbjxyC+8eGf77PUKodaJb2sJhiGwrLCT2d0xEvYo5FA
	zVliVC8A3+zOhOkY46hnl7nqiPpF6xSxm5It7bR8afvDK9vU/ofk3Kv5CCXyW7uFpcfpQNFl0f9
	JN3PBm+kMSyWNWJLfhWeVjgXClPbYcTjucRHGfD67ocm0PwbqjdY+8Qz4=
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174124196d6.54.1797329243733;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
X-Received: by 2002:ad4:4ee4:0:b0:923:e754:d7e6 with SMTP id 6a1803df08f44-923fc160391mr174123776d6.54.1797329243206;
        Tue, 15 Dec 2026 02:07:23 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:51 +0800
Subject: [PATCH v2 3/5] media: qcom: camss: vfe: Add support for VFE 900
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
Message-Id: <20261215-nord-v2-3-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=8462;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UwVcIOqA2pp2ue6SexVdL874deTkPNsXabvtcfCCiFc=;
 b=A5zOBhhn3OYbmZjCcuJQ4ToTWZAQ33UneqQoiVyrUOJxHlbQc4nOCI3tp2Wm4uP5GkTGDlCXG
 8lLYsCA5tWtAYZoq9GnQJjtcAzf9+oabRu3Obeu8Kr1RI/zKjiRyFA/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX1t59PNi+iswY
 9rbXPl+htaoHtOigteMVXrFj91p2xNMVk4So4Vrkd/hM+oVj03VuiY+DoV7L89V+fjsqzW7y1Vc
 nj4jf4rC3pW7/lD8O01uV6BdLSImuoE=
X-Proofpoint-GUID: 67v-mr9hXV6sX6Sioh_ogU8denBT_nka
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21115c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=dxflWE1pKZC5DUHSKu0A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 67v-mr9hXV6sX6Sioh_ogU8denBT_nka
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6si94c9f+VtM
 UurfG7pNo2VXpTzHnfGqCCgy7Ec3P6pc03JY16bQiWy5FMyDT6Mjgs30i4rauEMlK8ZM3fNAzuG
 jqdMaKLBe9yk8Kxu0At5d6BADZTMDeHu6MOStPPxxWOZlBV57QiBUbWboP12YLlaZZeFmdcmwju
 en13TJU19dMST2tyaa5ly4Jyr5oOHnArnN7gO7nhoCyHXCzeUdVF3nSLpX9n4FkALyUd8dznGLW
 o9LQefsc7NzoVCrP2GL+K3nYgKo1Jn9II2T0HaGUBb+9WUZyan4xlS7zEzxTYeV1B0+Vo/W9Dbj
 0h7nUnbfX44SK/T6uucFcITEi/8NNcajiwmAR8cO0pCTMDGiFu7NHo+rfn6DCMEh0t+PcPcmFZ1
 NlWkVhZN+JVX+JBKK3cTE2Mf3djkj5eUd+3ycnjWhx0do6w3tz5ZeJ1/SaO+QdCIlSEVgKf7Lsi
 uur9KufecIqIDZ1xbKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

Add support for the VFE 900 found on the Nord SoC. It is programmed
like VFE 1080, but the bus write registers are at different offsets,
the CGC override of the full IFE is split over two registers, and the
address registers take byte addresses instead of 256 byte units.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile        |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c | 210 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.h     |   1 +
 3 files changed, 212 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index f8b455f285e022675750d022b57b2f0a2beb8e44..837aa877cc7757a51e47c2ee8dd0d8684c06572f 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -27,6 +27,7 @@ qcom-camss-objs += \
 		camss-vfe-340.o \
 		camss-vfe-480.o \
 		camss-vfe-680.o \
+		camss-vfe-900.o \
 		camss-vfe-1080.o \
 		camss-vfe-gen1.o \
 		camss-vfe-gen3.o \
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-900.c b/drivers/media/platform/qcom/camss/camss-vfe-900.c
new file mode 100644
index 0000000000000000000000000000000000000000..de1dc90699aa8b3ac585c4135cb477cec025b9a7
--- /dev/null
+++ b/drivers/media/platform/qcom/camss/camss-vfe-900.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * camss-vfe-900.c
+ *
+ * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 900
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+
+#include "camss.h"
+#include "camss-vfe.h"
+
+/* VFE-900 Bus Register Base Addresses */
+#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x400 : 0x700)
+
+#define VFE_BUS_WM_CGC_OVERRIDE			(BUS_REG_BASE + 0x08)
+#define		WM_CGC_OVERRIDE_ALL			(0xFFFFFFFF)
+#define		WM_CGC_OVERRIDE_LITE_ALL		(0xFF)
+
+#define VFE_BUS_WM_TEST_BUS_CTRL		(BUS_REG_BASE + 0x144)
+
+/* Clients 32-39, VFE lite has no such register */
+#define VFE_BUS_WM_CGC_OVERRIDE_1		(BUS_REG_BASE + 0x148)
+#define		WM_CGC_OVERRIDE_1_ALL			(0xFF)
+
+#define VFE_BUS_WM_CFG(n)			(BUS_REG_BASE + 0x800 + (n) * 0x100)
+#define		WM_CFG_EN				BIT(0)
+#define		WM_VIR_FRM_EN				BIT(1)
+#define		WM_CFG_MODE				BIT(16)
+#define VFE_BUS_WM_IMAGE_ADDR(n)		(BUS_REG_BASE + 0x804 + (n) * 0x100)
+#define VFE_BUS_WM_FRAME_INCR(n)		(BUS_REG_BASE + 0x808 + (n) * 0x100)
+#define VFE_BUS_WM_IMAGE_CFG_0(n)		(BUS_REG_BASE + 0x80C + (n) * 0x100)
+#define		WM_IMAGE_CFG_0_DEFAULT_WIDTH		(0xFFFF)
+#define VFE_BUS_WM_IMAGE_CFG_2(n)		(BUS_REG_BASE + 0x814 + (n) * 0x100)
+#define		WM_IMAGE_CFG_2_DEFAULT_STRIDE		(0xFFFF)
+#define VFE_BUS_WM_PACKER_CFG(n)		(BUS_REG_BASE + 0x818 + (n) * 0x100)
+
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(BUS_REG_BASE + 0x830 + (n) * 0x100)
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(BUS_REG_BASE + 0x834 + (n) * 0x100)
+
+/* VFE lite has no such registers */
+#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(BUS_REG_BASE + 0x838 + (n) * 0x100)
+#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(BUS_REG_BASE + 0x83C + (n) * 0x100)
+
+#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x860 + (n) * 0x100)
+#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x864 + (n) * 0x100)
+
+/*
+ * IFE write master client IDs
+ *
+ * MAIN C0/C1/C2/UV		0-3
+ * PIXEL_RAW			4
+ * W_IR				5
+ * AI_1 C0/C1/C2/UV		6-9
+ * AI_2 C0/C1/C2/UV		10-13
+ * HV_DS16 / HV_DS4		14-15
+ * STATS BG_IR..BLTM		16-27
+ * RDI0				28
+ * RDI1				29
+ * RDI2				30
+ * ...
+ * RDI11			39
+ *
+ * IFE Lite write master client IDs
+ *
+ * RDI0			0
+ * RDI1			1
+ * RDI2			2
+ * RDI3			3
+ * GAMMA		4
+ * STATES_BE		5
+ */
+#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x1C) + (n))
+
+static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
+{
+	struct v4l2_pix_format_mplane *pix =
+		&line->video_out.active_fmt.fmt.pix_mp;
+
+	wm = RDI_WM(wm);
+
+	/* no clock gating at bus input */
+	if (vfe_is_lite(vfe)) {
+		writel(WM_CGC_OVERRIDE_LITE_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+	} else {
+		writel(WM_CGC_OVERRIDE_ALL, vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
+		writel(WM_CGC_OVERRIDE_1_ALL,
+		       vfe->base + VFE_BUS_WM_CGC_OVERRIDE_1);
+	}
+
+	writel(0x0, vfe->base + VFE_BUS_WM_TEST_BUS_CTRL);
+
+	/* The address registers take a byte address on VFE 900 */
+	writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height,
+	       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
+	writel((WM_IMAGE_CFG_0_DEFAULT_WIDTH & 0xFFFF),
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_0(wm));
+	writel(WM_IMAGE_CFG_2_DEFAULT_STRIDE,
+	       vfe->base + VFE_BUS_WM_IMAGE_CFG_2(wm));
+	writel(0, vfe->base + VFE_BUS_WM_PACKER_CFG(wm));
+
+	/* no dropped frames, one irq per frame */
+	if (!vfe_is_lite(vfe)) {
+		writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
+		writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
+	}
+
+	writel(0, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(wm));
+	writel(1, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(wm));
+
+	writel(1, vfe->base + VFE_BUS_WM_MMU_PREFETCH_CFG(wm));
+	writel(0xFFFFFFFF, vfe->base + VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(wm));
+
+	writel(WM_CFG_EN | WM_CFG_MODE, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
+{
+	wm = RDI_WM(wm);
+	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
+}
+
+static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
+			  struct vfe_line *line)
+{
+	wm = RDI_WM(wm);
+	writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+
+	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n", wm, addr);
+}
+
+static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_reg_update_clear(struct vfe_device *vfe,
+				 enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_reg_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_addr_update_clear(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, true);
+}
+
+static const struct camss_video_ops vfe_video_ops_900 = {
+	.queue_buffer = vfe_queue_buffer_v2,
+	.flush_buffers = vfe_flush_buffers,
+};
+
+static void vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
+{
+	vfe->video_ops = vfe_video_ops_900;
+}
+
+static void vfe_global_reset(struct vfe_device *vfe)
+{
+	vfe_isr_reset_ack(vfe);
+}
+
+static irqreturn_t vfe_isr(int irq, void *dev)
+{
+	/* nop */
+	return IRQ_HANDLED;
+}
+
+static int vfe_halt(struct vfe_device *vfe)
+{
+	/* rely on vfe_disable_output() to stop the VFE */
+	return 0;
+}
+
+const struct vfe_hw_ops vfe_ops_900 = {
+	.addr_update = vfe_addr_update,
+	.addr_update_clear = vfe_addr_update_clear,
+	.global_reset = vfe_global_reset,
+	.hw_version = vfe_hw_version,
+	.isr = vfe_isr,
+	.pm_domain_off = vfe_pm_domain_off,
+	.pm_domain_on = vfe_pm_domain_on,
+	.reg_update = vfe_reg_update,
+	.reg_update_clear = vfe_reg_update_clear,
+	.subdev_init = vfe_subdev_init,
+	.vfe_disable = vfe_disable,
+	.vfe_enable = vfe_enable_v2,
+	.vfe_halt = vfe_halt,
+	.vfe_wm_start = vfe_wm_start,
+	.vfe_wm_stop = vfe_wm_stop,
+	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_update = vfe_wm_update,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..a9dbbd2434cadc0d39644de6e607f9e5631f4632 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -252,6 +252,7 @@ extern const struct vfe_hw_ops vfe_ops_170;
 extern const struct vfe_hw_ops vfe_ops_340;
 extern const struct vfe_hw_ops vfe_ops_480;
 extern const struct vfe_hw_ops vfe_ops_680;
+extern const struct vfe_hw_ops vfe_ops_900;
 extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
 

-- 
2.34.1

