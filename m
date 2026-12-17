Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533396;
	b=LIOrjgvcDkgwlkxnJ5HQlVfRLCGVvoh4fAcUPo2Jr7fxNiDk8wMGosEELhI6aoExii3w
	 x3r5Yy0dG5Kc9IB7cd2Popuon64QtpfihPNG1wxFQjzbx2kRIqCG/os8gByiSC6xG8hr1
	 ww4PAvaDPqABptTXD7nWm3djzEbaU8abkcz50AAOdMl4VBwiUWChR42xaYQc9QtjBBTFQ
	 50ceVQrK1/JMXXATQkC99673pNjYZWCFwjnSe9QSBcWZ9f0VtfUN6dGvAbSN0FFALTUcH
	 lgeApD4RAwhmFplLuOjHxMkXkc1dKnRsrxL82sxONL23lwG4UZvl9D3Oo0WPjQJW29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F6ZZ3OWWPiAxeDCKbF83rj7pkBL9vO/HnLIKdtqcVU8=;
	b=kSfMdQgpOLlkNjOqRFOHD1ub7o1MWuCk9PvynjSE3e2YFRT82AzX14dL1b196hvNzzZ7
	 r9XDhnKsboxAL22QSGHr0FtmunnLjQs7Zovygyo0CH07+5q5549jznanP1cnq6Op39PIb
	 xk2GocxSU0prf9YlHIczruKbWOSlc6vU6e9HC5uhcPxPxE5JGRMm7Q50RfNohdZPtCWpe
	 n2pHwzP8mwHzIBPy18E78IplAczbfkYZkNBalG6pgYkSDzR0Dy0rUHanlkPotqoLuUV0O
	 xwzjYBr6ox/J7QyPAJf80An4ImbRYkH3/BBuC0RWdPlN7Xptv+gYn/QLj/o1d/oI2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFACnef8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jei0ieu9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552E860A6F6F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552E860A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFACnef8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jei0ieu9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ReG2100922
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F6ZZ3OWWPiA
	xeDCKbF83rj7pkBL9vO/HnLIKdtqcVU8=; b=aFACnef857LVbmz8ZMweVnQmj/R
	xQdXIw42gkDcaXm8hYyU2514Ras04jq1H3W0Cr9E5o5yQU/tQW+JyAq2WScTBisp
	JQxiAuZ5qvjGwxh7nF+aIQ1QcLBmxgdQVaxptYr0P9QzmbqQpb1Amh5YWoeB24XG
	+cNfPFNwFIleTjqFzw7ZrXTXMRzqY7Na9pN084u0b1q4NiVnT22uunY7tsZGYROj
	AKnJqGzKi6rZckwLh3YdNcn5EJ0Der6b/H7d82AUZDrnA8wj22vZmjpwQ26QTnyu
	93xAu/nOvlYJmT7Shg7WiRFkGorVOWEb6LsipSyUg5d1Dh/ecy5Yb32aRmw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejbn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso10530025ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533395; x=1798138195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6ZZ3OWWPiAxeDCKbF83rj7pkBL9vO/HnLIKdtqcVU8=;
        b=Jei0ieu9Sjh9h5lOSNSInYIc1+iIwUNY1mvTKgEmESzwJSgXWO0zkwZ2O2AAUybDqJ
         pqLiR2k9iiyT8AKjeOKW3AdHCBoP+InxiKZ1G2j/mIKLlzi+84o6dG2015l8xLwMc8gu
         VkvW0weWfDgvPRICkXDbCDgVT9z+k3COK3L5ExgK6c2GEo7CNaXDewBaojflM2Lw+HAd
         A8TJEix75If1Tg5UGPqlpBkiF1WUAbzIcSrjADGeu9Yrd4OlU1AFsOpJb7Cu0FOOuYIr
         lvM4DA+WFcC87uZHAIPKptkBCoAOtvXb+sNtbn6+qvQvN2jYboIH5cGPKXYtHiYlECNp
         o0kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533395; x=1798138195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6ZZ3OWWPiAxeDCKbF83rj7pkBL9vO/HnLIKdtqcVU8=;
        b=uYPrmNCzYeEFxR1k3BBBMoYVAoPg3izb/bhhJiX5jk4gfKFZxy+KAwnTbIlRliZCW4
         LRLr+IOHJ2zMzQDbUqeZ31hat//nm13TBN4hB2uWuB2PXCrt9hqhiDHFhJP9z0kqEljU
         orfg5K5nfCLi1whu+cJs2QIdq6l8DL6ojok5BjmnJ8nQWinNLH8CNKDQ9rPY/huVBW6g
         SgoyVWAbHA9X1lNX9JA7Aig39ZwIdkxJ6/lFE8+9sObSxEktloIEkWyyGw7kU0qPFPkj
         qFOrctJlse4gLwz8urhSTIDbomzW3hh2U0P0CdN5C7V7vFfQfLIrDQk+4JzmCb65zULf
         g+oA==
