Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533369;
	b=Ps73ARvkG0bmi0zTYypm5ystD5ejhaaqSicK8ye/OsTEblbGSKnBMeOXfU0lbVXjwUL7
	 xQp3dFRLF3O4lMgoW2W4G7LMSh8lq8cMQLejY03nPJ9R+UJhRZ5UEnX3e1t3rlQvH2k63
	 /pEayBSROJD2/mphPN8Qv5zpADa2hhVGmdKSxFYG/2hgcTPgexWTp34Db2/p/YjsarSaf
	 AfeCZ719qwPm2HYYJFpQctPOYYnVxohMhqtu7BRL85aRrx4RBZNGDBD2aOBd6kB96Bz7S
	 B4HLFJui8vf+/whULZVjCIUh4nubcD7QoHp3Kv/G5fnfLTIS1+Jl9vTXASZsl8zli2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dxGQRDk8pOmzqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=;
	b=xnBILfZ0XBwbtutiEM1BwRBbGBAGfPUGxf4dzPX8FcnGnnSiswUMaFmZMgQMowXGaDyx
	 xp/nnUDUCo7ki3TT7qHZ793E+NlFZLdhZX6QMmb9r+n7nvh0/gyZJULfnQtRgBbFtbBHD
	 trdOTpp6EIX1BWmcLuZ6U9qhe+P44q2u2uoZoBFyWSLb7n9XSlWH80XcY1MWHk1vJf3W7
	 1RKeqWymdh1PB5NnFL3hsi9rDP9V7u1snK2fAN69PYr31i3G/K4YH3gSpxkHbivdO5AHB
	 //PCSGLFyWufrTw5hYkSF5Fu8iF2/r8M8oYaakDrJlGhLdvHHmsO2YdtzX7qgIYMtXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="k/ii7okk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YipMyG80;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EA9606B972
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EA9606B972
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k/ii7okk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YipMyG80
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ViN2713787
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dxGQRDk8pOm
	zqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=; b=k/ii7okkmpR1lOJZ+CFzySbKfwN
	OQExxiyWXIC/qPjaqjP7UNAQ+82GJmlTkv1Ix+hJTeRhXd8rtuEpwFOC/zF0gKrY
	1Z5n1IBwXyyRmXrJaYUvHIdhKWzBmPNXVX5ox8mOU5JJf6A4pP87EW6TBcKgfZbp
	faS4clkiSU+zhqIfKPdQLl7o+0v7owmmYLiFdWA5TPeJ40W0ylhww2v4ciP8nUY5
	vbBihe3+Gr8kHLa9RzORLoNUs1GUPvjNb0yQXAIZfhJNxjCemWc6dNsAutrAT2vn
	bf3bsv11J5ikMyFl70qukMOcban/PFTvDaiZHZZxb8BJ8KR7eqoiXb/2OAw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu6hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18222475ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533367; x=1798138167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxGQRDk8pOmzqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=;
        b=YipMyG80btx8nNaEXPl1+HWYfakP7VgsylO+4mEbryp+QzfWQauFEWYtfRsztJ46OO
         LTJEHuT8febNDJlF+z9FyFVxL01NuA6RyqaAvGljqROXrKLE8mcn+xQZUboBvYTV9gxr
         KVQtUkfLQM/sM3ozE/BcG8iVq1xA1fJKvdURNW20ngFF8EY0KfLpsiL+fJnfYSpB1pDq
         t5fwhV4u/ohocQWV5EsswQDxvmLMC21yMB06X2ElJPInD/tty0xs0iHOmOHUWaNPeanh
         OWdNvJjcwrRGElsvzzpfvRUoHdwU23n10ILWGvAlKpW6En6FSIiomyz8Pbbkk9Ewaaas
         KcAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533367; x=1798138167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxGQRDk8pOmzqQ4roni0h69BVdS6OZzfZ56nfe6HgR8=;
        b=fsFDhTqZb9KpsRrcF1BuTFrPluo1M4XaMlp6WUwbXhzwacfeNp+p10Jvfxx57hCF57
         euJEtx5LvzSXBR8Pk7pmseJRD/ZI1Mk1AEkl6rmBm/w7A3js4p03kdUxy1w3eNW3GdJd
         t1h/Dbt0NDjn7qf/7p5hTT+VBa0Pmfie8Z7UPyYIovWx6zhdWkFWwkbiLAszb06vHne4
         x6VwiE3luTMqHqziW91AoTnqgf+SyS0MO/FAnt1wriAJN0zLygAhJTIsUd4D4AJxq2bA
         qTTbgG3J6mhfKpopVgA9UZgZiI/h1+poDfw5pu3FVSNwCOS4/Xnb/oA8KCX7hJx3p8j1
         HHsQ==
