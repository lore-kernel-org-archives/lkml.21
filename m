Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533281;
	b=hHtvSSBD40cnUiVP3Ta2GQdhM3XiW6GbfmHCLUO3KHuz96vHXmzqLNxtLqv3OA9HFSui
	 V7byezIbTFHO6pnZcf2jxLviYUQEj0w9VIWbApYBVFbd5dTuR+VRTGOo3VZZ/xs72Cp4G
	 JB9tDHa+qFb3/ffNWQpk6VNVAHHT79kS6a6udRJFb+sxP8mOsOCobotUofFoM83MVHbTB
	 q9cuuBaykhZl4v0sH2+7pxbfqmJ/eiP/ijBwvVn/VCpQAEVTGSsAimbRpnd0gMFJ5aQvc
	 5w+RuVJDkUQBoUKAAk+WGEIZMotoWHqrmchcxreqUCOg2b95r8k3EXqChbkjrlVLnRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+zVPzUhgaJ49KI6iTuXun8zdM4s2nLH41itahLmyo/I=;
	b=gktQYMLKbnhtiy0v0zX2esadfknKRYCrg6bd2loOzsH21ScMHNj6cmOEhHcxHovaKZHY
	 jptt0kpwmaOBuU15synbWodVnz3jRKxKxZLFVNTPZCyamHqZKuhpxl5Z+kRcuZ6VQEswY
	 B30jKEf7sVS/B5aToSF1QHcs1DC6uHIgjUhAlV+xFx9/JjsQecUfr+1GkpUTkXy+xcVGT
	 z11JxHRKGObYtS939UZhBNv1hRzyT6WkQLWzyrNQZmwpAO1zVAsBAFFwz8pZgbmJMZrSS
	 30PKx6iFl1P/+kvtHgJ4DQaCUIUKJWNfTO6lOEfg+T6pWjQVe5mTkK8SwwREQLicytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pUoBb7HV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abDC2ezj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A55606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pUoBb7HV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abDC2ezj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8dCe045728
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+zVPzUhgaJ4
	9KI6iTuXun8zdM4s2nLH41itahLmyo/I=; b=pUoBb7HVHgdKi6e2RRSNUzmNfA9
	1wtM0wZr3dUYCvZTG8JwmkR4ERCAFuvMuVHFROdrwcGBdtqy+4gcvBrMyqxlSbuz
	RF0LKXQvnZePSzhuwEFrdB+ygOkS2fSuLwfsRLNRBmwIjil8jzH6sHnKg3G1YJu/
	1uh+C8wBUirf6vvjmI5OaBhiiNSXqnk9AMAs0+EZ7nBRkFzc7BT0fGie8kWafSrX
	J7w4MrlHi0W5Mm/mWU92TQ5o/lE1FvdyrAYGbIZ3HBLTK5qLSIPqVzx+ur/4+5/1
	07d1imD1X9H/XTVvzMNKqwtsk6h6hv3sABQvZYAcQ6la/BobYiHtx815cAw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso15369235ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533279; x=1798138079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+zVPzUhgaJ49KI6iTuXun8zdM4s2nLH41itahLmyo/I=;
        b=abDC2ezjQb3ltilI5aQRAOsSXXeo9WN3ZhP62xieNpNnpq244kU0P/yLxQLntTH+UX
         6kr2XBH4655pN7TPrmpFb3IpEgawWbg2bp9QQjIot/GapEyZ4tc2hUZUWI09+LTFr3io
         xFiex1j0Dx8Y6ibP2I9eaKPAhrXajHAxxhihUvkZL65tJpUj4YS0zMJ4L+inFUjCE6pm
         zMGl7vnRuLagT+F49GiH2UY7OhhC3oW3JIZJTdGYxbvWo5TpMYxlEmV7DanUtweiDXBK
         GwSSCOtThu02PY+JU7o4np2oHT7Z8nZFGA8yYRyk2EWQeeYsYkhDmgK2e1bncmpCRxC+
         C2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533279; x=1798138079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+zVPzUhgaJ49KI6iTuXun8zdM4s2nLH41itahLmyo/I=;
        b=v+V/SKU7CefCM1K0HiKBmGtDDqncG/3ujSd+iv9WE458WH2aduFyrFGoQZ+73HIG1Y
         GheENtN3PUA+o9BUl/LObTy/wWVDPOSIo7YcA5851c3r+EaQJCTha6e7abmY/JJ9l+0S
         wamFJkHRCGsUYOimwQY5HQ99opVpkD3HQfG6ejEZEwVJKkV5WRZGPDo4Eukx60+zOhIi
         Hey34Tv+sw30rKXSPwVjxSxt4QkzrB4YhsHE9Qiaa2lFKnS4fO1lpuduke4IC37W1jmq
         CzRXekHeMRvtYX7x5qbZOodG8wRUqfWW5WB30NrqEqyu4S4vESLnHb8Zuy3VBwZ85tbE
         JBfg==