X-Forwarded-Encrypted: i=1; AL+hErFL0VV1nDI5Dz+ZQWI0V61gpOwoXZB2JIKgbFmN0fYvQBDZzMngqqSmWa01GCN5f/kpzvveodmWMC5cbSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpN7N4yPHQi1Pf/+uTyeDm+Bq23IrpndQc83O3ZitxXB8DHu8f
	ISfU7MSEPRM1bZGNgIYAY9Kb1SF2u/4rNiTgaUR+cuXP5wLxkc7d1U3VZLtDHR5R3l9lexCrIsi
	1k8SmNp53Zx9J3IKflbbSYiJ1jxvJAqCvrs+WgQHsxiNTwuPWQIShLTyxVdfghSX32lc=
X-Gm-Gg: AZFdTZe1B7DThcJn2TrBmvcff+5MlQEJf1W5a6CA45Mo5koPBhcSfoCuKHY6QieNMQ5
	YqRnVKUZaPV1E6AfU//MUFijli6ZrlXGm9UIHtWJlQuV2G97PiyuA4LyTVwGXazvNhcSJZdKnI1
	pxHDlAgoinVazui6ixUdfhonbib0trc4xhtc9icJL0GuLCb/QyiABD5HJa1DLbnO4PM4BIA0fXu
	0e9bteS8uFq1aj7PGJyTY3d8bc+UTg5OqOR06OZYl5lldcE09CdzNDAk43gx3ksFLVsoX33kEzQ
	p3vSGXHZnPgAKlL4hycnsM/+4HAZrUXXxme3NVuzYgA20W/j+UqJo/dd/Ob2m5eVk47bs+Tm8Kc
	pWDzTLCdVM6hLDN+mjiYfLnlnEdF8dkEONLFcjZ3McWPLKz+Wf6Xi6R3bOM/rb1rNT2cS1aqEoV
	LPOQiTQbbxNgoe
X-Received: by 2002:a17:903:1acc:b0:2f5:358a:79b5 with SMTP id d9443c01a7336-2f5488e24cemr25243895ad.3.1797533394777;
        Thu, 17 Dec 2026 10:49:54 -0800 (PST)
X-Received: by 2002:a17:903:1acc:b0:2f5:358a:79b5 with SMTP id d9443c01a7336-2f5488e24cemr25243565ad.3.1797533394195;
        Thu, 17 Dec 2026 10:49:54 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:53 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 28/36] media: qcom: av1e: Log the firmware debug messages