X-Forwarded-Encrypted: i=1; AL+hErEMtRdproKQRxgV8Jrse8kKG8NwpfLiQJh43lkxAy5u2uEp4dfOUjZsrRKoAq9Yma5EPb1AF0aEEWQIB9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGboUL50+qwMAuvU07VkQxUaI/IR5bjwuTNRo81zRB+N2ZUL9w
	ZJOmu03Jv1WxXPbY4eBB4GWfTaYpMqBrJXnIZgkb/aPtihKt80whxi+WTBW/QEke3F4ggiaNxJS
	3wQP3x2k76ERUaCUEOHq+5wIgyPa1ykwQhECSS5BwrquEKa0Q7f8DOfDEeXsCI0kC9AU=
X-Gm-Gg: AZFdTZegAirSmSjf9nt36MKljM0WycDwb600VbF1qircs4tL/+bQ3Tec86I9oDfZnT7
	M+xoMZcCmMxlh/Kl1WlcPY869F+4ZiA1qP32rwW7geR0K95XllLsZ06bA7wFeD9pJNgC9cvRrxh
	FG/oCTp9flcPIic3AZPDGkSBqlqh4F5IyJQTGrofxCAJFw1UE6WJ7R5m/pMOQktjoQ2NPPIcvMV
	YSLx7/FVYXIEz86YcS47WZ5T6rPxkzpdgCFk1je5sLdkfH8At9QNoOJefGG3tMoyDWs+kr/s6kk
	dlWQ450X2XDlPbCdMF5y2myRo1FqZBcaNhbfGgJoxQ/aTC1YzjyO0MAAYjQSXZXEJUmbRRY8/GO
	4ZWygxiNoOlHSnq35+q2CHSAKQTL5ydn9pRo6IOtDiQa+vfIN/w2AyKkfjbYpxrdN1TLRVKTGZA
	jgPb6gqaZ8LUAJ
X-Received: by 2002:a17:903:240d:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f54916a5d8mr27470695ad.60.1797533366590;
        Thu, 17 Dec 2026 10:49:26 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f54916a5d8mr27470345ad.60.1797533366033;
        Thu, 17 Dec 2026 10:49:26 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:25 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Subject: [PATCH 23/36] media: qcom: av1e: Return the encoded frames
Date: Fri, 18 Dec 2026 00:16:11 +0530
Message-ID: <20261217184700.2460913-24-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242eb7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=HphQzCWuqiRSbcyzi0UA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: YXAmDyFpma1MokhrokE2FfsLvSnG_Z0L
X-Proofpoint-GUID: YXAmDyFpma1MokhrokE2FfsLvSnG_Z0L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX73qdLYcGdvz8
 Vk5gPxJ9NyCinLzFlycYWYtEuUPYPtU3RhB/0TyW1ceV6BYzrh/gmuGAI3udUb8ZfFN8TvWkRTI
 Smt1tbqTfkqBEbdWHsj0dNSbPqGac7yXPN81CykdGZJMioYPVPASvRAgEikGwskbl2RWaG9YQ1t
 MEETmhg5jSWFC/HCLjhPRN1Fo9Lsi/T6UJot+f/KOuJ90RY2oqegHMgnTwvGslQiv2WR5UccUtv
 4wfa3kxmydOPYbB9hnU4ZcqtrFhd3nPvwvSV2A+3AKTB9wGEr1E3yhICyKlnnzW5jFCM+3CsAq0
 3wVvgNU5D2IS0n0ZYkeau8RtKNA56+m0g5vdn1gA43hYozHJBriLF/ZuNDO7QzPCujwKUDypGff
 8kuuz4S6F3Gf77xMWBI4/9rqZIiumN54pAq3MzYdka+Q3xHJefas262oxwga45/l1NX2yG6TweZ
 q6a0P2AlOeU5AGw8nPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyYs8Dq2nIF3x
 /XCeyG9E3q5CwinUBUvq82M7Ir3Y0dNzNaiHyZR8SS1JHUCcinw7DAQ1ojYv2PdGttAFL1pC95V
 wy61k3zdJeWWHHbGBtjrN4Egw26ykO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

