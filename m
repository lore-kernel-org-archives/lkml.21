Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533323;
	b=VWklp+QJFgxI/xNnylcZS+nYnGrewn+hWECZWSm01jTevPqX84KKg2Sr/NYBLNNbtSqj
	 9yGbAvQix1RxniOIzq+3DQUVhrpT5qY8PXgjUZA/9kcAFjlEmYAVwiQxKTjzz/jMBL2QZ
	 4aHnL+6pr58lQu5hGgfSYH4VoEub/YZkud/BvFy+DbjEySEDqHZugiPciWpewLWTQZeLE
	 Q7jvG/TJVZtB43UQvsr+Jz/AjLKMqscuvcob3wBREKteuvS9jwwOXvd61xE3vhxwMriNH
	 lLH70Fmu5+wTAr7oWjqIbJ1q1/RLQBALKdccAdwZTotSTr2a/Oyq2R3DF4CeYQYg8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xbMSTafUkFJXE2zUvPKK9be1KUMbPToaC4obq+E4pj0=;
	b=OySjdw1kownGRB0cdFWAerYezaODoGlD4jaDNkC/zHB52bL+xdqD3yAdIhR4L3Q4Yi3u
	 lGgYxYCPGCNBf6ca3TaSae03hMluocJRuMNag4FO/2E8iuQcuDXjaqkQ9+KDlqZqPmnAb
	 XAZQVfNZVcCxFK7Q83DM2fPQ2uQBq35FTDGskt7RWQsUYTzqVUSqCawUz56A0ZUW/Y7rc
	 UWNw4DOdq83mKQ6BcwJEMwB0pqjjej4IVabKv7mJg5xDfSCU1bQpqdqxIBQG7hhJn/Rw1
	 ajJ+bERxrc7cwhK3uF0WgbwIJK8dTvjSSKXMB2lmdzZZttK2A+CsDkL9FYZfOjeIW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmyV8YSs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j2Iw2MxO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B37160A383F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B37160A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmyV8YSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j2Iw2MxO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8UsX3155362
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xbMSTafUkFJ
	XE2zUvPKK9be1KUMbPToaC4obq+E4pj0=; b=NmyV8YSsJWMhtndnHowpSXv/lEi
	A6PZWexHNivsustKhJcdItL//17uJ2yPYdmvl2mhI+rI3RaHyPGaFsKPgPM2eX3m
	ronxWXSscLnMoycjeKyxaAeZyRJwXHVGoovHl0bCwv38A9z0jmHN2ExYGN1DuzDa
	j/ij4sPxWr/3lo7/jJr9eSRtSshytpaph2YPokWM6uUIgM0Jkyq/ZqipwwMboHrJ
	Zr9+IbnQbr0q8m1tnWoXhqgLJ0U3IXkC4caAskMelPyhzAi2sqK5zJTiNA5NYZAO
	SifVjzTFLnxgA23rKK01jKPCx1NgzWsVuayqBbbFLQgxD4GYcpKlxTu1F8Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm7qv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so9825645ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533322; x=1798138122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbMSTafUkFJXE2zUvPKK9be1KUMbPToaC4obq+E4pj0=;
        b=j2Iw2MxO+O0MMf2QusG4M3cjtTuMsN81xbGiatxtLhKxXQV5KqUWUahcKU9F3pZCof
         RhAa5Gskh2Qm7U6h9qWh+bRfYnpY/VsT8aqqnlZzeyS0J5OkGbhQ5bd8WDGExIsODI0B
         6B7PFMAQ3AqvjOLCrCouaPm4HQ59ORiez9LZq/oaP/m5F2SKdQVn42fBw8E1LTLikIhk
         gRJJQs/WE1b6Aa3BOrcRdstG3IY11LdfXg1nsyIKIZt68nP6dOEgvZhdeBVf+PhAkKmW
         Erj24iMHl5d5s6pRFB+PQMA0GwYlwAbFpiFFBm/ldFPX5AyIZXg5xDwWsi8z7HBkgK/8
         ny6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533322; x=1798138122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xbMSTafUkFJXE2zUvPKK9be1KUMbPToaC4obq+E4pj0=;
        b=kBLcG7VcARd8iTXOEsxV28MGOi9Rz9LTQn58BGHA3QYZOHSt/th63QH7+GPs6yJSCB
         PDLk1DsSdX7p04qjePJixL9UVODX7YRW7AnoVXDp2ll3upMCSGhO3qgjEb2MGy60k/SH
         Xu8a7FOikPhmGpHdmqvKhcNzTE+FSduL59eSUotglD8WNHQjFZD5OmPFs8olyMq7ygCi
         Bz6N19nUliAQR7SIazQN7ux/7msgZFJRozSeRIvghv/MVuyc9+BS2FKVci9w38/Qd2/p
         N39RieHnSCXqctKL7VgrR6PtFyY4PcQQ9tVTI2JXwGm7xRGcbMfnIdLCBJA3mhn8SoF6
         9Z8Q==
