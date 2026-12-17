Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533350;
	b=e9cgdHvA9OmZ9I2UGx55nlPj8REQM3cfUaBYQM4SkP3fN1M4LXb54TG5ViVnSeljaWwf
	 xIjkl5fkBVK7VtDF/NRqr6usKVY9i7xBBoCaLH2S39ItnShacB64c4l2TEUQdqckZt0Yq
	 DowWCpxq5CwKRnvFv8zla8khCpK0zQO8Dc5iFE+LT7708pzFqaw+xWR6Q3lL9T4A1Zfjp
	 BXf5+XVWxFdqVl0kK1dl00UhFtBK/gqn4ZBUvF6R2p+WN32NfOIq04lvr2awHBO2KhRZ0
	 /TrOOJBNUSVq5do9LoaJiNNwYbtAYAFy80b6ozNrEOt7dfWuk98FOt6cZGRK5w15uwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D/ZOAtCsBcFSVDSOCW0VUWL5ywZoz5DM7lHzmoLCZJs=;
	b=u2Qh6E/SXfyG6i83IU+SZLz+NFLDwUmkQQ6rE1Dw5Q9zXqOrjEBhDdK+qdda5v3Z2Biw
	 dM0SrUznNgfbiOKdQoIyL7NRrBjTFIUR5r7uky2h5uEwkeRsGMYv9hT4UPEqyZTmTnbR/
	 e+e2F+cwMGF9mjKOC/sELz6zgeCHoVsyoCTV214jIzuL79fRIlG8dNB14MulLYxB+vs7T
	 68G7PXEcqFCxXzYwBbBFSgzEoxPqd+EknuATWz5hwReJ4tynrH9pt5ufib7yCXwEm+rFb
	 mwnpXjCN21Tfpxw4kGdDsrBooAodAnx3iWbk4Zrqm14gSpBiNi5PLz1/OGpa7N6PYcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObLP70di;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cRvvb4UF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1760060A2609
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1760060A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObLP70di;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cRvvb4UF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Z9k1801396
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D/ZOAtCsBcF
	SVDSOCW0VUWL5ywZoz5DM7lHzmoLCZJs=; b=ObLP70di4S0EINZW95VX+iyNYB2
	HQeClLVaBp3nBQe+1kWvkP6Bc4wXYCt8qot/uQtIW+Goz5jPnSj1ApbBoQr1JbPc
	TUxEoHPVrWq32DHg5xbmvFWx0GRfAaD0GtMhuF0JND+65pmXaqDXC6IU2+1JvDpe
	S7i63BHkfSuSeJM2+hkDAT9M6c8R0TPTKYkJgHPpeh+IdxZXpflvxTKpkNOAXkuF
	hZIVmC0PaCTAKZWmD/lWcqWO6UPrEh8ZWMtjVkFPBBESle5xys8K+4tiD2qCup0T
	BSvMy2cgZem7orD6wj1VOOsVzxzn/agnD4nnPWTlB5OFPDgjNgRA6pziHyw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rxhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso9559365ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533348; x=1798138148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D/ZOAtCsBcFSVDSOCW0VUWL5ywZoz5DM7lHzmoLCZJs=;
        b=cRvvb4UFTTPOegMMwtn8WZQblfHg8/2fgi6aKEvYCKDUnR6gDO2wNeDmWqbAI2q40L
         oi2OCabfzGLSgKj0Q7HkDs4q2WyWbPvQzgQvZfHCSxLiYq1JCAWTqzVOdBJeppVlxkpr
         pPvSwAp4KgMB/naePUvVoaXhDQgc0z/ivp2XedB6EfabJMU6JmaTdpJ4/0p9G0vAaYAO
         5hG4DQUSu4Fs/9EZq2LIuXx6YzgeO20vZAviycz962udUTnLbTwv2DXk0JeYyWl6MP23
         Nv7w+Zlp+UA4B3Sps0pxJmeIPDxFgeSr6bh5yEMcacQJcvykvHm/fqmTWlJVgNuah3rL
         OOIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533348; x=1798138148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D/ZOAtCsBcFSVDSOCW0VUWL5ywZoz5DM7lHzmoLCZJs=;
        b=ZY2DvchKXn8DS7wziuIz1MS3H5IugWe3qyVK9Ge4AK9yDxyCrHv6qXWZfHL410xXyf
         03KHFE+uHarVNO32Cm/ccZexS4tkZk0eg61pw7DRryOcGPteY+rJ+l0ma1cJXLa0Jutg
         OSAUAUYreUViA+hlEWQu4v6SJv9gGCD/BYTelxenwwKy7l6ZEK+EmwYY5aKoX5AFlVF4
         P8mo6Vn7kO0oH+JMXuFO1mM8IP9LZaxfmZYMobtdmMDuSaGXBGF4AkIqBsACWWfLGXed
         4INjUlcQf/3/mHrobLs0XqBjwUGjjrjm0WA95mnVgmUzaU2mrPD2/herQF4GvQ+zvX1u
         HgUw==
