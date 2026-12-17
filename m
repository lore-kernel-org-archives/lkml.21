Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533336;
	b=AR6PZudLG+YYJOiSKmyfhapUeeyPRVUIgApu5qTI2VcBguE39lZka+P7WDTfXZgPmarC
	 YdyH0A8wGHe1OLc269SKFYxAOarXZmc3iJekuPTGav0NTcKgVchOPHsgXfr4aply040GS
	 tzF4S9Ez6IAuN4D0pRimuYWqvsOv1gPN135erAbgeXJY+UjTz21h6P19+kUGt25JJ6fJN
	 dGEF0PZL/hHiE28DusGTgVsbymA5N5SjdCbw/+zHvIcof+3gUYBhIs2htG84K2VFS2s9U
	 qsxF8sM7fHEz7/oQ+FddeY0m67oKxNJV8gumDLHmXLGQIY/w0IUfrhajHgcNiKZz47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=70rH17KSQXBO6osrbrK0G8g3qsdoAXaID1CAgF+4Yu8=;
	b=Gw8u8mzcJsSr/b9lzxu8xdkNikOXWwnwPTO0YvfPjdKM9rsbfA7cyo+EJ8fZivUHJPkO
	 R7gBBjzmqrzUy2DnFtNwmHkfTqgd9M+qEC1YWco1sTWTKnlasDTpl43m97c2YpLObce8q
	 gpauS98HPNuUtCJJjo1UL8i5TeVPuUh4w9PlG6DYGs/ioYaqXk2kglxsdOqFy3TXG4//i
	 SB6lHnxbM/JP60vlcEUMJ+91NFnYzji7LaYbN09M1fAvKLHWliZxK0o7+iQeJALGpOgXa
	 fko5tnaRBrlv2Go5JZMvpS16NvTlNyJPSuacfc9g8ySk310bWZFqMdUeZVgCYB63cXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3PZCJCK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYW8qN5B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F7F606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F7F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3PZCJCK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYW8qN5B
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8YpO3155963
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=70rH17KSQXB
	O6osrbrK0G8g3qsdoAXaID1CAgF+4Yu8=; b=E3PZCJCK3VLGgJezdx+mz1Mo3AC
	FrY/I8ZZ5lSlWIC+mbLLOBhu1REm8P16q926N2/xCQfWl4e0dH2cGwZVW9yYxJS3
	CTuH5HY66OurxCG4I50jpvbpOigqmj+iAOXT7feHNpoIGmy91L8TJx0r0nEyS0Mc
	6Pssr9U7oY1kPKpAzGtYSP8P4FSYki2voNu6mBpUTWhwECZclyDUA8chiFjxKVat
	K22kR4Zk5+OB7hifb16OJYbI4msUx2Rb/EUwZZwRYL3cskc73HDEUnjIFGcAqfkp
	2EONGZ3zGZ+iU6pGvKmPUFflBYLPVcFmQNO8tnAdjj4GRJXHuIEJwjo01OA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm7sj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04053e460so10088265ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533334; x=1798138134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70rH17KSQXBO6osrbrK0G8g3qsdoAXaID1CAgF+4Yu8=;
        b=BYW8qN5BBaPA3sGCWwLWLy8VKSoryduRvOgEzOUa73VgmydTebdhrvHxVuuC6kR3Ph
         QoyYlaD+I5r+jzhh7kL2nLLVPycSh/jUsyG/A5qsXwCr5pIcSxwkMx2u3TuGENZQHxNR
         7lobrqgYslCaknAVxRZC+g0fnal0Zusx59dBrCmFbvbnT+I5LlXIxaLcrBkLWwB/PwXb
         lx+Z66Icw1TQMbQ/J0MiuupSfzRnSqdq3lKrmhBL4PZTWsQrWweh0zssBxrje5EvFCZj
         KW8N3rHC8n9fPm/RCDx3QdQQPmEJdVX8OGwBA8zInxIAXfy54w+Pyls8bbd0xA9VCBXi
         eGWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533334; x=1798138134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=70rH17KSQXBO6osrbrK0G8g3qsdoAXaID1CAgF+4Yu8=;
        b=iqFoWPMb5ecKLZaFnRei6eCiEGbIipKv7Vvwnn/0k/+g9CdWNh7yjIm9Btsyel6Epo
         NTVWRI66qDZS5YxrknUw0At5yOCvgc+xaOkuRU2/5l3PCTBpEw1E3/0wmABw/EjWTJUJ
         ZLViCsU4L3nRK0F+i3Dhjy8Cl/AEMJNv4Ba8BMcTvaSD4/5dYRwjXkiXaBOKB4X2gAF8
         L9ECSneMPjfWQ+SboiT8vgXISyFBl4rT+akxRJZG3ODZoO7GU1UNpQZqCg6J6j/t/osa
         6Z8egMzQUYetsM3xS7AQs1MVEFY25M/aTWQWoHU1Andt5KpDWrYAnPDMrn2lowYkSJNA
         ih9w==