X-Forwarded-Encrypted: i=1; AL+hErF7PvpRKtplo5N9ccWQcGRBtEN2UxSoMk9UELk0wIvmLlPwjfxupb2NDErpsm1iCvhAqW3P3rdpbg0h/i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzDa+lImNzkJDuIO/1BjvdUQlkFwxSuV44+QepeNIIc7Gyy0G4
	2uJsmSYb5FKbih5niAe0fDEIVulSOo3g1FXJpy/c9tSZL1g4ZHWppFcnCQv+V9XI5mmOL7oW/Um
	OCRYG/Xv91uJI7MceE+cM0fBf24u2Fx55Sl04NK+XCLLOMTkwOXKjv7WRMwpCpLe/YVA=
X-Gm-Gg: AZFdTZcV1cOMayGpLqDF3d6xRLZwZcYbSua4oJV+5hceDIiX2FEYwNLjP5U8dm+gWnX
	bkq36fgkMpHgf5VXikYUjhY8eEQTnFliF1CW5mZROmhMsIXCxWmt7/IasJ4+H6yO01oVxiZ4GrJ
	6hbTw7LDzB9GAsOIfm2uLuyGTYFlZOVVkZmnVPfa4jNznNJgeV+A+LfWjLBISxDuCuklTurGsPa
	wtqEBHz/Y2ALru1CQhTQJxe8U47AYIdk69p2hdirjcFDwexPTelJFBy+InMk0cSj4RwlTj8gJf5
	yAvfPS9HOph7OC94RlAFUaTVHW8h9AZwz1sFGrRsZOaXBmIPj4bh+HmkQ7PdoMN1cuGJAKm+w4p
	J350jN5qSJg2Cl5TlbufVB6p7EM6nP7emihmj2O+ywvS0iP3ORQVTtW29kyD0ceEWlX1T0Hbv3y
	pOuuyE8T28UBuD
X-Received: by 2002:a17:902:cf0b:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f54902ee39mr24286775ad.40.1797533321507;
        Thu, 17 Dec 2026 10:48:41 -0800 (PST)
X-Received: by 2002:a17:902:cf0b:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f54902ee39mr24286475ad.40.1797533320932;
        Thu, 17 Dec 2026 10:48:40 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:40 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 16/36] media: qcom: av1e: Handle the VPU interrupt