X-Forwarded-Encrypted: i=1; AL+hErGOKD9Jafim1LvhtTMpXXbrfo5aRGioc5/Ya1yt9Mfg/5WMmXALpN7si1paS1g8cit/tl2/VPG/84yrFYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uErYuOX+0QQ/70vFH7yndWn02OD8t3dkzxaTWGKOxv34UtJ9eEw
	4HKSgtThj0qWJRYpFuMlmu0JaiA6Gm73bcUe6eP7G4m2ts3eL41U/1lcdJRCznnAmp5SfQJa7Vc
	u7q/kOtlcYvFpqNUAcqbKnjjs0uf81Zq0Tpqr/uSTIphSZymE9NFFf4NB62LsqJ4zpzI=
X-Gm-Gg: AZFdTZck14vF9WaF71+Z6madwbrEgMGbPDqwpgPPX5AcG56qa3yQ+Ff3bwqBydS37Md
	eyrTi6XznfwHIXRmZmLEOz8gIwScmOa8XIF2dGgIsLCweog14XRyruLf0F7Smema1/oOJhheDIx
	AHtn7DlXhmTVd+EbWSlilm73j12WQ+3aGoXyZyNFhO8eYlduwgm2itHqBAELwS/fPO9QpBtI9gZ
	iSnrwZRS0TQG3PoL+0suJg9DTR5dcks2O9v0SQpvIA+KfMs/pogt/SLc09l023CCAzWbAagg8ua
	oVZtfo06lf7Fw/1G6exca3O0KUeXc5uUJqGKEduhyJ6Tk+3AyN88kL7AXTA3RjPJ41DuXj5Z5nX
	ndS1Rd05EZn7n1yLM4U/X1KhimhJnk/a3EvK8afHHSBeb8+9wWzVnaOd48OHB3r8Jy0IhuVgOUo
	EWF3ncukHHbJ8W
X-Received: by 2002:a17:903:2acd:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f548ede731mr25020155ad.66.1797533348202;
        Thu, 17 Dec 2026 10:49:08 -0800 (PST)
X-Received: by 2002:a17:903:2acd:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f548ede731mr25019865ad.66.1797533347521;
        Thu, 17 Dec 2026 10:49:07 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:06 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 20/36] media: qcom: av1e: Configure the encode session
Date: Fri, 18 Dec 2026 00:16:08 +0530
Message-ID: <20261217184700.2460913-21-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 7smxEHxTRDxfUmcfVawPi41oPOKt-rkE
X-Proofpoint-GUID: 7smxEHxTRDxfUmcfVawPi41oPOKt-rkE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5MFTrB8NzgOQ
 v+6gh0rp45doK2pEris5OVJ8U36O0fziVERy46RmvIqWTain+tv5MReP+6kBQtKR3wC4En6JKZ1
 tIuThGDxkiOlAQG26oI7TBShaZ5qJzEAPdY5tkqzB9FkImSnsqU+zNNSxHF6gk8F+HZc4n7EmXx
 dF/N+h9SsehUKnd62CBLbz8Cjy3HuZWL0ZAdzlWJVLQ3e8c5P6J9grhd4IbbxX3et731HtOvDXl
 fHECpuQNMGS5BDL0hH2ZjYQOz//6Petr7vHtZzse5YDVP8ldcmJGLIe4vNyH3IbdX9ZFNvDOGht
 qC7Zzl0rutNXASRTJGtIzCOyFUkxgpPr0op679OjZfBBAXc37zzh8Imu9goD/VpjT0e4pAvXtZX
 QwwVDNkY5Ymhc8wZelyOD3IhdFzfjUf6ba5u1yaK3HZ7lUA7+Dlv8d4e4PZ6+TV9T2Pj8cvN1I+
 8XS0uOl+csxSqMLD4DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyEgLmfkzy9k3
 nrn0TBonbPU0ifoDknpvx31Vyv/TKehRcigKD1eqkqensdPPUbS3aWRrRVSjiVusYYWvSPj3Prd
 9NEEzkpyoxvvXQ6Cp83iLUw/su/20AE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b242ea5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=WS3LD1dfgpUIrljbU4wA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Before START the firmware needs the session configuration: the profile,
level and tier, the frame rate and GOP, the rate control and the QP
range, the input format with its stride and scanline, the bitstream
resolution and two internal buffers (LINE and DPB). It also produces the
AV1 sequence header on request, into a host buffer.

Add struct av1e_session_prop and send it with the internal buffers and
the sequence header request between OPEN and START. The internal buffer
sizes and the reference count follow from the resolution and the GOP in
av1e_calc_buffer_reqs(). The buffers are allocated on start and
freed on stop once the firmware has closed the session. If it did not,
the firmware may still write to them, so they are kept until the core is
reset rather than risk a stray write into reused memory.

The buffer requirements now check the colour format, so av1e_calc_fmt()
fills it in, with the output size.

Record the sequence header length from the GET_SEQ_HEADER response.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  |   3 +
 drivers/media/platform/qcom/av1e/av1e_core.h  |   3 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  51 +++
 .../platform/qcom/av1e/av1e_hfi_packet.c      |  14 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |   1 +
 .../media/platform/qcom/av1e/av1e_session.c   | 398 +++++++++++++++++-
 .../media/platform/qcom/av1e/av1e_session.h   |  51 ++-
 drivers/media/platform/qcom/av1e/av1e_vidc.c  |   7 +-
 8 files changed, 523 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index bb9a9dbf493f..cb4ae834e643 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -18,6 +18,7 @@
 #include "av1e_hfi_command.h"
 #include "av1e_hfi_queue.h"
 #include "av1e_hfi_response.h"