X-Forwarded-Encrypted: i=1; AL+hErHe7lBCdLC4jlZq4ycCZ2KD2S1Z4HBwW4Iwkv9EqRwEWxyYW39zHzcFabreO4arWT78Z7R0EO2s38nw438=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4GNA1+ixcKyeHkYADj8/pQ6D7yYbuXxoGZuwOxATxurbS5BSv
	IpyfvObzwIHGZIkbnYTxwYdYWzMMBJqfGva3s/eIE1FJE6jxYg0AFxgK1QG2/8iYfL+lT7026TY
	GRTIE6lKMRs1AXah9FGhgA7kFopueRqnvgzgKMRcR5VxiBmiLec7EPrkjpJ1pqmT/2a4=
X-Gm-Gg: AZFdTZfuVFehtM7urJGgwIJSQ/boLGH/arhbs0xy2vGciCmG2NRGdrV2RJF5PpD01HC
	gx7VC7D1Wnc7CpRnxfeBPEGvRNRsnPb4UAziGxiO6CmiPCDVENKhSQbuvSLIF7Oy2zAu74n+641
	1t6f348lrVBI/FB3PzCWppEqlDDq0SQ9YXf7GdzHOWK37J7iN5x/j7KExtfU7niC+e3ZkUQ0ZRC
	JH7PeMHgRLreYxO+LyJsTH68YuzJIYZI1U+GWdWZ4XE1T0szKGrNWmHpnfxHWJ2229JAW6PEZdS
	JhjVLcO6CtBT7k/flOUxbOqcMAlC/KJg1xzT7AE/ulsT8NAa/vtZEAcyeMEs52px1iL0VhDvnTe
	YaXXe/eYRM23UAkrZ6FYz6i4fy9Rks6/MAc4PN7evWqUqaYplCuiEWXhwUcjT8GUJP1mWoERsWl
	lejJSfLVvgmg1Y
X-Received: by 2002:a17:903:2301:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f54888235amr29546155ad.3.1797533334090;
        Thu, 17 Dec 2026 10:48:54 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f54888235amr29545855ad.3.1797533333535;
        Thu, 17 Dec 2026 10:48:53 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:53 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 18/36] media: qcom: av1e: Add the HFI session command packets
Date: Fri, 18 Dec 2026 00:16:06 +0530
Message-ID: <20261217184700.2460913-19-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5JU++r7kWgGo
 2CnG+Sv4ebh0JbmB31Tc182575XiQyYTK/+Gi6AByNsJQSnyKv78gR1wEYbAKUXHyHmfQt0GBCV
 RWvL8XrStU7OIUUxU6H6+D1YyIK7SOk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2cr9ikoAoyfe
 yoWMvCsQzypXDszFZHN+pKfQjiwZbRwZFzN3O05Gr8To9haygRTiRUKqiSlxLveV01E1pLjtCVn
 ScAhplq2fWSWI300IphRpqxgQRVXIkHjxABKCksgLPyYk5g29wpOEBvC3V9datUUDGmB0QtbTnT
 JFRlrVW3cjQM07ucbFd5G7O53iJrhsKzbk3ZAY1c3y9VIiqXqAmCbJjZoSJlsF1YCWVVLnhjyBY
 NinIV1yVuhP9ceZMsjq1DgJ7ssUFAO94tFfLL/z71k2H7Q41zTzp9O/5cAvZVR3hIz/DGbsuVa2
 Brdg3h8CM9f6wxduwW5ZcqPT4b9Xf7nrHcZVuqZCBt0pognXEGcuMfMzlH0yoW6kyiDn7wa99Nf
 6mnu/o6kz5ejMc667iIy+yQuXuT1CBRYDEcIKetweas6DxYa/MpZiWBO1BWiuSxL10O1Ms+vVTA
 WqvGXV1GoEcillAq9eg==
