Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462919;
	b=HQGySYPYkaFTs3mJQ4W3tMy+xKZEwH+pypYpeyYlf65mNiamyNxT2SrKGNMA9J/10YvH
	 AMjeATeQ7ubVpGyR8oDfVSzqr/An0oy8IvQef/0jqozQ2PX0GApSgrA7nIK/m0JudR1rh
	 J/PMtZzQ4kxG3PyeYc/2HZI/PfbkFelCN6T+m5iNeT8OaMvX2pcw7q5FRZEJ9PMlmaMAh
	 RRh2KMs6aDvQqE0y5JDAX4cCngnV7ZQyP1ZR8HblkZ5wfWBKMhl7TDgJHmoSLqLyuV84S
	 NBalom61FxuiZoUdk3Eptefjjy401YIu3RW7hMty0ksQ44Et5VSijf83tWe9AcO+0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
	b=AJbTPgkyylQWNRosScldhsjFPrjX1jb8ZQwwQdelUQSGalEsp6lWWDDAHgool7ck6SRY
	 Tp6phQttHhKJwtgEBRhYb/ktyX2eCFg1brYyf6SpUGb07+gzVs2W5IH2KjF8GwQXTjfWD
	 Xj2K66Ow8K3r003DCtDrv33oflA7JC/ZaRc/n/XIWbl3Ml5EdAd/JmyHqIECtg760OuUU
	 k0B0xnFggApU4wxhLQQCAtMjV43yeAJerf/SVvVfPz1s2fXDeOSbJU9LIFXbG0400JV3A
	 HEfSc4qtcTBoKWAwSNC734s26/uD3tRwFh7ZFgCBrl88ZRGobdqtZ+Ywzuss7juzO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbXDzD8s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F42606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F42606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWXDC1Tj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbXDzD8s
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Zol854758
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=; b=XWXDC1TjLkeVj5eL
	vBlY3csLT7FlxFmpgL+FW6wnwyDzceETlvFWc8FmeLfWAofh4fdZS4rGJePtBG33
	gPg+P2pn3cyUaADe+OEwbWNWj+uJKDa1Tqt5SQs8PhNiTD2N+s97ztvljAr/cXR/
	EA70t9j7lfl5YuOifH7TKhwyirmf5tNKsqfq8CrbqHRTfHppsCrIJ8BNi5q5hYRI
	pxo57XVNKj9YlFM4Qv5qRH6MrLZM3QAfWwTzPgRKeIxgkwjZVgrYaaPualbZKQW1
	qZE41f4X4Q6E5pZhGF8a1+TA5R+425vzzcSptWa9THPnF4dJdwyK9oucSP2WwuUr
	lBmF2A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so54111485a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462918; x=1798067718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=VbXDzD8sOeMseDGjWTEaBB/9wL/v20tsRZVfSee/wTgAOJ1DinMYLcuTqVqH12ZCrW
         hHHJ75c0AzeqbGHgFdBFRXhE4M4sp9lRy4WzKzJlmAvJ84N2z8lOcaF0+s11fC150YCB
         iK+TpN65DpSCzZn58Ingkop4EOwnYmIqdtKnX9zX1tCjMnIYFYTY+chfsJ5HXUfYEAlJ
         7ja8nWC6+QGvcwijj+TJY4LXWFsSTPhzkLJgXm4cKJ9M1TLgGAHfLwgCYgQH2Bjfq96Z
         cqU9nM7zPfwu7y1OjdaUk5KW8xbAQTTHcwCzvHMGuDh0uvAjEn0yEaFgMwfLm8wOZNtt
         KjGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462918; x=1798067718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBIZJATCxUC4JDI6ny9y+lhoTb4FoQpFdNfePyeaP4Y=;
        b=kafYmaTjUuqNJPrNSJMtP5zB0LU0iFqCz7kG7xCbkh7FXToWIzEgPZwi1BEjtx2kIq
         F2SF6baZIgJ3NvNQQDXUMqBXtqzI49DWy3CIxtBqkYl9QHA/FYutbasedcTQogVK/knQ
         PShc/V92e4e/2cWiE/6x/GJMz/HcZyBjp9ji7EB2QH1EZLNr2fmq8qqYbbnSvcaeSIhL
         IrVljuicJvHWPJ07XhqGcg+McpESz0aS8LO252oelHSzcIZteCVDdQp1UnncP4Njx3wE
         mQJltlE5z5fXW5waCv04lb/YT3QxcOS0bJhAPTwy/a48P48Ynk9YoGkqPbTg5AX+8mJm
         RtbQ==