The firmware answers each frame with the output buffer, the offset and
length of the bitstream in it, the picture type and the input buffers it
released. Look the buffers up by address, or by the frame tag for an
input the firmware does not name, and complete them.

The firmware output is a frame with a temporal delimiter of its own,
while the CAPTURE buffer must hold a full temporal unit of the low
overhead OBU format with the sequence header on key frames. When a
frame comes back, add a temporal delimiter unless the firmware put one
in, and on key frames the sequence header that
HFI_CMD_SESSION_GET_SEQ_HEADER returned at start, with the frame moved
behind them. The headers can't be written in front at submit with the
output offset: the firmware starts its output there with a temporal
delimiter, which splits the frame into a second temporal unit. An
imported DMABUF is bracketed with CPU access. Key, P and B frames are
flagged from the picture type.

A returned frame frees a slot in the firmware pipeline, so try to run the
next job from a work item: the IRQ thread must not send commands.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 .../platform/qcom/av1e/av1e_hfi_defines.h     |   8 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |   1 +
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 318 ++++++++++++++++++
 3 files changed, 327 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index 8ddc98d0a7ae..b950648fa5da 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -179,6 +179,14 @@
 #define HFI_SYNC_FLAGS_SET_COMPLETED_FENCE_ID		0x1
 #define HFI_SYNC_FLAGS_NEED_PREEMPTION			0x2
 
+#define HFI_PICTURE_TYPE_IDR				0x00000001
+#define HFI_PICTURE_TYPE_P				0x00000002
+#define HFI_PICTURE_TYPE_B				0x00000004
+#define HFI_PICTURE_TYPE_I				0x00000008
+#define HFI_PICTURE_TYPE_CRA				0x00000010
+#define HFI_PICTURE_TYPE_BLA				0x00000020
+#define HFI_PICTURE_TYPE_NOSHOW				0x00000040
+
 /* struct hfi_header */
 struct av1e_hfi_header {
 	u32 size;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 3e7f24323ead..00a70426f9db 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -362,3 +362,4 @@ module_platform_driver(qcom_av1e_driver);
 MODULE_DESCRIPTION("Qualcomm AV1 encoder driver");
 MODULE_FIRMWARE("qcom/vpu/qcav1e8480.mbn");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("DMA_BUF");
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 8e84066d013c..c4041f2368f8 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -21,8 +21,10 @@
  * overhead format) per buffer.
  */
 
+#include <linux/dma-buf.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 #include <media/v4l2-fh.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mem2mem.h>
@@ -54,6 +56,13 @@
 /* Frames queued to the FW per session */
 #define AV1E_MAX_INFLIGHT		8
 