X-Proofpoint-ORIG-GUID: 94xRJyuDYFtKI_qtseyrVLSOL8MF_nf1
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242e97 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xHf6qfLbQVJC3Enx4-QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 94xRJyuDYFtKI_qtseyrVLSOL8MF_nf1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

An encode session is driven with a small set of HFI commands: OPEN and
CLOSE create and destroy the firmware session, START and STOP run it,
DRAIN flushes it, and BUFFER hands the firmware its internal buffers.
The session is configured with HFI_PROP_* properties, all of which take
a single u32 payload except the linear stride and scanline, which is
64-bit packed.

Add the command and property ids, the buffer types and struct
av1e_hfi_buffer, and teach the packet builder about them. Add
av1e_hfi_build_cmd_buffer() and av1e_hfi_build_multi_payload() with
their av1e_hfi_send_*() wrappers.

The session code that sends these packets is added later in the series.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 .../platform/qcom/av1e/av1e_hfi_command.c     |  36 +++++
 .../platform/qcom/av1e/av1e_hfi_command.h     |   4 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  73 ++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      | 128 ++++++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.h      |   5 +
 5 files changed, 246 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
index 0bb23620dfc9..58a714b3dbaa 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
@@ -70,6 +70,42 @@ int av1e_hfi_send_sys_init(struct av1e_core *core)
 	return 0;
 }
 