Date: Fri, 18 Dec 2026 00:16:04 +0530
Message-ID: <20261217184700.2460913-17-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX3r+WbZh1jU7h
 2weL5/ySRPt4hiAvoEHkCmFov4DpBHlFsc4LYlkzDnbwHbhmH2X5mGLZWoRmj3zBHapSTpC8xOk
 2K0EXTW1ynB9rYQr1voYgmvdblR3Q4E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXy5+rfizzyiQJ
 Q4VrzRbYZQcHWScMIvET46R6tFx/tbG2DM9FPK7wYs1kcwlNzdl/fgKpbUv3t9vgLXU3Rdq8WhV
 0kdK3uSenkbpHygppRwPE8r2ljxm/b3HR5YF+UbTV25a8CNkYgBe2awcSK00viNN4I4y3DauI1U
 ZGQGNwp/OMXpYHPyzT/hhX+HPB51kTAELlrZ4IayOdDrJnGXKwjeiNQFnIwrgYcrN5vGwuKomtd
 0LFcoDbsapI1NBJ3ZCPP2pXGZYiif25Z9VTNfk/JfTJO+K+c5QAkQ84QeZFl8vr0xAm8cxUYaZ/
 2ZKQDK8qgY5tS3PRBW3dpUYh+JmZaDjoNzrEUHjVoOeEyDaKJl7l/f0HhVxcFe+LRu325S11ue1
 ON43cp7jNXGUCtkWejDSGqj2SnjR8Y4HiuHIMKqeTRlTPJLlqmsHcOkEF2Bw2GP/cfQSck+m5y1
 VveDMb8Vpk5kBiszwjw==
X-Proofpoint-ORIG-GUID: FXyW6jsnn_1-jfOiR_k058eW1J0FGzSH
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242e8a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WFKD0GKbHDYaxbRdvaYA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: FXyW6jsnn_1-jfOiR_k058eW1J0FGzSH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Request the VPU interrupt and enable it once SysInit is done; the
SysInit responses are still polled. The hard IRQ handler reads and
clears the interrupt and records the event, the IRQ thread handles it.

For now the thread only dumps the SFR the firmware writes on an
exception. Command completions are handled once commands are
submitted after SysInit, later in the series.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 17 +++++
 drivers/media/platform/qcom/av1e/av1e_core.h  | 10 +++
 .../platform/qcom/av1e/av1e_hfi_response.c    | 36 ++++++++++
 .../platform/qcom/av1e/av1e_hfi_response.h    |  4 ++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 14 ++++
 .../platform/qcom/av1e/av1e_vpu_common.c      | 70 +++++++++++++++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      | 39 +++++++++++
 .../qcom/av1e/av1e_vpu_register_defines.h     |  5 ++
 8 files changed, 195 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 8af93bba7f9d..7cb181c5ca4f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/firmware.h>
+#include <linux/interrupt.h>
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
@@ -126,6 +127,18 @@ static void av1e_core_power_off(struct av1e_core *core)
 	av1e_vpu_power_off(core);
 }
 
+static void av1e_core_set_irq(struct av1e_core *core, bool on)
+{
+	if (core->irq_on == on)
+		return;
+
+	if (on)
+		enable_irq(core->irq);
+	else
+		disable_irq(core->irq);
+	core->irq_on = on;
+}
+
 /*
  * Boot the core on first open. Resources and the TZ PAS context are set up
  * at probe.
@@ -162,6 +175,7 @@ int av1e_core_init(struct av1e_core *core)
 		goto err_queue_deallocate;
 
 	core->hwl_state = AV1E_HWL_STATE_UNINIT;
+	core->irq_events = 0;
 
 	ret = av1e_core_hwl_start(core, fw);
 	if (ret)
@@ -169,6 +183,8 @@ int av1e_core_init(struct av1e_core *core)
 
 	release_firmware(fw);
 
+	/* SysInit is polled, the interrupt is only needed from here on */
+	av1e_core_set_irq(core, true);
 	core->state = AV1E_CORE_INIT;
 
 	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n",