Date: Fri, 18 Dec 2026 00:16:16 +0530
Message-ID: <20261217184700.2460913-29-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyRyUoMqu76Vn
 voUJPgbEB3Mk14rn7R1W6kaYrmn3KNTJGbMgwD5G865miyYMpkOybegm69ipJK9jiimPWXfvXzG
 oMlJeDdmSGYoIpfQd5DhAvC5GJuHraI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/deJ+98A3RW9
 80Bq52U/WcMNTCDZydVRPzMcmtGmajMsySMf8qWuZ/vFnyuM9C8WZgVDHViDJJLItY/y4PIvAij
 TO/gH4a66k9JwwNLabUxw+cmmw5pkvxCmo8J8bblkM2IjFyhAz4MLzCpv2vXf4Sqerflq7koJ22
 jS1qQ/IMhuMxEbcPZv5X80h3DWu/5woYOyoh7DzOFbiV0htgzJ04h8XD0AaoNpfJ8e7OdgsusUN
 8RbzuA4uGPbbv+mqfJXy8pse3LdH3Y1TWk0E8U1PSyKIm+zYqM4CnV7Or11ApZSmB7Tm3cQuB5z
 WkCD4nPiw5k3lezsg0Gg2Sg+/98yUk2e9zconBQr9nuTBm4ewPfjwtSYSyoQqCaAl9yVx4tyrz/
 O2mWfhA6lwlg3hwavoWwy1bYOHjd5LglzCSIk4w2B78kJqR91sg/dneF5k/NrHiQNJB6u8kaExC
 7yLPgRk1Y40vBpQ55SA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b242ed3 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0G7nOVEH2LQ0f6O3AA0A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 6IOvKNomgPQYChsyf4wknLQodmTjqqjL
X-Proofpoint-ORIG-GUID: 6IOvKNomgPQYChsyf4wknLQodmTjqqjL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The firmware writes its log to the DbgQ. Set the log level once SysInit
is done, ERROR and FATAL unless the fw_log_level debugfs file asks for
more, and the debug config written to fw_debug_config. Both are sent at
each core boot.