+int av1e_hfi_send_multi_payload(struct av1e_core *core, u32 cmd_prop, const void *payload,
+				u32 sess_id)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_build_multi_payload(hfi, hfi->cmd_scratch, AV1E_HFI_SCRATCH_SIZE,
+					   cmd_prop, payload, sess_id);
+	if (!ret)
+		ret = av1e_hfi_cmdq_write(core, hfi->cmd_scratch);
+	if (ret)
+		dev_err(core->dev, "send HFI 0x%08x failed %d\n", cmd_prop, ret);
+
+	return ret;
+}
+
+int av1e_hfi_send_cmd_buffer(struct av1e_core *core, u32 buf_type, bool secure, u32 buf_addr,
+			     u32 buf_size, u32 sess_id)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_build_cmd_buffer(hfi, hfi->cmd_scratch, AV1E_HFI_SCRATCH_SIZE, buf_type,
+					secure, buf_addr, buf_size, sess_id);
+	if (!ret)
+		ret = av1e_hfi_cmdq_write(core, hfi->cmd_scratch);
+	if (ret)
+		dev_err(core->dev, "send HFI_CMD_BUFFER type %u failed %d\n", buf_type, ret);
+
+	return ret;
+}
+
 int av1e_hfi_send_start_fence(struct av1e_core *core, u32 fence_id)
 {
 	struct av1e_hfi_data *hfi = &core->hfi;
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
index 54604227ddbd..517da38dffab 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
@@ -11,6 +11,10 @@
 struct av1e_core;
 
 int av1e_hfi_send_cmd_prop(struct av1e_core *core, u32 cmd_prop, u32 payload, u32 sess_id);
+int av1e_hfi_send_multi_payload(struct av1e_core *core, u32 cmd_prop, const void *payload,
+				u32 sess_id);
+int av1e_hfi_send_cmd_buffer(struct av1e_core *core, u32 buf_type, bool secure, u32 buf_addr,
+			     u32 buf_size, u32 sess_id);
 int av1e_hfi_send_start_fence(struct av1e_core *core, u32 fence_id);
 int av1e_hfi_send_close_fence(struct av1e_core *core, u32 fence_id, u32 sync_id, u32 sync_flags);
 int av1e_hfi_send_sys_init(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index 1547a1a21e2b..b867145f94cb 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -14,6 +14,7 @@
 #ifndef __AV1E_HFI_DEFINES_H__
 #define __AV1E_HFI_DEFINES_H__
 
+#include <linux/bits.h>
 #include <linux/types.h>
 
 #define HFI_INTERFACE_MAJOR_VERSION			3
@@ -61,6 +62,12 @@
 
 #define HFI_CMD_BEGIN					0x01000000
 #define HFI_CMD_INIT					0x01000001
+#define HFI_CMD_OPEN					0x01000003
+#define HFI_CMD_CLOSE					0x01000004
+#define HFI_CMD_START					0x01000005
+#define HFI_CMD_STOP					0x01000006
+#define HFI_CMD_DRAIN					0x01000007
+#define HFI_CMD_BUFFER					0x01000009
 #define HFI_CMD_END					0x01ffffff
 
 /* HFI_VIDEO_ARCH_* (HFI_CMD_INIT payload) */
@@ -76,6 +83,57 @@
 #define HFI_CODEC_DECODE_AV1				7
 #define HFI_CODEC_ENCODE_AV1				8
 
+#define HFI_PROP_COLOR_FORMAT				0x03000101
+#define HFI_PROP_SECURE					0x03000102
+#define HFI_PROP_BITSTREAM_RESOLUTION			0x03000103
+#define HFI_BITSTREAM_RESOLUTION_WIDTH			GENMASK(31, 16)
+#define HFI_BITSTREAM_RESOLUTION_HEIGHT			GENMASK(15, 0)
+#define HFI_PROP_LINEAR_STRIDE_SCANLINE			0x03000104
+#define HFI_PROP_PROFILE				0x03000107
+#define HFI_AV1_PROFILE_MAIN				0
+#define HFI_AV1_PROFILE_HIGH				1
+#define HFI_AV1_PROFILE_PROF				2
+#define HFI_PROP_LEVEL					0x03000108
+#define HFI_AV1_LEVEL_2_0				0
+#define HFI_AV1_LEVEL_7_3				23
+#define HFI_AV1_LEVEL_MAX				31
+#define HFI_PROP_TIER					0x03000109
+#define HFI_AV1_TIER_MAIN				0
+#define HFI_AV1_TIER_HIGH				1
+#define HFI_PROP_FRAME_RATE				0x0300010c
+#define HFI_PROP_BUFFER_MAX_NUM_REFERENCE		0x03000126
+#define HFI_PROP_RATE_CONTROL				0x0300012a
+#define HFI_RC_VBR_CFR					0x00000000
+#define HFI_RC_CBR_CFR					0x00000001
+#define HFI_RC_CQ					0x00000002
+#define HFI_RC_OFF					0x00000003
+#define HFI_RC_CBR_VFR					0x00000004
+#define HFI_RC_LOSSLESS					0x00000005
+#define HFI_PROP_QP_PACKED				0x0300012e
+#define HFI_QP_PACKED_I					GENMASK(7, 0)
+#define HFI_QP_PACKED_P					GENMASK(15, 8)
+#define HFI_QP_PACKED_B					GENMASK(23, 16)
+#define HFI_QP_PACKED_ENABLE				GENMASK(27, 24)
+#define HFI_QP_PACKED_LAYERS				GENMASK(31, 28)
+#define HFI_PROP_MIN_QP_PACKED				0x0300012f
+#define HFI_PROP_MAX_QP_PACKED				0x03000130
+#define HFI_PROP_TOTAL_BITRATE				0x0300013b
+#define HFI_PROP_REQUEST_SYNC_FRAME			0x03000145
+#define HFI_SYNC_FRAME_REQUEST_WITHOUT_SEQ_HDR		0x00000001
+#define HFI_SYNC_FRAME_REQUEST_WITH_PREFIX_SEQ_HDR	0x00000002
+#define HFI_PROP_MAX_GOP_FRAMES				0x03000146
+#define HFI_PROP_MAX_B_FRAMES				0x03000147
+#define HFI_PROP_QUALITY_MODE				0x03000148
+#define HFI_MODE_MAX_QUALITY				0x1
+#define HFI_MODE_POWER_SAVE				0x2
+#define HFI_PROP_VBV_DELAY				0x03000176
+#define HFI_PROP_TOTAL_PEAK_BITRATE			0x0300017c
+#define HFI_PROP_AV1_MAX_LOOK_AHEAD_FRAMES		0x03000186
+#define HFI_PROP_PIXEL_ASPECT_RATIO			0x030001a0
+
+#define HFI_PROP_DX_ARCH_VERSION			0x06000001
+#define HFI_DX_ARCH_VERSION_DX11			1
+#define HFI_DX_ARCH_VERSION_DX12			2
 #define HFI_PROP_INTERFACE_VERSION			0x06000002
 #define HFI_PROP_CODEC_CAPS				0x06000003
 #define HFI_PROP_CODEC_CAPS_RESP_PAYLOAD_SIZE		15
@@ -108,6 +166,20 @@ struct av1e_hfi_packet {
 	u32 reserved[2];
 };
 
+/* struct hfi_buffer */
+struct av1e_hfi_buffer {
+	u32 type;
+	u32 index;
+	u64 base_address;
+	u32 addr_offset;
+	u32 buffer_size;
+	u32 data_offset;
+	u32 data_size;
+	u64 timestamp;
+	u32 flags;
+	u32 reserved[5];
+};
+
 /* HFI_CMD_START_ACTIVE_FENCE_PACKET */
 struct av1e_hfi_cmd_start_active_fence {
 	u32 size;
@@ -136,6 +208,7 @@ struct av1e_hfi_pkt {
 		u32 payload[16];
 		struct av1e_hfi_cmd_start_active_fence start_fence;
 		struct av1e_hfi_cmd_close_active_fence close_fence;
+		struct av1e_hfi_buffer buffer;
 	};
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index 540c8ef16f90..fea5b9045808 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -15,6 +15,7 @@
 
 #include "av1e_core.h"
 #include "av1e_hfi_packet.h"
+#include "av1e_session.h"
 
 #define AV1E_HFI_HEADER_SIZE		sizeof(struct av1e_hfi_header)
 #define AV1E_HFI_PACKET_SIZE		sizeof(struct av1e_hfi_packet)
@@ -74,6 +75,61 @@ int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_
 		pkt->payload[0] = payload;
 		pkt_size += sizeof(u32);
 		break;
+	case HFI_CMD_OPEN:
+		payload_info = HFI_PAYLOAD_U32;
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED | HFI_HOST_FLAGS_INTR_REQUIRED;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	case HFI_CMD_CLOSE:
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED | HFI_HOST_FLAGS_INTR_REQUIRED |
+			     HFI_HOST_FLAGS_NON_DISCARDABLE;
+		break;
+	case HFI_CMD_DRAIN:
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED | HFI_HOST_FLAGS_INTR_REQUIRED;
+		break;
+	case HFI_CMD_START:
+	case HFI_CMD_STOP:
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
+		break;
+	case HFI_PROP_DX_ARCH_VERSION:
+	case HFI_PROP_PROFILE:
+	case HFI_PROP_LEVEL:
+	case HFI_PROP_TIER:
+	case HFI_PROP_RATE_CONTROL:
+	case HFI_PROP_COLOR_FORMAT:
+	case HFI_PROP_REQUEST_SYNC_FRAME:
+	case HFI_PROP_QUALITY_MODE:
+		payload_info = HFI_PAYLOAD_U32_ENUM;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	case HFI_PROP_FRAME_RATE:
+		payload_info = HFI_PAYLOAD_Q16;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	case HFI_PROP_BITSTREAM_RESOLUTION:
+	case HFI_PROP_QP_PACKED:
+	case HFI_PROP_MIN_QP_PACKED:
+	case HFI_PROP_MAX_QP_PACKED:
+	case HFI_PROP_PIXEL_ASPECT_RATIO:
+		payload_info = HFI_PAYLOAD_32_PACKED;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	case HFI_PROP_BUFFER_MAX_NUM_REFERENCE:
+	case HFI_PROP_MAX_B_FRAMES:
+	case HFI_PROP_AV1_MAX_LOOK_AHEAD_FRAMES:
+	case HFI_PROP_MAX_GOP_FRAMES:
+	case HFI_PROP_TOTAL_BITRATE:
+	case HFI_PROP_TOTAL_PEAK_BITRATE:
+	case HFI_PROP_VBV_DELAY:
+	case HFI_PROP_SECURE:
+		payload_info = HFI_PAYLOAD_U32;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
 	case HFI_PROP_CODEC_CAPS:
 		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
 		break;
@@ -164,6 +220,78 @@ int av1e_hfi_build_close_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scrat
 	return 0;
 }
 
+int av1e_hfi_build_cmd_buffer(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			      u32 buf_type, bool secure, u32 buf_addr, u32 buf_size,
+			      u32 sess_id)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)scratch;
+	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE +
+		       sizeof(struct av1e_hfi_buffer);
+	u32 host_flags;
+	int ret;
+
+	if (!scratch || !buf_addr || !buf_size || scratch_size < pkt_size)
+		return -EINVAL;
+
+	ret = av1e_hfi_build_pkt_header(&pkt->header, pkt_size, sess_id, &hfi->curr_header_id, 1);
+	if (ret)
+		return ret;
+
+	host_flags = secure ? HFI_HOST_FLAGS_CB_SECURE_NON_PIXEL : HFI_HOST_FLAGS_NONE;
+	ret = av1e_hfi_build_pkt_packet(&pkt->packet, pkt_size - AV1E_HFI_HEADER_SIZE,
+					HFI_CMD_BUFFER, host_flags, HFI_PAYLOAD_STRUCTURE,
+					&hfi->curr_packet_id);
+	if (ret)
+		return ret;
+
+	memset(&pkt->buffer, 0, sizeof(pkt->buffer));
+	pkt->buffer.type = buf_type;
+	pkt->buffer.base_address = buf_addr;
+	pkt->buffer.buffer_size = buf_size;
+	pkt->buffer.data_size = buf_size;
+
+	return 0;
+}
+
+/*
+ * Build a packet with a multi-word payload. @payload depends on @cmd_prop:
+ *
+ *   HFI_PROP_LINEAR_STRIDE_SCANLINE	struct av1e_res_reqs
+ */
+int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+				 u32 cmd_prop, const void *payload, u32 sess_id)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)scratch;
+	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE;
+	u32 host_flags = HFI_HOST_FLAGS_NONE;
+	const struct av1e_res_reqs *res_req;
+	u32 payload_info;
+	int ret;
+
+	if (!scratch || !payload || scratch_size < sizeof(*pkt))
+		return -EINVAL;
+
+	switch (cmd_prop) {
+	case HFI_PROP_LINEAR_STRIDE_SCANLINE:
+		res_req = payload;
+		pkt_size += 2 * sizeof(u32);
+		payload_info = HFI_PAYLOAD_64_PACKED;
+		pkt->payload[0] = (res_req->stride[1] << 16) | res_req->height[1];
+		pkt->payload[1] = (res_req->stride[3] << 16) | res_req->height[3];
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	ret = av1e_hfi_build_pkt_header(&pkt->header, pkt_size, sess_id, &hfi->curr_header_id, 1);
+	if (ret)
+		return ret;
+
+	return av1e_hfi_build_pkt_packet(&pkt->packet, pkt_size - AV1E_HFI_HEADER_SIZE,
+					 cmd_prop, host_flags, payload_info,
+					 &hfi->curr_packet_id);
+}
+
 /*
  * Checks shared by the SysInit responses: no session, at least min_size and
  * at most the bytes read from the MsgQ, then the firmware flags, which are
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
index f835e9f097ad..8b11db0980b2 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
@@ -20,6 +20,11 @@ int av1e_hfi_build_start_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scrat
 			       u32 fence_id);
 int av1e_hfi_build_close_fence(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
 			       u32 fence_id, u32 sync_id, u32 sync_flags);
+int av1e_hfi_build_cmd_buffer(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			      u32 buf_type, bool secure, u32 buf_addr, u32 buf_size,
+			      u32 sess_id);
+int av1e_hfi_build_multi_payload(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+				 u32 cmd_prop, const void *payload, u32 sess_id);
 int av1e_hfi_process_cmd_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
 				   u32 read_len);
 int av1e_hfi_process_prop_intf_ver_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
-- 
2.43.0