@@ -198,6 +214,7 @@ void av1e_core_deinit(struct av1e_core *core)
 	mutex_lock(&core->lock);
 	core->removed = true;
 	if (core->state != AV1E_CORE_DEINIT) {
+		av1e_core_set_irq(core, false);
 		av1e_core_vpu_deinit(core);
 		av1e_core_power_off(core);
 		av1e_hfi_queues_deallocate(core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 48eccf8f2abb..8ae9748de25f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -22,6 +22,10 @@ struct qcom_pas_context;
 /* Size of the HFI scratch buffers */
 #define AV1E_HFI_SCRATCH_SIZE			4096
 
+/* Bits of av1e_core.irq_events */
+#define AV1E_IRQ_EVT_CMD_DONE			0
+#define AV1E_IRQ_EVT_EXCEPTION			1
+
 /* enum av1e_core_state - core life cycle */
 enum av1e_core_state {
 	AV1E_CORE_DEINIT,
@@ -167,13 +171,17 @@ struct av1e_soc_data {
  *	until the last file is closed (@v4l2_dev release), but the hardware
  *	must not be touched again.
  * @powered: av1e_vpu_power_on() is in effect, under @lock.
+ * @irq_on: core->irq is enabled, under @lock.
  * @hwl_state: SysInit progress.
+ * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
+ *	by the IRQ thread.
  */
 struct av1e_core {
 	struct device *dev;
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	int irq;
 	struct v4l2_device v4l2_dev;
 	struct video_device *vdev_enc;
 	const struct av1e_soc_data *soc;
@@ -190,11 +198,13 @@ struct av1e_core {
 	enum av1e_core_state state;
 	bool removed;
 	bool powered;
+	bool irq_on;
 	enum av1e_hwl_state hwl_state;
 	struct av1e_hfi_data hfi;
 	struct av1e_intf_ver intf_ver;
 	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
+	unsigned long irq_events;
 };
 
 int av1e_core_init(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
index bc88567c17a4..da90d265dab5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -8,14 +8,19 @@
  *
  * The SysInit responses are polled from the MsgQ before the interrupt is
  * enabled.
+ *
+ * The interrupt is read and cleared in the hard IRQ handler and handled in
+ * the threaded handler.
  */
 
+#include <linux/bitops.h>
 #include <linux/iopoll.h>
 
 #include "av1e_core.h"
 #include "av1e_hfi_packet.h"
 #include "av1e_hfi_queue.h"
 #include "av1e_hfi_response.h"
+#include "av1e_vpu_common.h"
 
 /* MsgQ poll during SysInit */
 #define AV1E_HFI_MSGQ_READ_SLEEP_US		40
@@ -117,3 +122,34 @@ int av1e_hfi_handle_sys_init_resp(struct av1e_core *core)
 
 	return err;
 }
+
+/*
+ * Read and clear the VPU interrupt, record the event for the IRQ thread.
+ */
+irqreturn_t av1e_hfi_isr(int irq, void *data)
+{
+	struct av1e_core *core = data;
+	u32 irq_bits;
+
+	irq_bits = av1e_vpu_process_interrupt(core);
+	if (!irq_bits)
+		return IRQ_NONE;
+
+	if (irq_bits & AV1E_VPU_IRQ_CMD_DONE)
+		set_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events);
+	if (irq_bits & AV1E_VPU_IRQ_EXCEPTION)
+		set_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events);
+
+	return IRQ_WAKE_THREAD;
+}
+
+/* IRQ thread, handles the events recorded by av1e_hfi_isr() */
+irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
+{
+	struct av1e_core *core = data;
+
+	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events))
+		av1e_vpu_handle_sfr(core);
+
+	return IRQ_HANDLED;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
index c4cd95d12f7f..10dc162c3504 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
@@ -6,8 +6,12 @@
 #ifndef __AV1E_HFI_RESPONSE_H__
 #define __AV1E_HFI_RESPONSE_H__
 
+#include <linux/interrupt.h>
+
 struct av1e_core;
 
 int av1e_hfi_handle_sys_init_resp(struct av1e_core *core);
+irqreturn_t av1e_hfi_isr(int irq, void *data);
+irqreturn_t av1e_hfi_isr_handler(int irq, void *data);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 990a3ffc493c..1e7da822679f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/interconnect.h>
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -16,6 +17,7 @@
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
+#include "av1e_hfi_response.h"
 #include "av1e_vidc.h"
 
 static int av1e_init_icc(struct av1e_core *core)
@@ -240,8 +242,20 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	core->irq = platform_get_irq(pdev, 0);
+	if (core->irq < 0) {
+		ret = core->irq;
+		goto err_free;
+	}
+
 	core->soc = of_device_get_match_data(dev);
 
+	/* Enabled by av1e_core_init() once SysInit has been polled */
+	ret = devm_request_threaded_irq(dev, core->irq, av1e_hfi_isr, av1e_hfi_isr_handler,
+					IRQF_NO_AUTOEN, "av1e", core);
+	if (ret)
+		goto err_free;
+
 	ret = av1e_init_icc(core);
 	if (ret)
 		goto err_free;
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
index c2ec04f1197d..1eb18222006f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -340,6 +340,76 @@ int av1e_vpu_get_vpu_info(struct av1e_core *core)
 	return 0;
 }
 
+/*
+ * Read interrupt status, clear the interrupt if raised. Called from the hard
+ * IRQ handler. Exceptions return AV1E_VPU_IRQ_EXCEPTION so that the SFR is
+ * dumped from the IRQ thread.
+ */
+u32 av1e_vpu_process_interrupt(struct av1e_core *core)
+{
+	u32 int_mask, int_status, int_reason, int_reason_cmd, int_reason_sfr;
+	u32 irq = 0;
+
+	int_mask = readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+	int_status = readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_STATUS));
+	int_reason = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON));
+
+	int_mask &= AV1E_TOP_AV1E_IRQ_MASK_WAVE6VPU_MASK_BMSK;
+	int_status &= AV1E_TOP_AV1E_IRQ_STATUS_WAVE6VPU_IRQ_BMSK;
+	int_reason_cmd = FIELD_GET(AV1E_CONTROL_REG_VPU_VINT_REASON_CMD_DONE_BMSK, int_reason);
+	int_reason_sfr = FIELD_GET(AV1E_CONTROL_REG_VPU_VINT_REASON_VPU_INTR_EXCEPTION_BMSK,
+				   int_reason);
+
+	if (int_status & int_mask) {
+		if (int_reason_cmd)
+			irq |= AV1E_VPU_IRQ_CMD_DONE;
+		if (int_reason_sfr)
+			irq |= AV1E_VPU_IRQ_EXCEPTION;
+		/* No reason: ack it so the line drops, and read the queues anyway */
+		if (!irq) {
+			dev_warn_ratelimited(core->dev, "VPU int with no reason\n");
+			irq = AV1E_VPU_IRQ_CMD_DONE;
+		}
+	}
+
+	if (irq) {
+		/* VINT_REASON_CLR has the VINT_REASON layout */
+		if (irq & AV1E_VPU_IRQ_EXCEPTION)
+			writel(AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_VPU_INTR_EXCEPTION_BMSK,
+			       av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
+		av1e_vpu_int_clear(core);
+		return irq;
+	}
+
+	if (!int_reason_cmd && !int_reason_sfr)
+		return 0;
+
+	/* Not raised by the VPU, a pending reason is kept for its own interrupt */
+	dev_err_ratelimited(core->dev,
+			    "unexpected TOP vs VPU int status 0x%x mask 0x%x reason 0x%x\n",
+			    int_status, int_mask, int_reason);
+
+	return 0;
+}
+
+/* Dump the SFR written by the firmware on an exception */
+void av1e_vpu_handle_sfr(struct av1e_core *core)
+{
+	struct av1e_sfr_buffer_info *sfr = (void *)core->hfi.sfr_buffer.kva;
+
+	if (!sfr)
+		return;
+
+	if (READ_ONCE(sfr->num_errors) > 0) {
+		dev_err(core->dev, "firmware exception: error_type=%u PC=0x%x LR=0x%x\n",
+			sfr->sfr_info[0].error_type, sfr->sfr_info[0].pc,
+			sfr->sfr_info[0].lr);
+	}
+
+	/* Clear num_errors in the shared buffer */
+	WRITE_ONCE(sfr->num_errors, 0);
+}
+
 /* Print n words, n a multiple of 8, eight to a line */
 static void av1e_vpu_dump_words(struct av1e_core *core, const char *name,
 				const u32 *v, u32 n)
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
index 3efcaf4417c0..0b009c77295c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -6,16 +6,55 @@
 #ifndef __AV1E_VPU_COMMON_H__
 #define __AV1E_VPU_COMMON_H__
 