The IRQ thread drains the DbgQ after the MsgQ and on a firmware
exception, the messages go to dev_dbg(): the firmware tags its routine
traces as ERROR too. A failed boot drains it before the VPU is shut
down.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 11 ++++++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  9 +++++
 .../platform/qcom/av1e/av1e_hfi_command.c     | 30 ++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_command.h     |  2 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     | 22 +++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      |  2 +
 .../media/platform/qcom/av1e/av1e_hfi_queue.c | 10 ++++-
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |  1 +
 .../platform/qcom/av1e/av1e_hfi_response.c    | 39 ++++++++++++++++++-
 .../platform/qcom/av1e/av1e_hfi_response.h    |  1 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  8 ++++
 11 files changed, 133 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index cb4ae834e643..a04885ad345e 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -97,9 +97,20 @@ static int av1e_core_hwl_start(struct av1e_core *core, const struct firmware *fw
 	if (ret)
 		goto err_vpu_deinit;
 
+	ret = av1e_hfi_send_dbg_msg_level(core);
+	if (ret)
+		goto err_vpu_deinit;
+
+	if (core->fw_dbg_config) {
+		ret = av1e_hfi_send_dbg_config(core, core->fw_dbg_config);
+		if (ret)
+			goto err_vpu_deinit;
+	}
+
 	return 0;
 
 err_vpu_deinit:
+	av1e_hfi_process_dbg_queue(core);
 	av1e_core_vpu_deinit(core);
 
 	return ret;
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 93fa80400a27..5deab9be9fd7 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -17,6 +17,7 @@
 
 #include "av1e_hfi_defines.h"
 
+struct dentry;
 struct dev_pm_domain_list;
 struct device;
 struct icc_bulk_data;
@@ -82,6 +83,7 @@ struct av1e_hfi_queue_info {
  *	av1e_hfi_queue.c.
  * @cmd_scratch: CmdQ packet build buffer.
  * @msg_scratch: MsgQ read buffer.
+ * @dbg_scratch: DbgQ read buffer.
  */
 struct av1e_hfi_data {
 	struct av1e_hfi_queue_info queue_info;
@@ -93,6 +95,7 @@ struct av1e_hfi_data {
 	struct av1e_hfi_buf sync_buffer;
 	u8 *cmd_scratch;
 	u8 *msg_scratch;
+	u8 *dbg_scratch;
 	u32 curr_header_id;
 	u32 curr_packet_id;
 };
@@ -190,6 +193,9 @@ struct av1e_soc_data {
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
  *	by the IRQ thread.
+ * @fw_dbg_msg_mask_req/@fw_dbg_config: requested firmware log level mask,
+ *	firmware debug config. Set through debugfs, sent at each core boot.
+ * @debugfs: the "av1e" debugfs directory.
  * @m2m_dev: shared by all encoder instances, the VPU runs one job at a time.
  * @sess_lock: protects @sessions and every session state. Taken by the
  *	IRQ thread, which never takes @lock.
@@ -232,6 +238,9 @@ struct av1e_core {
 	struct av1e_codec_caps caps;
 	struct av1e_vpu_info vpu_info;
 	unsigned long irq_events;
+	u32 fw_dbg_msg_mask_req;
+	u32 fw_dbg_config;
+	struct dentry *debugfs;
 	struct v4l2_m2m_dev *m2m_dev;
 	spinlock_t sess_lock;		/* @sessions, session states */
 	struct list_head sessions;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
index 58a714b3dbaa..f6dba09def60 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
@@ -70,6 +70,36 @@ int av1e_hfi_send_sys_init(struct av1e_core *core)
 	return 0;
 }
 
+#define AV1E_HFI_DEBUG_LOG_ALL		(HFI_DEBUG_LOG_ERROR | HFI_DEBUG_LOG_FATAL | \
+					 HFI_DEBUG_LOG_PERF | HFI_DEBUG_LOG_HIGH | \
+					 HFI_DEBUG_LOG_MEDIUM | HFI_DEBUG_LOG_LOW)
+
+/*
+ * Send the firmware log level mask (fw_dbg_msg_mask_req, set through debugfs),
+ * ERROR and FATAL when it has no known level. No host interrupt is raised
+ * here, the firmware picks the packet up together with the next command that
+ * rings the doorbell.
+ */
+int av1e_hfi_send_dbg_msg_level(struct av1e_core *core)
+{
+	u32 dbg_msg_mask;
+
+	lockdep_assert_held(&core->lock);
+
+	dbg_msg_mask = core->fw_dbg_msg_mask_req & AV1E_HFI_DEBUG_LOG_ALL;
+	if (!dbg_msg_mask)
+		dbg_msg_mask = HFI_DEBUG_LOG_ERROR | HFI_DEBUG_LOG_FATAL;
+
+	return av1e_hfi_send_cmd_prop(core, HFI_PROP_DEBUG_LOG_LEVEL, dbg_msg_mask, 0);
+}
+
+int av1e_hfi_send_dbg_config(struct av1e_core *core, u32 dbg_config)
+{
+	lockdep_assert_held(&core->lock);
+
+	return av1e_hfi_send_cmd_prop(core, HFI_PROP_DEBUG_CONFIG, dbg_config, 0);
+}
+
 int av1e_hfi_send_multi_payload(struct av1e_core *core, u32 cmd_prop, const void *payload,
 				u32 sess_id)
 {
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
index 517da38dffab..5230fa10ed3d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
@@ -18,5 +18,7 @@ int av1e_hfi_send_cmd_buffer(struct av1e_core *core, u32 buf_type, bool secure,
 int av1e_hfi_send_start_fence(struct av1e_core *core, u32 fence_id);
 int av1e_hfi_send_close_fence(struct av1e_core *core, u32 fence_id, u32 sync_id, u32 sync_flags);
 int av1e_hfi_send_sys_init(struct av1e_core *core);
+int av1e_hfi_send_dbg_msg_level(struct av1e_core *core);
+int av1e_hfi_send_dbg_config(struct av1e_core *core, u32 dbg_config);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index b950648fa5da..cd63b4086054 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -91,6 +91,21 @@
 #define HFI_VIDEO_ARCH_LX				0x1
 #define HFI_VIDEO_ARCH_DX				0x2
 
+#define HFI_PROP_DEBUG_CONFIG				0x0300000a
+#define HFI_DEBUG_CONFIG_DEFAULT			0x00000000
+#define HFI_DEBUG_CONFIG_CLRDBGQ			0x00000001
+#define HFI_DEBUG_CONFIG_WFI				0x00000002
+#define HFI_DEBUG_CONFIG_ARM9WD				0x00000004
+
+#define HFI_PROP_DEBUG_LOG_LEVEL			0x0300000b
+#define HFI_DEBUG_LOG_NONE				0x00000000
+#define HFI_DEBUG_LOG_ERROR				0x00000001
+#define HFI_DEBUG_LOG_FATAL				0x00000002
+#define HFI_DEBUG_LOG_PERF				0x00000004
+#define HFI_DEBUG_LOG_HIGH				0x00000008
+#define HFI_DEBUG_LOG_MEDIUM				0x00000010
+#define HFI_DEBUG_LOG_LOW				0x00000020
+
 #define HFI_CODEC_DECODE_AVC				1
 #define HFI_CODEC_ENCODE_AVC				2
 #define HFI_CODEC_DECODE_HEVC				3
@@ -221,6 +236,13 @@ struct av1e_hfi_buffer {
 	u32 reserved[5];
 };
 
+/* struct hfi_debug_header */
+struct av1e_hfi_debug_header {
+	u32 size;
+	u32 debug_level;
+	u32 reserved[2];
+};
+
 /* HFI_CMD_START_ACTIVE_FENCE_PACKET */
 struct av1e_hfi_cmd_start_active_fence {
 	u32 size;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index 5ac48efcc42f..75a47e5f8b31 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -92,6 +92,8 @@ int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_
 	case HFI_CMD_STOP:
 		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
 		break;
+	case HFI_PROP_DEBUG_CONFIG:
+	case HFI_PROP_DEBUG_LOG_LEVEL:
 	case HFI_PROP_DX_ARCH_VERSION:
 	case HFI_PROP_PROFILE:
 	case HFI_PROP_LEVEL:
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
index e25265e26178..2735203ffc18 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -169,6 +169,11 @@ int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *rea
 	return av1e_hfi_iface_read(core, AV1E_IFACEQ_MSGQ, buf, buf_size, read_len);
 }
 
+int av1e_hfi_dbgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len)
+{
+	return av1e_hfi_iface_read(core, AV1E_IFACEQ_DBGQ, buf, buf_size, read_len);
+}
+
 /* Free bytes in the CmdQ, as av1e_hfi_queue_try_write() counts them */
 u32 av1e_hfi_cmdq_space(struct av1e_core *core)
 {
@@ -232,7 +237,8 @@ int av1e_hfi_queues_allocate(struct av1e_core *core)
 
 	hfi->cmd_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
 	hfi->msg_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
-	if (!hfi->cmd_scratch || !hfi->msg_scratch) {
+	hfi->dbg_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
+	if (!hfi->cmd_scratch || !hfi->msg_scratch || !hfi->dbg_scratch) {
 		av1e_hfi_queues_deallocate(core);
 		return -ENOMEM;
 	}
@@ -298,8 +304,10 @@ void av1e_hfi_queues_deallocate(struct av1e_core *core)
 
 	kfree(hfi->cmd_scratch);
 	kfree(hfi->msg_scratch);
+	kfree(hfi->dbg_scratch);
 	hfi->cmd_scratch = NULL;
 	hfi->msg_scratch = NULL;
+	hfi->dbg_scratch = NULL;
 
 	if (hfi->alloc_kva)
 		dma_free_attrs(core->dev, hfi->alloc_size, hfi->alloc_kva,
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
index fcc926f34b6b..dae7da42e424 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
@@ -12,6 +12,7 @@ int av1e_hfi_queues_allocate(struct av1e_core *core);
 void av1e_hfi_queues_init(struct av1e_core *core);
 void av1e_hfi_queues_deallocate(struct av1e_core *core);
 int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len);
+int av1e_hfi_dbgq_read(struct av1e_core *core, void *buf, u32 buf_size, u32 *read_len);
 u32 av1e_hfi_cmdq_space(struct av1e_core *core);
 int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
index ff0581fa321e..359e267ac1e5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -124,6 +124,40 @@ int av1e_hfi_handle_sys_init_resp(struct av1e_core *core)
 	return err;
 }
 
+/* Drain the firmware debug queue into the kernel log */
+int av1e_hfi_process_dbg_queue(struct av1e_core *core)
+{
+	struct av1e_hfi_debug_header *hdr = (void *)core->hfi.dbg_scratch;
+	char *dbg_data = (char *)core->hfi.dbg_scratch;
+	u32 read_len;
+	int ret;
+
+	/* Until the queue is empty, a failed boot may have logged before the level is set */
+	for (;;) {
+		/* One byte is kept for the NUL */
+		ret = av1e_hfi_dbgq_read(core, hdr, AV1E_HFI_SCRATCH_SIZE - 1, &read_len);
+		if (ret == -ENODATA)
+			return 0;
+		if (ret) {
+			dev_err_ratelimited(core->dev, "DbgQ read failed %d\n", ret);
+			return ret;
+		}
+
+		if (read_len < sizeof(*hdr)) {
+			dev_err_ratelimited(core->dev, "debug packet too short %u\n", read_len);
+			continue;
+		}
+
+		/* Null terminate at the length that was checked, not at hdr->size */
+		dbg_data[read_len] = '\0';
+
+		dev_dbg(core->dev, "FW_MSG:<0x%x:0x%x>: %s\n", read_len, hdr->debug_level,
+			dbg_data + sizeof(*hdr));
+	}
+
+	return 0;
+}
+
 /* Drain the MsgQ and dispatch each packet */
 void av1e_hfi_process_msg_queue(struct av1e_core *core)
 {
@@ -182,12 +216,15 @@ irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
 {
 	struct av1e_core *core = data;
 
-	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events))
+	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events)) {
 		av1e_vpu_handle_sfr(core);
+		av1e_hfi_process_dbg_queue(core);
+	}
 
 	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events)) {
 		av1e_session_process_fence(core);
 		av1e_hfi_process_msg_queue(core);
+		av1e_hfi_process_dbg_queue(core);
 	}
 
 	return IRQ_HANDLED;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
index a18db340f408..bce77e676b0a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.h
@@ -11,6 +11,7 @@
 struct av1e_core;
 
 int av1e_hfi_handle_sys_init_resp(struct av1e_core *core);
+int av1e_hfi_process_dbg_queue(struct av1e_core *core);
 void av1e_hfi_process_msg_queue(struct av1e_core *core);
 irqreturn_t av1e_hfi_isr(int irq, void *data);
 irqreturn_t av1e_hfi_isr_handler(int irq, void *data);
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 00a70426f9db..b7ad007b56fe 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/debugfs.h>
 #include <linux/dma-mapping.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/interconnect.h>
@@ -211,6 +212,8 @@ static void av1e_remove(struct platform_device *pdev)
 	if (!core)
 		return;
 
+	debugfs_remove_recursive(core->debugfs);
+
 	/* No new open or ioctl, files already open only get to close */
 	video_unregister_device(core->vdev_enc);
 
@@ -317,6 +320,11 @@ static int av1e_probe(struct platform_device *pdev)
 	/* From here on the core is freed by the last v4l2_device_put() */
 	core->v4l2_dev.release = av1e_v4l2_release;
 
+	/* HFI_DEBUG_LOG_* and HFI_DEBUG_CONFIG_* masks, sent at the next core boot */
+	core->debugfs = debugfs_create_dir("av1e", NULL);
+	debugfs_create_x32("fw_log_level", 0600, core->debugfs, &core->fw_dbg_msg_mask_req);
+	debugfs_create_x32("fw_debug_config", 0600, core->debugfs, &core->fw_dbg_config);
+
 	return 0;
 
 err_m2m_release:
-- 
2.43.0