X-Forwarded-Encrypted: i=1; AL+hErF7XatQLh9jwSy/RCDZ2Xe6C1GxjmGGDCuzeoGdZhw0epwUXZcqq3KjkNw7VOIMmAl1/fNSl74Fvl/YrJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCSdC0KqaRl/exkRilJrthf2R1lO/j/eyx+O/3UQh12DSuVf9h
	WfiHK5w9kiSbiBVlCOiTb7/TWCgB2k+WJ8bROBIGvAbwaepacsm82x2sUw0F4dojBPZmGHUR519
	u2XAdc0RwIju76iB9mfWMCMnTk+c2Td9srbcfrpvpEQZ2asu1lz1wadUimZOOhhSP0k1i37YRoT
	g=
X-Gm-Gg: AZFdTZe2AJCMOd2iNQ1CPp6JVGoz+oVHNOe2Apg4TmISMRDeDLMPGPVmI3y5Ue1vPpC
	1ycrUVPKA4fhLisBWcqLSR71CBMkH4unolswRP5hvyVG+k+aMwIOduR3Ofiw6XGj3Ppab9SAW8B
	XuNUgeHwsalnasloLLsXCQmc2ZXxI/HtPjjN96RapiO03CzVxNWZfEFYGXue9mn6Dfws1eK4MY5
	mQ74jpVsGwNvJ0rsoNpZP+Ben+O/rKuCHlSyRBitIr4Qwz6Y+QlLUHK8oY/7wL/thDyq5DRhkgt
	tY4UjoGGu20zivEs2Ppip2O6gQ+INSeHmXZFiiclQNQKapKu1n2zl9sdG8P6fkGp3ugpY1V4g5O
	z3hyjJGB9xqhXmUDw5GWrmSvDK2lSG1xsTJ+ja1exUIJn64ioi996ch5RPfV7RxQLzL/5Op0RnE
	CCKbCXMeRDLaFp
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr15221855ad.33.1797533279135;
        Thu, 17 Dec 2026 10:47:59 -0800 (PST)
X-Received: by 2002:a17:902:e890:b0:2f5:59dc:2441 with SMTP id d9443c01a7336-2f559dc29f9mr15221635ad.33.1797533278644;
        Thu, 17 Dec 2026 10:47:58 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:58 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 09/36] media: qcom: av1e: Load the firmware
Date: Fri, 18 Dec 2026 00:15:57 +0530
Message-ID: <20261217184700.2460913-10-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-GUID: UWc18rAolQOkI93HVzA7rmKY2llTNCCH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX3jgmDvVFrKnZ
 q1aFoQtGru+lUrXtqRd/YXr7xZO9yo3N3+15HRbkcG46dR9zQSiBpmHa1RRndwAGKRqM2ZAQ5zm
 58cDlMv65tIwDopSaxhjN20CemkHc6Ty28OEJdsoyh+mgC7KgX4LtRSccc154xhHJwHIdQgZzSj
 JWVYsIpBU03A5Wxedwe/or6G4Cd2+mwyzIBDsODN/n47otFG2Dbm4TxbyVABT8LyU2FG0vuIWqd
 7DgGACoNyC4yBvhZZUTBTCFButLbHGDbVMQnpTE1O0JldXJ4M+GEbd0/YvZveNVA0uH7JGirZ4P
 BQdsstpC/qtQiTG/03+mPXTZd17/wqVq9Vc9/qfqchqAyFOuz0hvhAYqO8iEmcZAzLVYuQ3rIV2
 4DxvVTLLFZlGgQwOEduYiK5nOEvffiR/gplCYMZ4YwZPzs/1k8VfQwZ0qpEoXchDbNJYW05VThp
 btGeeoDkH1/xYcrsDyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1mlIqbRKGKW9
 lfgv19FUueKbgHppX9w4aVgC3yhpYDrfu4p3pIoi5nskV/8sj8bcYcpyk+bqrtOtpvKOAx5M/HB
 21cOptd8xLaGUt6VYupnCowd/nluvtY=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242e60 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=M-r2i_GoMZJScrraQ9wA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: UWc18rAolQOkI93HVzA7rmKY2llTNCCH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Request the firmware image at first open, before the block is powered,
so that a missing image costs no rail vote. The request is made
outside the core lock, a missing image can take the loader timeout. The
default name comes from the per-SoC match data and can be overridden
with the DT "firmware-name" property.