+#include <linux/bits.h>
 #include <linux/types.h>
 
 struct av1e_core;
 
+/* The firmware writes a single SFR info entry */
+#define AV1E_MAX_SFR_INFO			1
+
+struct av1e_sfr_info {
+	u32 error_index;
+	u32 error_type;
+	u32 gpr[16];
+	u32 cr1;
+	u32 cr0;
+	u32 ml;
+	u32 mh;
+	u32 er;
+	u32 lr;
+	u32 pc;
+	u32 sr;
+	u32 rev0;
+	u32 rev1;
+};
+
+/*
+ * Written by the firmware into the SFR buffer on an exception. The host seeds
+ * the first word with the buffer size in av1e_hfi_queues_init().
+ */
+struct av1e_sfr_buffer_info {
+	u32 signature;
+	u32 num_errors;
+	struct av1e_sfr_info sfr_info[AV1E_MAX_SFR_INFO];
+};
+
+/*
+ * Bits returned by av1e_vpu_process_interrupt(), both can be set at once. The
+ * SFR dump of an exception is deferred to the threaded handler.
+ */
+#define AV1E_VPU_IRQ_CMD_DONE		BIT(0)
+#define AV1E_VPU_IRQ_EXCEPTION		BIT(1)
+
 void av1e_vpu_host_int_req(struct av1e_core *core);
 void av1e_vpu_init_top_regs(struct av1e_core *core);
 void av1e_vpu_init_cmd_io_space(struct av1e_core *core);
 int av1e_vpu_init_vpu(struct av1e_core *core);
 int av1e_vpu_deinit_vpu(struct av1e_core *core);
 int av1e_vpu_get_vpu_info(struct av1e_core *core);