+#include "av1e_session.h"
 #include "av1e_vpu_common.h"
 
 /* Load the firmware and boot the VPU: INIT_VPU, then GET_VPU_INFO */
@@ -222,6 +223,8 @@ void av1e_core_deinit(struct av1e_core *core)
 		av1e_core_set_irq(core, false);
 		av1e_core_vpu_deinit(core);
 		av1e_core_power_off(core);
+		/* The core is in reset, nothing writes to these anymore */
+		av1e_session_free_dead_bufs(core);
 		av1e_hfi_queues_deallocate(core);
 		core->state = AV1E_CORE_DEINIT;
 	}
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index e33173ecb829..e8e673718490 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -192,6 +192,8 @@ struct av1e_soc_data {
  *	sync buffer. Written by the IRQ thread.
  * @curr_sync_id: sync table index of the last submission, under @lock.
  * @fence_wq: woken whenever @completed_fence_id moves.
+ * @dead_bufs: buffers of sessions stopped while the FW had failed, it may
+ *	still write to them. Freed once the core is reset, under @lock.
  */
 struct av1e_core {
 	struct device *dev;
@@ -229,6 +231,7 @@ struct av1e_core {
 	u32 completed_fence_id;
 	u32 curr_sync_id;
 	wait_queue_head_t fence_wq;
+	struct list_head dead_bufs;
 	u32 boot_id;
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index 3a18f16ccfbe..14c3b5748f2a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -60,6 +60,23 @@
 #define HFI_PORT_BITSTREAM				0x00000001
 #define HFI_PORT_RAW					0x00000002
 
+/* HFI_BUFFER_* (hfi_buffer.type) */
+#define HFI_BUFFER_BITSTREAM				0x00000001
+#define HFI_BUFFER_RAW					0x00000002
+#define HFI_BUFFER_METADATA				0x00000003
+#define HFI_BUFFER_SUBCACHE				0x00000004
+#define HFI_BUFFER_DPB					0x00000006
+#define HFI_BUFFER_BIN					0x00000007
+#define HFI_BUFFER_LINE					0x00000008
+#define HFI_BUFFER_ARP					0x00000009
+#define HFI_BUFFER_COMV					0x0000000a
+#define HFI_BUFFER_NON_COMV				0x0000000b
+#define HFI_BUFFER_PERSIST				0x0000000c
+#define HFI_BUFFER_VPSS					0x0000000d
+#define HFI_BUFFER_SOURCE				0x0000000e
+#define HFI_BUFFER_DESTINATION				0x0000000f
+#define HFI_BUFFER_MISR					0x00000010
+
 #define HFI_CMD_BEGIN					0x01000000
 #define HFI_CMD_INIT					0x01000001
 #define HFI_CMD_OPEN					0x01000003
@@ -83,6 +100,16 @@
 #define HFI_CODEC_DECODE_AV1				7
 #define HFI_CODEC_ENCODE_AV1				8
 
+/* HFI_COLOR_FMT_* (HFI_PROP_COLOR_FORMAT, caps bitmask) */
+#define HFI_COLOR_FMT_OPAQUE				0
+#define HFI_COLOR_FMT_NV12				1
+#define HFI_COLOR_FMT_NV12_UBWC				2
+#define HFI_COLOR_FMT_P010				3
+#define HFI_COLOR_FMT_TP10_UBWC				4
+#define HFI_COLOR_FMT_RGBA8888				5
+#define HFI_COLOR_FMT_RGBA8888_UBWC			6
+#define HFI_COLOR_FMT_NV21				7
+
 #define HFI_PROP_COLOR_FORMAT				0x03000101
 #define HFI_PROP_SECURE					0x03000102
 #define HFI_PROP_BITSTREAM_RESOLUTION			0x03000103
@@ -138,6 +165,7 @@
 #define HFI_PROP_CODEC_CAPS				0x06000003
 #define HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE		15
 
+#define HFI_CMD_SESSION_GET_SEQ_HEADER			0x02000001
 #define HFI_CMD_START_ACTIVE_FENCE			0x02000010
 #define HFI_CMD_CLOSE_ACTIVE_FENCE			0x02000011
 #define HFI_MSG_EVENT_NOTIFY_2				0x02000020
@@ -202,6 +230,27 @@ struct av1e_hfi_cmd_close_active_fence {
 	u32 reserved[3];
 };
 
+/* HFI_CMD_SESSION_GET_SEQ_HEADER_PACKET (HFI_DX_ARCH_VERSION_DX11 layout) */
+struct av1e_hfi_cmd_get_seq_header {
+	u32 size;
+	u32 seq_header_buff_size;
+	u32 seq_header_buffer;
+	u32 seq_header_done_size;
+	u32 seq_header_done;
+	u32 reserved[3];
+};
+
+/* HFI_CMD_SESSION_GET_SEQ_HEADER_DONE_PACKET (HFI_DX_ARCH_VERSION_DX11 layout) */
+struct av1e_hfi_cmd_get_seq_header_done {
+	u32 size;
+	u32 packet_type;
+	u32 session_id;
+	u32 error_type;
+	u32 seq_header_size;
+	u32 seq_header;
+	u32 reserved[6];
+};
+
 /* HFI_EVENT_NOTIFY_DATA */
 struct av1e_hfi_event_notify {
 	u32 size;
@@ -222,6 +271,8 @@ struct av1e_hfi_pkt {
 		struct av1e_hfi_cmd_start_active_fence start_fence;
 		struct av1e_hfi_cmd_close_active_fence close_fence;
 		struct av1e_hfi_buffer buffer;
+		struct av1e_hfi_cmd_get_seq_header seq_header;
+		struct av1e_hfi_cmd_get_seq_header_done seq_hdr_done;
 		struct av1e_hfi_event_notify event_notify;
 	};
 };
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index fea5b9045808..8c3ecdb9db22 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -257,6 +257,7 @@ int av1e_hfi_build_cmd_buffer(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratc
  * Build a packet with a multi-word payload. @payload depends on @cmd_prop:
  *
  *   HFI_PROP_LINEAR_STRIDE_SCANLINE	struct av1e_res_reqs
+ *   HFI_CMD_SESSION_GET_SEQ_HEADER	struct av1e_seq_hdr
  */
 int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
 				 u32 cmd_prop, const void *payload, u32 sess_id)
@@ -265,6 +266,7 @@ int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scr
 	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE;
 	u32 host_flags = HFI_HOST_FLAGS_NONE;
 	const struct av1e_res_reqs *res_req;
+	const struct av1e_seq_hdr *seq_hdr;
 	u32 payload_info;
 	int ret;
 
@@ -279,6 +281,18 @@ int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scr
 		pkt->payload[0] = (res_req->stride[1] << 16) | res_req->height[1];
 		pkt->payload[1] = (res_req->stride[3] << 16) | res_req->height[3];
 		break;
+	case HFI_CMD_SESSION_GET_SEQ_HEADER:
+		seq_hdr = payload;
+		pkt_size += sizeof(pkt->seq_header);
+		payload_info = HFI_PAYLOAD_STRUCTURE;
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
+		memset(&pkt->seq_header, 0, sizeof(pkt->seq_header));
+		pkt->seq_header.size = sizeof(pkt->seq_header);
+		pkt->seq_header.seq_header_buffer = seq_hdr->buff.daddr;
+		pkt->seq_header.seq_header_buff_size = seq_hdr->buff_size;
+		pkt->seq_header.seq_header_done = seq_hdr->done_buff;
+		pkt->seq_header.seq_header_done_size = seq_hdr->done_buff_size;
+		break;
 	default:
 		return -EOPNOTSUPP;
 	}
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index ffa714179dd9..c54bef2d6e25 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -240,6 +240,7 @@ static int av1e_probe(struct platform_device *pdev)
 	mutex_init(&core->lock);
 	spin_lock_init(&core->sess_lock);
 	INIT_LIST_HEAD(&core->sessions);
+	INIT_LIST_HEAD(&core->dead_bufs);
 	ida_init(&core->sess_ida);
 	init_waitqueue_head(&core->fence_wq);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index d56834effef6..8962ea74a46e 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -21,7 +21,11 @@
  */
 
 #include <linux/align.h>
+#include <linux/bitfield.h>
+#include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
+#include <linux/minmax.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 
 #include "av1e_core.h"
@@ -38,8 +42,26 @@
 #define AV1E_NV12_HEIGHT_ALIGN			32
 #define AV1E_NV12_SIZE_ALIGN			128
 
+/* Rate control buffer (VBV) size, in ms */
+#define AV1E_VBV_DELAY_MS			1000
+
+/* Internal buffer sizes, see av1e_calc_buffer_reqs() */
+#define AV1E_MV_COL_SIZE			(ALIGN(12 * 1024, 4096) + 4096)
+#define AV1E_CDF_SIZE				(48 * 1024)
+#define AV1E_ART_SIZE				(1 * 1024)
+#define AV1E_TEMP_SIZE_4K			(555 * 1024)
+#define AV1E_TEMP_SIZE_8K			(1108 * 1024)
+#define AV1E_MAX_INT_BUF_COUNT			8
+
 typedef int (*av1e_session_cmd_fn)(struct av1e_session *sess, const void *arg);
 
+static u32 av1e_session_build_qp(u32 qp_i, u32 qp_p, u32 qp_b, u32 layer)
+{
+	return FIELD_PREP(HFI_QP_PACKED_I, qp_i) | FIELD_PREP(HFI_QP_PACKED_P, qp_p) |
+	       FIELD_PREP(HFI_QP_PACKED_B, qp_b) | FIELD_PREP(HFI_QP_PACKED_ENABLE, 0x7) |
+	       FIELD_PREP(HFI_QP_PACKED_LAYERS, layer);
+}
+
 static void av1e_session_set_state(struct av1e_session *sess, enum av1e_session_state state)
 {
 	spin_lock(&sess->core->sess_lock);
@@ -184,14 +206,203 @@ static int av1e_sess_send(struct av1e_session *sess, u32 cmd_prop, u32 payload)
 	return av1e_hfi_send_cmd_prop(sess->core, cmd_prop, payload, sess->id);
 }
 
+static int av1e_session_send_basic_prop(struct av1e_session *sess)
+{
+	struct av1e_session_prop *p = &sess->prop;
+	u32 quality_mode;
+	int ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_DX_ARCH_VERSION, HFI_DX_ARCH_VERSION_DX11);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_PROFILE, p->profile);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_LEVEL, p->level);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_TIER, p->tier);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_FRAME_RATE, p->frame_rate);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_BUFFER_MAX_NUM_REFERENCE, p->max_num_refs);
+	if (ret)
+		return ret;
+
+	if (p->low_power || p->quality_vs_speed <= 50)
+		quality_mode = HFI_MODE_POWER_SAVE;
+	else
+		quality_mode = HFI_MODE_MAX_QUALITY;
+	ret = av1e_sess_send(sess, HFI_PROP_QUALITY_MODE, quality_mode);
+	if (ret)
+		return ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_MAX_B_FRAMES, p->max_b_frames);
+	if (ret)
+		return ret;
+
+	/* The FW counts the frames after the key frame, V4L2 the key frame too */
+	ret = av1e_sess_send(sess, HFI_PROP_MAX_GOP_FRAMES, p->gop_size - 1);
+	if (ret)
+		return ret;
+
+	/* The FW takes the inverted flag, 1 for a non-secure session */
+	ret = av1e_sess_send(sess, HFI_PROP_SECURE, p->secure ? 0 : 1);
+	if (ret)
+		return ret;
+
+	/* The FW takes the frame size here, not a sample aspect ratio */
+	return av1e_sess_send(sess, HFI_PROP_PIXEL_ASPECT_RATIO,
+			      (p->output_width << 16) | (p->output_height & 0xffff));
+}
+
+static int av1e_session_send_int_buffers(struct av1e_session *sess)
+{
+	static const u32 types[] = { HFI_BUFFER_LINE, HFI_BUFFER_DPB };
+	int ret, i;
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		ret = av1e_hfi_send_cmd_buffer(sess->core, types[i], sess->prop.secure,
+					       sess->int_buffer[i].daddr,
+					       sess->int_buffer[i].size, sess->id);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int av1e_session_send_rc_prop(struct av1e_session *sess)
+{
+	struct av1e_session_prop *p = &sess->prop;
+	u32 rc, peak = 0, qp;
+	int ret;
+
+	switch (p->rc_mode) {
+	case AV1E_RC_CBR:
+		rc = HFI_RC_CBR_CFR;
+		peak = p->bitrate;
+		break;
+	case AV1E_RC_PEAK_CONSTRAINED_VBR:
+		rc = HFI_RC_VBR_CFR;
+		peak = p->peak_bitrate;
+		break;
+	case AV1E_RC_QUALITY:
+	default:
+		rc = HFI_RC_OFF;
+		break;
+	}
+
+	ret = av1e_sess_send(sess, HFI_PROP_RATE_CONTROL, rc);
+	if (ret)
+		return ret;
+
+	if (peak) {
+		ret = av1e_sess_send(sess, HFI_PROP_TOTAL_PEAK_BITRATE, peak);
+		if (ret)
+			return ret;
+	}
+
+	if (p->rc_mode != AV1E_RC_QUALITY) {
+		ret = av1e_sess_send(sess, HFI_PROP_VBV_DELAY, AV1E_VBV_DELAY_MS);
+		if (ret)
+			return ret;
+
+		ret = av1e_sess_send(sess, HFI_PROP_TOTAL_BITRATE, p->bitrate);
+		if (ret)
+			return ret;
+	}
+
+	qp = av1e_session_build_qp(p->initial_qp, p->initial_qp, p->initial_qp, 0);
+	ret = av1e_sess_send(sess, HFI_PROP_QP_PACKED, qp);
+	if (ret)
+		return ret;
+
+	qp = av1e_session_build_qp(p->min_qp, p->min_qp, p->min_qp, 0);
+	ret = av1e_sess_send(sess, HFI_PROP_MIN_QP_PACKED, qp);
+	if (ret)
+		return ret;
+
+	qp = av1e_session_build_qp(p->max_qp, p->max_qp, p->max_qp, 0);
+
+	return av1e_sess_send(sess, HFI_PROP_MAX_QP_PACKED, qp);
+}
+
+static int av1e_session_send_format_prop(struct av1e_session *sess)
+{
+	struct av1e_session_prop *p = &sess->prop;
+	int ret;
+
+	ret = av1e_sess_send(sess, HFI_PROP_COLOR_FORMAT, p->color_format);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_send_multi_payload(sess->core, HFI_PROP_LINEAR_STRIDE_SCANLINE,
+					  &sess->yuv_req, sess->id);
+	if (ret)
+		return ret;
+
+	return av1e_sess_send(sess, HFI_PROP_BITSTREAM_RESOLUTION,
+			      FIELD_PREP(HFI_BITSTREAM_RESOLUTION_WIDTH, p->output_width) |
+			      FIELD_PREP(HFI_BITSTREAM_RESOLUTION_HEIGHT, p->output_height));
+}
+
+/*
+ * LTR, hierarchical layers, intra refresh and tiles are not exposed by the
+ * V4L2 interface yet and nothing is sent for them while they are off, only
+ * the look ahead is always sent.
+ */
+static int av1e_session_send_adv_prop(struct av1e_session *sess)
+{
+	struct av1e_session_prop *p = &sess->prop;
+	u32 look_ahead;
+
+	look_ahead = (p->max_b_frames && !p->low_power) ? p->max_b_frames : 0;
+
+	return av1e_sess_send(sess, HFI_PROP_AV1_MAX_LOOK_AHEAD_FRAMES, look_ahead);
+}
+
 static int av1e_session_cmd_start(struct av1e_session *sess, const void *arg)
 {
+	struct av1e_core *core = sess->core;
 	int ret;
 
 	ret = av1e_sess_send(sess, HFI_CMD_OPEN, sess->id);
 	if (ret)
 		return ret;
 
+	ret = av1e_session_send_basic_prop(sess);
+	if (ret)
+		return ret;
+
+	ret = av1e_session_send_int_buffers(sess);
+	if (ret)
+		return ret;
+
+	ret = av1e_session_send_rc_prop(sess);
+	if (ret)
+		return ret;
+
+	ret = av1e_session_send_format_prop(sess);
+	if (ret)
+		return ret;
+
+	ret = av1e_session_send_adv_prop(sess);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_send_multi_payload(core, HFI_CMD_SESSION_GET_SEQ_HEADER, &sess->seq_hdr,
+					  sess->id);
+	if (ret)
+		return ret;
+
 	return av1e_sess_send(sess, HFI_CMD_START, 0);
 }
 
@@ -209,15 +420,24 @@ static int av1e_session_cmd_stop(struct av1e_session *sess, const void *arg)
 /*
  * Linear NV12 only. Fills @r (input layout) and @bits_size, with no session
  * so that the format ioctls can use it.
+ *
+ * @int_size (LINE, DPB) is filled too, and @p->max_num_refs is raised
+ * to what the GOP needs.
  */
 int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
-			  u32 *bits_size)
+			  u32 int_size[2], u32 *bits_size)
 {
 	u32 y_size, uv_size;
+	u32 y_width, y_height, uv_width;
+	u32 num_refs = 1, count = 1, temp_size;
+	u32 fbc_y, fbc_uv, sub_sample;
 
 	if (!p->input_width || !p->input_height)
 		return -EINVAL;
 
+	if (p->color_format != HFI_COLOR_FMT_NV12)
+		return -EOPNOTSUPP;
+
 	memset(r, 0, sizeof(*r));
 
 	r->stride[1] = ALIGN(p->input_width, AV1E_NV12_STRIDE_ALIGN);
@@ -233,14 +453,136 @@ int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
 	r->height[3] *= 2;
 	r->size[3] *= 2;
 
+	y_width = r->stride[1];
+	y_height = r->height[1];
+	uv_width = r->stride[3];
 	y_size = r->size[1];
 	uv_size = r->size[3];
 
+	if (p->gop_size == 1)
+		num_refs = 0;
+	else if (!p->low_power && p->max_b_frames)
+		num_refs = 2;
+
+	p->max_num_refs = max(p->max_num_refs, num_refs);
+
+	if (p->gop_size != 1)
+		count = min_t(u32, count + p->max_num_refs, AV1E_MAX_INT_BUF_COUNT);
+
+	temp_size = p->output_width <= 4096 ? AV1E_TEMP_SIZE_4K : AV1E_TEMP_SIZE_8K;
+	fbc_y = (ALIGN(y_width, 256) * ALIGN(y_height, 64)) / 32;
+	fbc_uv = (ALIGN(uv_width, 256) * ALIGN(y_height, 64)) / 32;
+	sub_sample = ALIGN(y_width / 4, 64) * ALIGN(y_height / 4, 64);
+
+	int_size[0] = count * (AV1E_MV_COL_SIZE + fbc_y + fbc_uv + sub_sample) +
+		      AV1E_CDF_SIZE + AV1E_ART_SIZE + temp_size;
+	int_size[1] = count * (y_size + uv_size);
 	*bits_size = ALIGN((y_size + uv_size) / 2, AV1E_BUFFER_START_ALIGN);
 
 	return 0;
 }
 