+/* HFI_INPUT_NOT_RELEASED: the FW has not released the input buffer */
+#define AV1E_INPUT_NOT_RELEASED		0xffffffff
+
+/* AV1 spec 6.2.2 obu_type */
+#define AV1_OBU_SEQUENCE_HEADER		1
+#define AV1_OBU_TEMPORAL_DELIMITER	2
+
 struct av1e_buf {
 	struct v4l2_m2m_buffer m2m;
 	struct list_head list;
@@ -73,6 +82,7 @@ struct av1e_buf {
  *	It is the crop bounds, @crop is what gets encoded.
  * @dst_min_size: CAPTURE sizeimage the FW needs for the OUTPUT format.
  * @closing: release in progress, no new job is started.
+ *	The IRQ thread must not queue @work either.
  */
 struct av1e_inst {
 	struct v4l2_fh fh;
@@ -80,6 +90,7 @@ struct av1e_inst {
 	struct mutex lock;		/* see @lock */
 	spinlock_t buf_lock;		/* see @buf_lock */
 	struct av1e_session sess;
+	struct work_struct work;
 
 	struct v4l2_pix_format_mplane fmt_src;
 	struct v4l2_pix_format_mplane fmt_dst;
@@ -216,6 +227,298 @@ static int av1e_set_src_fmt(struct av1e_inst *inst, u32 width, u32 height)
 	return 0;
 }
 
+static void av1e_queue_work(struct av1e_inst *inst)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (!inst->closing)
+		schedule_work(&inst->work);
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+}
+
+static struct av1e_buf *av1e_find_buf(struct list_head *head, u32 daddr, u32 tag, bool by_tag)
+{
+	struct av1e_buf *buf;
+
+	list_for_each_entry(buf, head, list) {
+		if (by_tag ? buf->tag == tag : buf->daddr == daddr)
+			return buf;
+	}
+
+	return NULL;
+}
+
+/* The OUTPUT buffer by its Y address, as av1e_device_run() sent it */
+static struct av1e_buf *av1e_find_src(struct av1e_inst *inst, u32 y_addr)
+{
+	struct av1e_buf *buf;
+
+	list_for_each_entry(buf, &inst->src_inflight, list) {
+		if (buf->daddr + buf->m2m.vb.vb2_buf.planes[0].data_offset == y_addr)
+			return buf;
+	}
+
+	return NULL;
+}
+
+/* Total length of the OBU at @p including header and size, 0 if unknown */
+static u32 av1e_obu_len(const u8 *p, u32 len)
+{
+	u32 hdr = 1, i;
+	u64 size = 0;
+
+	if (!len || !(p[0] & 0x02))
+		return 0;
+
+	if (p[0] & 0x04)
+		hdr++;
+
+	for (i = 0; i < 8; i++) {
+		if (hdr + i >= len)
+			return 0;
+		size |= (u64)(p[hdr + i] & 0x7f) << (7 * i);
+		if (!(p[hdr + i] & 0x80))
+			break;
+	}
+
+	if (i == 8 || hdr + i + 1 + size > len)
+		return 0;
+
+	return hdr + i + 1 + size;
+}
+
+static u8 av1e_obu_type(const u8 *p)
+{
+	return (p[0] >> 3) & 0xf;
+}
+
+static const u8 av1e_td_obu[] = { 0x12, 0x00 };
+
+/*
+ * CPU access to a CAPTURE buffer. An imported DMABUF is bracketed so the
+ * exporter can sync caches. Returns the mapping, NULL if there is none.
+ */
+static u8 *av1e_cap_begin_cpu(struct av1e_inst *inst, struct vb2_buffer *vb,
+			      enum dma_data_direction dir)
+{
+	struct dma_buf *dbuf = NULL;
+	u8 *vaddr;
+	int ret;
+
+	if (vb->memory == VB2_MEMORY_DMABUF)
+		dbuf = vb->planes[0].dbuf;
+
+	if (dbuf) {
+		ret = dma_buf_begin_cpu_access(dbuf, dir);
+		if (ret) {
+			dev_err_ratelimited(inst->core->dev,
+					    "session %u: CAPTURE %u CPU access failed %d\n",
+					    inst->sess.id, vb->index, ret);
+			return NULL;
+		}
+	}
+
+	vaddr = vb2_plane_vaddr(vb, 0);
+	if (!vaddr) {
+		dev_err_ratelimited(inst->core->dev, "session %u: CAPTURE %u has no mapping\n",
+				    inst->sess.id, vb->index);
+		if (dbuf)
+			dma_buf_end_cpu_access(dbuf, dir);
+	}
+
+	return vaddr;
+}
+
+static void av1e_cap_end_cpu(struct vb2_buffer *vb, enum dma_data_direction dir)
+{
+	if (vb->memory == VB2_MEMORY_DMABUF)
+		dma_buf_end_cpu_access(vb->planes[0].dbuf, dir);
+}
+
+/*
+ * Build the AV1 stream from the FW output: every temporal unit starts with a
+ * temporal delimiter and a key frame carries the sequence header returned by
+ * HFI_CMD_SESSION_GET_SEQ_HEADER, unless the FW already put them in. The
+ * result is moved to the start of the buffer. Returns the new length, 0 if
+ * the headers don't fit.
+ *
+ * The headers can't be written in front of the frame at submit: the FW
+ * starts its output at the output offset with a temporal delimiter of its
+ * own, which would split the frame from them into a second temporal unit.
+ */
+static u32 av1e_fixup_bitstream(struct av1e_inst *inst, u8 *base, u32 cap, u32 offset,
+				u32 len, bool key)
+{
+	struct av1e_seq_hdr *seq = &inst->sess.seq_hdr;
+	u32 td_len = 0, seq_len = 0, seq_skip = 0, hdr_len, payload, total;
+	const u8 *seq_data = seq->buff.kva;
+	u8 *data = base + offset;
+	bool has_seq = false;
+
+	if (!len)
+		return 0;
+
+	dev_dbg(inst->core->dev, "session %u: fw output %u bytes at %u: %*ph\n",
+		inst->sess.id, len, offset, (int)min_t(u32, len, 16), data);
+
+	/* Keep a FW temporal delimiter of any length, the size can be padded */
+	if (av1e_obu_type(data) == AV1_OBU_TEMPORAL_DELIMITER)
+		td_len = av1e_obu_len(data, len);
+
+	if (len > td_len)
+		has_seq = av1e_obu_type(data + td_len) == AV1_OBU_SEQUENCE_HEADER;
+
+	if (key && !has_seq && seq_data) {
+		seq_len = READ_ONCE(seq->len);
+		if (seq_len && av1e_obu_type(seq_data) == AV1_OBU_TEMPORAL_DELIMITER)
+			seq_skip = av1e_obu_len(seq_data, seq_len);
+		seq_len = seq_len > seq_skip ? seq_len - seq_skip : 0;
+	}
+
+	payload = len - td_len;
+	hdr_len = td_len ?: sizeof(av1e_td_obu);
+	total = hdr_len + seq_len + payload;
+	if (total > cap) {
+		dev_warn_ratelimited(inst->core->dev,
+				     "session %u: no room for OBU headers (%u > %u)\n",
+				     inst->sess.id, total, cap);
+		return 0;
+	}
+
+	/* The FW TD lands below its payload, so it moves first */
+	if (td_len)
+		memmove(base, data, td_len);
+	memmove(base + total - payload, data + td_len, payload);
+	if (!td_len)
+		memcpy(base, av1e_td_obu, sizeof(av1e_td_obu));
+	if (seq_len)
+		memcpy(base + hdr_len, seq_data + seq_skip, seq_len);
+
+	return total;
+}
+
+/*
+ * Run av1e_fixup_bitstream() on the CAPTURE buffer. Returns the payload, 0 if
+ * the buffer can't be accessed by the CPU.
+ */
+static u32 av1e_finish_bitstream(struct av1e_inst *inst, struct vb2_v4l2_buffer *vbuf, u32 cap,
+				 u32 offset, u32 len, bool key)
+{
+	struct vb2_buffer *vb = &vbuf->vb2_buf;
+	u8 *vaddr;
+
+	vaddr = av1e_cap_begin_cpu(inst, vb, DMA_BIDIRECTIONAL);
+	if (!vaddr)
+		return 0;
+
+	len = av1e_fixup_bitstream(inst, vaddr, cap, offset, len, key);
+	av1e_cap_end_cpu(vb, DMA_BIDIRECTIONAL);
+
+	return len;
+}
+
+static void av1e_frame_done(struct av1e_session *sess,
+			    const struct av1e_hfi_cmd_encode_frame_done *done, bool error)
+{
+	struct av1e_inst *inst = sess->priv;
+	struct av1e_buf *src = NULL, *dst = NULL;
+	enum vb2_buffer_state state;
+	u32 released, len;
+	unsigned long flags;
+	bool key, miss = false;
+
+	/* Slot 1 is Y and slot 3 UV, slot 0 (metadata) is not sent */
+	if (done->input_released[1] != AV1E_INPUT_NOT_RELEASED)
+		released = done->input_released[1];
+	else if (done->input_released[3] != AV1E_INPUT_NOT_RELEASED)
+		released = done->input_released[3] - sess->yuv_req.size[1];
+	else
+		released = AV1E_INPUT_NOT_RELEASED;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (done->output_buffer) {
+		dst = av1e_find_buf(&inst->dst_inflight, done->output_buffer, 0, false);
+		if (dst) {
+			list_del_init(&dst->list);
+			inst->num_dst_inflight--;
+		}
+	}
+
+	if (released != AV1E_INPUT_NOT_RELEASED) {
+		src = av1e_find_src(inst, released);
+		if (!src) {
+			miss = true;
+			src = av1e_find_buf(&inst->src_inflight, 0, done->tag, true);
+		}
+		if (src) {
+			list_del_init(&src->list);
+			inst->num_src_inflight--;
+		}
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+
+	dev_dbg(inst->core->dev,
+		"session %u: done tag %u pic 0x%x out 0x%x+%u len %u in 0x%x skip %u err %d\n",
+		sess->id, done->tag, done->picture_type, done->output_buffer, done->start_offset,
+		done->output_len, released, done->skip_frame, error);
+
+	if (done->output_buffer && !dst)
+		dev_warn_ratelimited(inst->core->dev, "session %u: unknown output 0x%x\n",
+				     sess->id, done->output_buffer);
+	if (miss)
+		dev_warn_ratelimited(inst->core->dev, "session %u: unknown input 0x%x, tag %u\n",
+				     sess->id, released, done->tag);
+
+	state = error ? VB2_BUF_STATE_ERROR : VB2_BUF_STATE_DONE;
+
+	if (src) {
+		src->m2m.vb.sequence = inst->sequence_out++;
+		vb2_buffer_done(&src->m2m.vb.vb2_buf, state);
+	}
+
+	if (dst) {
+		struct vb2_v4l2_buffer *vbuf = &dst->m2m.vb;
+		u32 cap = vb2_plane_size(&vbuf->vb2_buf, 0);
+
+		key = done->picture_type & (HFI_PICTURE_TYPE_IDR | HFI_PICTURE_TYPE_I);
+		len = done->output_len;
+		if (error) {
+			len = 0;
+		} else if ((u64)done->start_offset + len > cap) {
+			dev_warn_ratelimited(inst->core->dev,
+					     "session %u: output %u+%u past the %u byte buffer\n",
+					     sess->id, done->start_offset, len, cap);
+			len = 0;
+			state = VB2_BUF_STATE_ERROR;
+		}
+
+		vbuf->vb2_buf.planes[0].data_offset = 0;
+		if (len) {
+			len = av1e_finish_bitstream(inst, vbuf, cap, done->start_offset, len, key);
+			if (!len)
+				state = VB2_BUF_STATE_ERROR;
+		}
+
+		vb2_set_plane_payload(&vbuf->vb2_buf, 0, len);
+		vbuf->flags &= ~(V4L2_BUF_FLAG_KEYFRAME | V4L2_BUF_FLAG_PFRAME |
+				 V4L2_BUF_FLAG_BFRAME);
+		/* A skipped frame (no output) is neither */
+		if (len && key)
+			vbuf->flags |= V4L2_BUF_FLAG_KEYFRAME;
+		else if (len && (done->picture_type & HFI_PICTURE_TYPE_B))
+			vbuf->flags |= V4L2_BUF_FLAG_BFRAME;
+		else if (len)
+			vbuf->flags |= V4L2_BUF_FLAG_PFRAME;
+		vbuf->vb2_buf.timestamp = ((u64)done->pts_hi << 32) | done->pts_lo;
+		vbuf->field = V4L2_FIELD_NONE;
+		vbuf->sequence = inst->sequence_cap++;
+		vb2_buffer_done(&vbuf->vb2_buf, state);
+	}
+
+	av1e_queue_work(inst);
+}
+
 /* Atomic context, core->sess_lock held */
 static void av1e_session_err(struct av1e_session *sess)
 {
@@ -228,6 +531,7 @@ static void av1e_session_err(struct av1e_session *sess)
 }
 
 static const struct av1e_session_ops av1e_session_ops = {
+	.frame_done = av1e_frame_done,
 	.error = av1e_session_err,
 };
 
@@ -351,6 +655,18 @@ static void av1e_device_run(void *priv)
 	v4l2_m2m_job_finish(inst->core->m2m_dev, ctx);
 }
 
+/*
+ * Re-scheduling. Runs from a work item so that neither the IRQ thread nor the
+ * device_run path sends commands with each other's locks.
+ */
+static void av1e_work(struct work_struct *work)
+{
+	struct av1e_inst *inst = container_of(work, struct av1e_inst, work);
+	struct v4l2_m2m_ctx *ctx = inst->fh.m2m_ctx;
+
+	v4l2_m2m_try_schedule(ctx);
+}
+
 const struct v4l2_m2m_ops av1e_m2m_ops = {
 	.device_run = av1e_device_run,
 	.job_ready = av1e_job_ready,
@@ -833,6 +1149,7 @@ static int av1e_open(struct file *filp)
 	spin_lock_init(&inst->buf_lock);
 	INIT_LIST_HEAD(&inst->src_inflight);
 	INIT_LIST_HEAD(&inst->dst_inflight);
+	INIT_WORK(&inst->work, av1e_work);
 	inst->timeperframe.numerator = 1;
 	inst->timeperframe.denominator = AV1E_DEF_FPS;
 
@@ -875,6 +1192,7 @@ static int av1e_close(struct file *filp)
 	spin_lock_irqsave(&inst->buf_lock, flags);
 	inst->closing = true;
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
+	cancel_work_sync(&inst->work);
 
 	/* Waits for a running job and stops the session */
 	mutex_lock(&inst->lock);
-- 
2.43.0