Once the block is on, the MDT image is loaded into the reserved memory
region and authenticated through TZ PAS, which takes the core out of
reset. With Linux at EL2 the carveout is first mapped in the IOMMU
domain of the firmware device. At remove the firmware is shut down
through TZ PAS before the block is powered off.

The firmware is not told to start yet; the VPU boot handshake comes in
the next patch.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |  1 +
 drivers/media/platform/qcom/av1e/av1e_core.c  | 47 ++++++++-
 drivers/media/platform/qcom/av1e/av1e_core.h  |  2 +
 .../media/platform/qcom/av1e/av1e_firmware.c  | 95 +++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_firmware.h  |  4 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  2 +
 6 files changed, 149 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index fffc710ec0d9..14a0703571c1 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_QCOM_AV1E
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on IOMMU_DMA || COMPILE_TEST
 	depends on PM
+	select QCOM_MDT_LOADER
 	select QCOM_SCM
 	select QCOM_PAS
 	select PM_OPP
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 576a48c0553a..c8824edab082 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -10,9 +10,28 @@
  * av1e_core_deinit() undoes it at remove.
  */
 
+#include <linux/firmware.h>
+
 #include "av1e_core.h"
+#include "av1e_firmware.h"
 #include "av1e_vpu_common.h"
 
+static int av1e_core_vpu_init(struct av1e_core *core, const struct firmware *fw)
+{
+	av1e_vpu_init_top_regs(core);
+
+	return av1e_fw_load(core, fw);
+}
+
+static void av1e_core_vpu_deinit(struct av1e_core *core)
+{
+	int ret;
+
+	ret = av1e_fw_unload(core);
+	if (ret)
+		dev_err(core->dev, "PIL unload failed %d\n", ret);
+}
+
 static int av1e_core_power_on(struct av1e_core *core)
 {
 	int ret;
@@ -42,7 +61,18 @@ static void av1e_core_power_off(struct av1e_core *core)
  */
 int av1e_core_init(struct av1e_core *core)
 {
-	int ret = 0;
+	const struct firmware *fw = NULL;
+	int ret;
+
+	if (READ_ONCE(core->state) == AV1E_CORE_INIT)
+		return 0;
+
+	/* Not under @lock, a missing image can take the loader timeout */
+	ret = av1e_fw_request(core, &fw);
+	if (ret) {
+		dev_err(core->dev, "firmware request failed %d\n", ret);
+		return ret;
+	}
 
 	mutex_lock(&core->lock);
 	if (core->removed) {
@@ -56,10 +86,22 @@ int av1e_core_init(struct av1e_core *core)
 	if (ret)
 		goto exit;
 
-	av1e_vpu_init_top_regs(core);
+	ret = av1e_core_vpu_init(core, fw);
+	if (ret)
+		goto err_power_off;
+
+	release_firmware(fw);
 
 	core->state = AV1E_CORE_INIT;
+
+	mutex_unlock(&core->lock);
+
+	return 0;
+
+err_power_off:
+	av1e_core_power_off(core);
 exit:
+	release_firmware(fw);
 	mutex_unlock(&core->lock);
 
 	return ret;
@@ -74,6 +116,7 @@ void av1e_core_deinit(struct av1e_core *core)
 	mutex_lock(&core->lock);
 	core->removed = true;
 	if (core->state != AV1E_CORE_DEINIT) {
+		av1e_core_vpu_deinit(core);
 		av1e_core_power_off(core);
 		core->state = AV1E_CORE_DEINIT;
 	}
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 0c519cfe2ba8..626c06565b33 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -44,10 +44,12 @@ enum av1e_icc_path {
 /*
  * struct av1e_soc_data - per-SoC data, from the DT match
  *
+ * @fw_name: firmware image, unless DT has "firmware-name"
  * @max_core_clk: core clock at the top OPP
  * @ddr_max_kbps: peak DDR bandwidth vote
  */
 struct av1e_soc_data {
+	const char *fw_name;
 	unsigned long max_core_clk;
 	u32 ddr_max_kbps;
 };
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/media/platform/qcom/av1e/av1e_firmware.c
index 7fec5f6ad1ac..fc2c4e53af05 100644
--- a/drivers/media/platform/qcom/av1e/av1e_firmware.c
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c
@@ -6,18 +6,23 @@
 /*
  * Firmware handling through TZ PAS.
  *
+ * The image is loaded with qcom_mdt_pas_load() and authenticated with
+ * qcom_pas_prepare_and_auth_reset(); qcom_pas_shutdown() unloads it.
+ *
  * When Linux runs at EL2 it owns the SMMU, and the carveout has to be mapped
  * for the firmware stream (DT "video-firmware" child, its own SID) before TZ
  * releases the core from reset, as qcom_q6v5_pas does for remoteprocs.
  */
 
 #include <linux/dma-mapping.h>
+#include <linux/firmware.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
+#include <linux/soc/qcom/mdt_loader.h>
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
@@ -117,3 +122,93 @@ void av1e_fw_deinit(struct av1e_core *core)
 	core->fw_dev = NULL;
 	core->fw_iommu_domain = NULL;
 }
+
+static const char *av1e_fw_name(struct av1e_core *core)
+{
+	const char *fw_name;
+
+	if (of_property_read_string_index(core->dev->of_node, "firmware-name", 0, &fw_name))
+		fw_name = core->soc->fw_name;
+
+	return fw_name;
+}
+
+/*
+ * The image is requested with the per-SoC name, overridable with the DT
+ * "firmware-name" property. Called before the block is powered so a missing
+ * image costs no rail vote.
+ */
+int av1e_fw_request(struct av1e_core *core, const struct firmware **fw)
+{
+	return request_firmware(fw, av1e_fw_name(core), core->dev);
+}
+
+static int av1e_load_fw_to_memory(struct av1e_core *core, const struct firmware *firmware)
+{
+	struct qcom_pas_context *ctx = core->pas_ctx;
+	ssize_t fw_size;
+	int ret;
+
+	fw_size = qcom_mdt_get_size(firmware);
+	if (fw_size < 0 || ctx->mem_size < (size_t)fw_size)
+		return -EINVAL;
+
+	ret = qcom_mdt_pas_load(ctx, firmware, av1e_fw_name(core), NULL);
+	qcom_pas_metadata_release(ctx);
+	/* TZ may have taken the image before the load failed */
+	if (ret)
+		qcom_pas_shutdown(ctx->pas_id);
+
+	return ret;
+}
+
+/* Load and authenticate the image, then take the core out of reset */
+int av1e_fw_load(struct av1e_core *core, const struct firmware *fw)
+{
+	struct qcom_pas_context *ctx = core->pas_ctx;
+	int ret;
+
+	ret = av1e_load_fw_to_memory(core, fw);
+	if (ret) {
+		dev_err(core->dev, "firmware download failed %d\n", ret);
+		return ret;
+	}
+
+	if (core->fw_iommu_domain) {
+		ret = iommu_map(core->fw_iommu_domain, 0, ctx->mem_phys, ctx->mem_size,
+				IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
+		if (ret) {
+			dev_err(core->dev, "firmware IOMMU map failed %d\n", ret);
+			goto err_shutdown;
+		}
+	}
+
+	ret = qcom_pas_prepare_and_auth_reset(ctx);
+	if (ret) {
+		dev_err(core->dev, "auth and reset failed: %d\n", ret);
+		goto err_unmap;
+	}
+
+	return 0;
+
+err_unmap:
+	if (core->fw_iommu_domain)
+		iommu_unmap(core->fw_iommu_domain, 0, ctx->mem_size);
+err_shutdown:
+	qcom_pas_shutdown(ctx->pas_id);
+
+	return ret;
+}
+
+int av1e_fw_unload(struct av1e_core *core)
+{
+	struct qcom_pas_context *ctx = core->pas_ctx;
+	int ret;
+
+	ret = qcom_pas_shutdown(ctx->pas_id);
+
+	if (core->fw_iommu_domain)
+		iommu_unmap(core->fw_iommu_domain, 0, ctx->mem_size);
+
+	return ret;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.h b/drivers/media/platform/qcom/av1e/av1e_firmware.h
index 54d798a6bbfe..5ede584260e0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_firmware.h
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.h
@@ -7,8 +7,12 @@
 #define __AV1E_FIRMWARE_H__
 
 struct av1e_core;
+struct firmware;
 
 int av1e_fw_init(struct av1e_core *core);
 void av1e_fw_deinit(struct av1e_core *core);
+int av1e_fw_request(struct av1e_core *core, const struct firmware **fw);
+int av1e_fw_load(struct av1e_core *core, const struct firmware *fw);
+int av1e_fw_unload(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 6ed7cbbd0def..990a3ffc493c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -303,6 +303,7 @@ static int av1e_probe(struct platform_device *pdev)
 }
 
 static const struct av1e_soc_data glymur_soc = {
+	.fw_name = "qcom/vpu/qcav1e8480.mbn",
 	.max_core_clk = 600000000,
 	/* 5800000000 bytes/s */
 	.ddr_max_kbps = 5800000,
@@ -328,4 +329,5 @@ static struct platform_driver qcom_av1e_driver = {
 
 module_platform_driver(qcom_av1e_driver);
 MODULE_DESCRIPTION("Qualcomm AV1 encoder driver");
+MODULE_FIRMWARE("qcom/vpu/qcav1e8480.mbn");
 MODULE_LICENSE("GPL");
-- 
2.43.0