+static void av1e_session_free_buffers(struct av1e_session *sess)
+{
+	struct device *dev = sess->core->dev;
+	struct av1e_dma_buf *buf;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(sess->int_buffer); i++) {
+		buf = &sess->int_buffer[i];
+		if (buf->size)
+			dma_free_attrs(dev, buf->size, buf->kva, buf->daddr, buf->attrs);
+		memset(buf, 0, sizeof(*buf));
+	}
+
+	buf = &sess->seq_hdr.buff;
+	if (buf->size)
+		dma_free_attrs(dev, buf->size, buf->kva, buf->daddr, buf->attrs);
+	memset(buf, 0, sizeof(*buf));
+}
+
+struct av1e_dead_buf {
+	struct list_head list;
+	struct av1e_dma_buf buf;
+};
+
+/* Called with core->lock held */
+static void av1e_session_defer_buf(struct av1e_core *core, struct av1e_dma_buf *buf)
+{
+	struct av1e_dead_buf *dead;
+
+	if (!buf->size)
+		return;
+
+	/* Without memory the buffer is leaked, never freed under the FW */
+	dead = kzalloc_obj(*dead);
+	if (dead) {
+		dead->buf = *buf;
+		list_add_tail(&dead->list, &core->dead_bufs);
+	}
+	memset(buf, 0, sizeof(*buf));
+}
+
+/* Called with core->lock held, once the core is in reset */
+void av1e_session_free_dead_bufs(struct av1e_core *core)
+{
+	struct av1e_dead_buf *dead, *tmp;
+
+	list_for_each_entry_safe(dead, tmp, &core->dead_bufs, list) {
+		dma_free_attrs(core->dev, dead->buf.size, dead->buf.kva, dead->buf.daddr,
+			       dead->buf.attrs);
+		list_del(&dead->list);
+		kfree(dead);
+	}
+}
+
+static int av1e_session_alloc_buf(struct device *dev, struct av1e_dma_buf *buf, size_t size,
+				  unsigned long attrs)
+{
+	buf->size = ALIGN(size, AV1E_BUFFER_START_ALIGN);
+	buf->attrs = attrs;
+	buf->kva = dma_alloc_attrs(dev, buf->size, &buf->daddr, GFP_KERNEL, attrs);
+	if (!buf->kva) {
+		buf->size = 0;
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+/*
+ * The LINE and DPB internal buffers are sized by the buffer requirements
+ * above, the sequence header buffer like the bitstream buffer.
+ */
+static int av1e_session_alloc_buffers(struct av1e_session *sess)
+{
+	struct device *dev = sess->core->dev;
+	int ret, i;
+
+	for (i = 0; i < ARRAY_SIZE(sess->int_buffer); i++) {
+		ret = av1e_session_alloc_buf(dev, &sess->int_buffer[i], sess->int_buff_size[i],
+					     DMA_ATTR_NO_KERNEL_MAPPING);
+		if (ret)
+			goto err_free;
+	}
+
+	ret = av1e_session_alloc_buf(dev, &sess->seq_hdr.buff, sess->bits_buff_size, 0);
+	if (ret)
+		goto err_free;
+
+	sess->seq_hdr.buff_size = sess->seq_hdr.buff.size;
+	sess->seq_hdr.done_buff = 0;
+	sess->seq_hdr.done_buff_size = 0;
+	sess->seq_hdr.len = 0;
+
+	return 0;
+
+err_free:
+	av1e_session_free_buffers(sess);
+
+	return ret;
+}
+
 void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
 		       const struct av1e_session_ops *ops, void *priv)
 {
@@ -312,6 +654,15 @@ int av1e_session_start(struct av1e_session *sess)
 		return -EINVAL;
 	}
 
+	ret = av1e_calc_buffer_reqs(&sess->prop, &sess->yuv_req, sess->int_buff_size,
+				    &sess->bits_buff_size);
+	if (ret)
+		return ret;
+
+	ret = av1e_session_alloc_buffers(sess);
+	if (ret)
+		return ret;
+
 	/* Before submitting, the OPEN response moves the session on */
 	sess->boot_id = READ_ONCE(core->boot_id);
 	av1e_session_set_state(sess, AV1E_SESS_STARTING);
@@ -332,6 +683,10 @@ int av1e_session_start(struct av1e_session *sess)
 		goto err_stop;
 	}
 