X-Forwarded-Encrypted: i=1; AL+hErH381RKbsEpumi+vV+Pgt/3In5sfp/JaKc2I6SP0AwrBwodNTjo6vSxb4RXU8TmeXm1L/4kEBZwT/gOlkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWED9D51srWep39AcGijfRsGhowrxjmaVR6TXZw1B6L2bYCtNg
	5E7MOhSAdUcYR7Ngp4d9JP6rSRGb2KZMfCCHmwgI0a2ed7jS6yfBvXvoj7pMw8+pt6Gi1u8nRA1
	1r+edGYK56MWcUVISwcR+RZOyzADlUhM+HHZyaxo1dOIGyVVc5hKhiwb+FkmU92OFeAPxUxPPwS
	w=
X-Gm-Gg: AZFdTZfRM0JWjl/YwfQQzd1cmvlwraJTb+CcX2YPvaMq4lKz6ewcqbagg2dl6D/727R
	lX8x5fmsgu/h+4uxvDoMg6hYTljS9o4IHzcx3I5iLBWYKRamHtQQLtakSGta9oFyzD1gK0otjfY
	p8/ViV+dORX2Pj1K4Hgdem070Lg1viD9wJLHYi6HOYEfg5dG7KAEQrS0WccujjC4hHPAvB6Tm8j
	K/hu54E/PrXSXjfN1jWKBpgg5p02WzKtrYgA1204T4BchlEerJDuX1ITR1XcOacnYSdNRws0QHt
	y6qWETCZ1r5otaoec6T5TW7DEZ10oV0DTCnEI8E916D5wHXmCdpyWw9OToNelWOY7qLuqSPFT5a
	oueBiw+TBzzlu9vXco8UdRuXLU7c6lddCWeaMf13dB+7eBRISvWi79q1o/T8rWefZ6O/KuEkxun
	HGVO0fV421F7QnGypKVsSjVI/VaTCnxTPEnFUFehkorYDka2S9iQ34+mDkvqNbJ5n8EJiRbW+2
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703836685a.69.1797462917563;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
X-Received: by 2002:a05:620a:2993:b0:94c:1c17:d6a7 with SMTP id af79cd13be357-94d80ee68a4mr703832585a.69.1797462917100;
        Wed, 16 Dec 2026 15:15:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:38 +0200