+u32 av1e_vpu_process_interrupt(struct av1e_core *core);
+void av1e_vpu_handle_sfr(struct av1e_core *core);
 void av1e_vpu_dump_status(struct av1e_core *core);
 int av1e_vpu_power_on(struct av1e_core *core);
 void av1e_vpu_power_off(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
index 3627cccbc299..18db2f70ca2d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -90,12 +90,17 @@
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x34)
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK	0x8000
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_DBG_MSG_NOTIFY_BMSK	0x2000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_VPU_INTR_EXCEPTION_BMSK	0x1000
 #define AV1E_CONTROL_REG_VPU_HOST_INT_REQ		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x38)
 #define AV1E_CONTROL_REG_VPU_VINT_CLEAR			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x3c)
 #define AV1E_CONTROL_REG_VPU_VINT_CLEAR_VINTCLR_BMSK	0x1
 #define AV1E_CONTROL_REG_VPU_VINT_ENABLE		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x48)
 #define AV1E_CONTROL_REG_VPU_VINT_ENABLE_CMD_DONE_BMSK	0x8000
 #define AV1E_CONTROL_REG_VPU_VINT_ENABLE_DBG_MSG_NOTIFY_BMSK	0x2000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x4c)
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_CMD_DONE_BMSK	0x8000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_DBG_MSG_NOTIFY_BMSK	0x2000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_VPU_INTR_EXCEPTION_BMSK	0x1000
 #define AV1E_CONTROL_REG_VPU_REMAP_CTRL			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x60)
 #define AV1E_CONTROL_REG_VPU_REMAP_CTRL_ENDIAN_BMSK	0xf0000
 #define AV1E_CONTROL_REG_VPU_REMAP_CTRL_REMAP_IDX_BMSK	0x3000
-- 
2.43.0