+	dev_dbg(core->dev, "session %u started %ux%u, int %u/%u bits %u\n", sess->id,
+		sess->prop.input_width, sess->prop.input_height, sess->int_buff_size[0],
+		sess->int_buff_size[1], sess->bits_buff_size);
+
 	return 0;
 
 err_stop:
@@ -349,7 +704,7 @@ int av1e_session_stop(struct av1e_session *sess)
 	struct av1e_core *core = sess->core;
 	enum av1e_session_state state;
 	bool fw_alive;
-	int ret = 0;
+	int ret = 0, i;
 
 	state = av1e_session_get_state(sess);
 	if (state == AV1E_SESS_INACTIVE || state == AV1E_SESS_CREATED)
@@ -377,6 +732,24 @@ int av1e_session_stop(struct av1e_session *sess)
 		}
 	}
 
+	/*
+	 * Unless the FW closed the session or the core was reset since it
+	 * started, it may still write to the buffers. Keep them until the core
+	 * is reset rather than risk a stray write into reused memory.
+	 */
+	mutex_lock(&core->lock);
+	if ((fw_alive && !ret) || core->state == AV1E_CORE_DEINIT ||
+	    core->boot_id != sess->boot_id) {
+		av1e_session_free_buffers(sess);
+	} else {
+		dev_warn(core->dev, "session %u: buffers kept until the core is reset\n",
+			 sess->id);
+		for (i = 0; i < ARRAY_SIZE(sess->int_buffer); i++)
+			av1e_session_defer_buf(core, &sess->int_buffer[i]);
+		av1e_session_defer_buf(core, &sess->seq_hdr.buff);
+	}
+	mutex_unlock(&core->lock);
+
 	av1e_session_set_state(sess, AV1E_SESS_CREATED);
 
 	return ret;