Subject: [PATCH 07/27] media: iris: recover from a watchdog interrupt on
 Gen1 firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-7-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3323;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AuZYnc76+8f3uiGY+zwoWbLtwWYPr5AA9hMsi0PI3+w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtkFJbk3eoz2L0PvxYdlmnj3XSlP4g8t64tW
 wDCUjC4jxGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZAAKCRCLPIo+Aiko
 1a4lB/0eshgKiZVDQRgKYu3qzkBa76o1nv9zd2JsIgogJB07F659KaeJfvBz60cEUEeIT+9rEEB
 hj9pkx1bxBX1pgR5r3Zdan6i4ID6dzbyTCgvrRaBKeSABgI2p7VUFBG2RpAr6iwqVd/W6M8omEg
 N1E3kfG0yEqr2H+H9Wt2kPX4kj/vC8Dkmq1U4dCbCjKVmI6uV5c5Ms+1cCt9LHQskSaJkm1I6gg
 ZbwkAVLNTTm958n2vy13KtTSSPeE/Lr7FGRu/n5M/4Ejvr3iyOsuFnJOsF+R3Lf75tDak+BOCbk
 2ZJpb8D1fo1XpLus10xBDJAl4CFpG2ZE9uT4vRparcuxdsvo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ZSSB73eK2cRf1_0FNB47FCib2zZftPi2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3qB571Miiuy5
 QVKCnNC4gp3NQ0xQSsZIXdrIZs9jjeq9qEvPAshg/4a2R+BC3kpTGOTuYJQunQVtOJD6ge1AVRZ
 kLHvDF4qF/db76StvphJH/liTImEZ+c=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b86 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=DiARUoLsgK0PuNdNKKwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+K/8MuJqPfw8
 OAh6Y4JnH1GRoto3ulyyUf2U/IWl7ZoiTk44lwww8rbstpPO7MatlVO9lq/Doc2wOvGmEWj78yb
 Ek54lrW53E0pYTsHQpxxo81rVA0UzXoez9sq0kH1ECdUHejMO7lmzZlBT9QuLaNYnxRx/Doli/Y
 4HB0d0QHcbWeFyVSVtsA6EfzpxZlu+O7IlU2xiMqPAgEzyIF7Ec25IbbvYXNB/XmFl6ViCgODhk
 YZ25y4UsYxTTUHbO+sKVLuKxDrOcV3dwXX7Jlsd200l6cgkPW+yJxoh+zesu2kwJcoS9Bz45Heq
 3JNw8sF+cusVAhAKSdJsLoo1XWnyrlJsKWiqvrlawkEkURozC+7Oe0A7jCZRWNqrsI5GqiGLTAK
 0WUWlKxfWPvAuPG4VkoFEimD8ra1F2Ox+Lk6zmiJo/oZmwBLt4L5fpYnRJYj+fY+qXe2FHcATFR
 3dCCivRX7i6UAwazEVw==
X-Proofpoint-ORIG-GUID: ZSSB73eK2cRf1_0FNB47FCib2zZftPi2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

After a firmware crash on QRB2210 RB1 that raised the watchdog interrupt
instead of a system error message, every later session failed to open.
The interrupt thread leaves the interrupt disabled after a watchdog,
expecting the firmware to be restarted, but only the Gen2 response
handler checks for the watchdog and starts the system error handling.
On Gen1 the core stays in the INIT state with its interrupt off, so the
firmware is never restarted and every command times out.

Check for the watchdog in the Gen1 response handler as well and handle
it like a system error event.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 28 +++++++++++++++-------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index d384d4a5c28b..ed1b818adfea 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -11,6 +11,7 @@
 #include "iris_instance.h"
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
@@ -216,17 +217,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	iris_inst_sub_state_change_drc_last(inst);
 }
 
-static void
-iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+static void iris_hfi_gen1_sys_error(struct iris_core *core)
 {
-	struct hfi_msg_event_notify_pkt *pkt = packet;
 	struct iris_inst *instance;
 
-	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
-		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
-			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
-			pkt->event_data2);
-
 	core->state = IRIS_CORE_ERROR;
 
 	mutex_lock(&core->lock);
@@ -237,6 +231,19 @@ iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
 	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
 }
 
+static void
+iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
+{
+	struct hfi_msg_event_notify_pkt *pkt = packet;
+
+	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
+		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
+			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
+			pkt->event_data2);
+
+	iris_hfi_gen1_sys_error(core);
+}
+
 static void
 iris_hfi_gen1_event_session_error(struct iris_inst *inst, struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -779,6 +786,11 @@ static void iris_hfi_gen1_flush_debug_queue(struct iris_core *core, u8 *packet)
 
 void iris_hfi_gen1_response_handler(struct iris_core *core)
 {
+	if (iris_vpu_watchdog(core, core->intr_status)) {
+		iris_hfi_gen1_sys_error(core);
+		return;
+	}
+
 	memset(core->response_packet, 0, sizeof(struct hfi_pkt_hdr));
 	while (!iris_hfi_queue_msg_read(core, core->response_packet)) {
 		iris_hfi_gen1_handle_response(core, core->response_packet);

-- 
2.47.3