@@ -447,6 +820,11 @@ static bool av1e_session_transition(struct av1e_session *sess, enum av1e_session
 	return ok;
 }
 
+static bool av1e_session_pkt_has(struct av1e_hfi_pkt *pkt, size_t payload_size)
+{
+	return pkt->header.size >= sizeof(pkt->header) + sizeof(pkt->packet) + payload_size;
+}
+
 /* Handle one MsgQ packet. Runs in the IRQ thread. */
 void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt)
 {
@@ -484,6 +862,22 @@ void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *p
 	dev_dbg(core->dev, "MsgQ: session %u type 0x%08x flags 0x%x\n", sess_id, type, flags);
 
 	switch (type) {
+	case HFI_CMD_SESSION_GET_SEQ_HEADER:
+		if (!av1e_session_pkt_has(pkt, sizeof(pkt->seq_hdr_done))) {
+			dev_err(core->dev, "session %u: short seq header reply, flags 0x%x\n",
+				sess_id, flags);
+			break;
+		}
+		if (!ok) {
+			dev_err(core->dev, "session %u: seq header error 0x%x flags 0x%x\n",
+				sess_id, pkt->seq_hdr_done.error_type, flags);
+			break;
+		}
+		WRITE_ONCE(sess->seq_hdr.len, min(pkt->seq_hdr_done.seq_header_size,
+						  sess->seq_hdr.buff_size));
+		dev_dbg(core->dev, "session %u: seq header %u bytes\n", sess_id,
+			sess->seq_hdr.len);
+		break;
 	case HFI_CMD_OPEN:
 		if (!ok)
 			av1e_session_error(sess);
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index 92d0818610ac..9b3f5a197e70 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -29,6 +29,13 @@ enum av1e_session_state {
 	AV1E_SESS_ERROR,
 };
 
+/* Rate control modes, the subset reachable from V4L2 */
+enum av1e_rc_mode {
+	AV1E_RC_CBR,
+	AV1E_RC_PEAK_CONSTRAINED_VBR,
+	AV1E_RC_QUALITY,
+};
+
 /* Input buffer requirements, plane order is Y meta, Y, UV meta, UV */
 struct av1e_res_reqs {
 	u32 stride[4];
@@ -36,9 +43,47 @@ struct av1e_res_reqs {
 	u32 size[4];
 };
 
+/* DMA buffer owned by the kernel */
+struct av1e_dma_buf {
+	void *kva;
+	dma_addr_t daddr;
+	size_t size;
+	unsigned long attrs;
+};
+
+/* Sequence header request (HFI_CMD_SESSION_GET_SEQ_HEADER) */
+struct av1e_seq_hdr {
+	struct av1e_dma_buf buff;
+	u32 buff_size;
+	/* Unused, the FW replies over the MsgQ when 0 */
+	u32 done_buff;
+	u32 done_buff_size;
+	/* Filled from HFI_CMD_SESSION_GET_SEQ_HEADER done */
+	u32 len;
+};
+
 struct av1e_session_prop {
 	u32 input_width;
 	u32 input_height;
+	u32 output_width;
+	u32 output_height;
+	u32 color_format;		/* HFI_COLOR_FMT_* */
+	u32 profile;			/* HFI_AV1_PROFILE_* */
+	u32 level;			/* HFI_AV1_LEVEL_* */
+	u32 tier;			/* HFI_AV1_TIER_* */
+	u32 frame_rate;			/* Q16 */
+	u32 max_num_refs;
+	u32 quality_vs_speed;
+	bool low_power;
+	u32 max_b_frames;
+	u32 gop_size;
+	bool secure;
+	enum av1e_rc_mode rc_mode;
+	u32 bitrate;
+	u32 peak_bitrate;
+	u32 initial_qp;
+	u32 min_qp;
+	u32 max_qp;
 };
 
 /*
@@ -72,7 +117,10 @@ struct av1e_session {
 
 	struct av1e_session_prop prop;
 	struct av1e_res_reqs yuv_req;
+	u32 int_buff_size[2];
 	u32 bits_buff_size;
+	struct av1e_dma_buf int_buffer[2];
+	struct av1e_seq_hdr seq_hdr;
 	u32 last_fence_id;
 	u32 boot_id;
 };
@@ -80,7 +128,7 @@ struct av1e_session {
 void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
 		       const struct av1e_session_ops *ops, void *priv);
 int av1e_calc_buffer_reqs(struct av1e_session_prop *p, struct av1e_res_reqs *r,
-			  u32 *bits_size);
+			  u32 int_size[2], u32 *bits_size);
 
 int av1e_session_create(struct av1e_session *sess);
 void av1e_session_destroy(struct av1e_session *sess);
@@ -89,5 +137,6 @@ int av1e_session_stop(struct av1e_session *sess);
 
 void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt);
 void av1e_session_process_fence(struct av1e_core *core);
+void av1e_session_free_dead_bufs(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 27da10748afc..74c7d39fa2cf 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -98,12 +98,15 @@ static int av1e_calc_fmt(struct av1e_inst *inst, u32 width, u32 height,
 	struct av1e_session_prop prop = {
 		.input_width = width,
 		.input_height = height,
+		.output_width = width,
+		.output_height = height,
+		.color_format = HFI_COLOR_FMT_NV12,
 	};
 	struct av1e_res_reqs r;
-	u32 bits_size;
+	u32 int_size[2], bits_size;
 	int ret;
 
-	ret = av1e_calc_buffer_reqs(&prop, &r, &bits_size);
+	ret = av1e_calc_buffer_reqs(&prop, &r, int_size, &bits_size);
 	if (ret)
 		return ret;
 
-- 
2.43.0

