Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533286;
	b=vNnRuSpmDKfuotB3LaSRWP7Sxy/Y17Ed9FR7u23E+/3Vl+FNZ+ebgjgVV5ClDBusOcm1
	 Zzu4ELhHdEbqZ+FaysPkNk/OMFIFfB64mOACxHTwEYGEeQKuTW2Az5R3PkxR0nFFy7oqK
	 Qa5GIdU2uVHu4AN1l/KbCtk2yX9SxnwlbGYrH6QmRImE2khrCmxLS6vQvtOwkQJM9/t60
	 kwUlHqVu0jI3xmx7N4vTkNY5NEq/cbUQWfirKsETNyORJm1AH8wu9kXatzfwonWmWfMbm
	 dyadJ+vs1ha/DK27Cv0s96bsjJRDJnBvc5Q/rEg2ihoYGrCNKIpluDDUf8jQUru+dcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L/noHVHM62BXLPmo07AKdIuhOMioABO9xnQa0g91SC0=;
	b=kUJqcQXuY2lPG3oVypuCUYfFSGDv0Q3IKcN75aNmSq8q1TUKX2vQhzsKRGvVE7FW26s9
	 H/VlKIQ2vBCRvik0eIBN4X2Jyw/3iyoHLhgFUTgSleGtZ697uh5ZGY4/DSZ/4MAVljYK8
	 7bgl86oeMUBvHx2JfAXvWcK0o03m2kLbXtdyzghw/rf6FQKJVTi6JETkSg8lxB4IPB6MI
	 aliRlNOnMGJaeojWKiSK14g3Or/Lij2ggtzWy23DxtBVRZSJmZWN1YgpjlpHqBgzv3EbC
	 lsa+FHatvHjNS02xhjkSLT7SqZp+1vHmQjgslYpIpuGCqthdxn+gEdeldJlHGHXUuqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nJzoK9gP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IoZPdVN6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696E8606A6BA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696E8606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nJzoK9gP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IoZPdVN6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Zrx3155982
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=L/noHVHM62B
	XLPmo07AKdIuhOMioABO9xnQa0g91SC0=; b=nJzoK9gP8G0Ba8krpBXZ0NZt9oi
	HSLuW0tFCNsh2KOSF55jd+XdysjwQsryJYOwL+3m6MTj22Ypejwelt6fo811I/3j
	RBMZGdNFhJuBOK3iV3WMwzORmJC/wI/fBVKR6nj4oB11uHi6siiUEQBzRLbB0c8N
	4l0C25gl2pSXJDav6VeFLYkjDQSIbm/SgHDVjOAMb9bDdiEvAFLPTdg5hH2DD6TJ
	YYIglbbCFi1FCZ4y3vDVf6CWc4ucDH/yt5uHz9n65vSMITpJYQ3ntEF6MSBVqkBO
	9bHjScBU6k+W7j2KFC3f6p0hicai0uqQwf+moDcL5a/JaoTdjSj+44U2JCA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm7jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:48:05 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18201415ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533285; x=1798138085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/noHVHM62BXLPmo07AKdIuhOMioABO9xnQa0g91SC0=;
        b=IoZPdVN6RYNoL6PH1OAxBYTA6ZPpuDuc6+ggiptSNBlWXjMgSo4uWXmkCwDQX4KfvZ
         jKibbTbMtNUjmd8FUjy0z1OtlF2xLFVOvharw90y2I4wZQdSQe5b6mIayICH9t0JiUsh
         vkZr8ravPFNaMwzA3UDY03qjVEeSkmsX3K7tpWupEgwpuVRm1V7/KTVIWxAOgJB70+qB
         slKePDN0fpSenoxop8SQf9UWWWHKy7wW3fug66CCGWcoxaov7fIdwLKSMUZa0ey0YMJN
         IKwxF3LBRMGfwSEkNFfHRa2w2b/9IfbdllnCYOIJ10KLtEHNvrME6VQ6FsJ4A+kzgc9L
         GGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533285; x=1798138085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/noHVHM62BXLPmo07AKdIuhOMioABO9xnQa0g91SC0=;
        b=FdjuZFxwemv3fAE9iVZClkcnvxnooNk+qPVvGrbArUnOHKKaaScf3sqOzdo8wKQVrz
         Af9OTIuPMhDG+bvilQ9RNxxwLmE/8yJnsmATGcUU7aWIHjPCD6kq5NjGCMWZ87bpKb4p
         egSxbn4qrqS+FMUY7nieZaE7Z7yCGbYO2qZ2QQgLcoxGxw3VG54ZN8nlqx/0C/r3IBG/
         FGt/KlefRLgbjCACC18SE1hlA7bGNuhySmfvvQfMmynh8F4mUAa0nOk6dnOdagh5JLVR
         FL1Hc3Pu2jm8XROOaLlXjgNFWd00nosC/sptQV0z8KnH7JMNyadZ7NiePeES7Ya1QlQi
         FlWA==
X-Forwarded-Encrypted: i=1; AL+hErF1dqTRdhIk3qULfr25hqESEmdXn0yRl26FnIfw8pwDpvqI/AlE8aLUgpqMfhkVijalg22ld+5knyjuMuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQmFuo1prxX4m1m43GdjphRq31hoH4eelahLf+xRBZUcygQJKX
	gXCMYwMtkcSYEzVMbGFs4X57vGDYcmDgv/KZCOTITqOmhO49th+ZWbG1CGnOr3m3NiPafwwfwtH
	jM5WV5VFqzNXxiKfu2bLBDLrFprA87Lq8a6ov351sbAL/dPpN6HFw/5DHhR7/7REFVGw=
X-Gm-Gg: AZFdTZdKa9IGqVb2a8G+to3E14hafRLCQBfu5WiZLHokEI3Jfuhqe/UF5NekpbsFER9
	eljzc1uusMi9bPhssjCkx98bwklrjT4tcKZdkZxnjNGUsU980x3ZEe5R/mfdVimCqdiNTlIrlev
	QCvxlFkqloBZtVoMilSJH8i7aNowD2zM5sTrRzwOAK7ZP2QVWdxlvS7SeNRNbOYdxW+fsC6bkjG
	vlZDyN1i4ahZ+PfxCqMkoLG50X0zDsXQzlaUskCplT1KGXJFr7RjVixCeKgQVKJZpk4WHesRYaX
	z63ZTuheCYqlRgR7DQ6vaC9aSSOtsP/2gmNNunSo3mp6xhCN/zW+eo3XNydfWjrtK0lCQlabvXq
	988UjUKtBcOXYxs04DyWfGX9IfOAPT3yKaUfdaOTz3EygSAT7nASY2cEVRrCdoHCB8AkugyRYqu
	9KWpsqkXhV83t+
X-Received: by 2002:a17:903:22ce:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f548fe9a37mr27322085ad.40.1797533284913;
        Thu, 17 Dec 2026 10:48:04 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f548fe9a37mr27321915ad.40.1797533284421;
        Thu, 17 Dec 2026 10:48:04 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:04 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 10/36] media: qcom: av1e: Allocate the HFI queues
Date: Fri, 18 Dec 2026 00:15:58 +0530
Message-ID: <20261217184700.2460913-11-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX8WeBSzIay/du
 N1NFXY+McUB574l2eqcO1RdB6ixAiwMtiEFTU2VOf3SDQLZxIuOvOkvCYPyUL/hkJGDJDWbAiNX
 kqLmphH9+CCDKJWNHtajxGJAss7cuOY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1smmw1TwoAlO
 czgSqISDaidnH3Ims8k2goOG9M3cZfIA0yMPOZNUor5/EqNR//wCAceav6PR7X2lyCCLfG+ogIt
 oh58GJkvbwKFKptOmYQwuMQi64wfCFVn04Kr/mx5tX8cKulsqqf688sobtfVBQ3imb9GAWgYalR
 WKhiJ2TMFAkh9VeHpMDTQgTkslPkkv/JXk7ev4ObkYaVH889JjPbTmO0xhPlLDyw1imjLZxw5S/
 /3ORiPmsDRJ6l4Wg3kaf2YOrSEGBlHGja61oVuvPfn8BBvFUIUbdqWzAQeHjz8LyRvzX1BLXaFY
 SDVHHLNh4GW+XgiqjZ9PyuqN6KeGwUbe5a/0fSQs/D2TrA69zOEoOEgAVcn1X4QdZvfoepdRZr+
 cHM9mMDA9sUspVnq8lxoGQ3oXc64l/LaQpsUWWWg/QHIcB8YMcZv015RR+NsIg6XoFCWxbhfxdy
 /r6uffMmPmMB6voyO8A==
X-Proofpoint-ORIG-GUID: x3-KMaW8uENnnJoyoY_t-hnDvwkOr4gZ
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242e65 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ESY4-S9lr4hSx-fLhYEA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: x3-KMaW8uENnnJoyoY_t-hnDvwkOr4gZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The host and the firmware talk through three HFI queues in shared
memory: a command queue from the host and a message and a debug queue
from the firmware. A queue table in front of them describes each queue
to the firmware, and a buffer behind them receives the subsystem failure
reason (SFR) text when the firmware crashes.

Allocate all of it as one DMA buffer at first open and free it at
remove. The queue table is filled in and the SFR buffer cleared each
time before the VPU boots, as the firmware is given their addresses at
boot. The queue sizes and the SFR size are fixed in the driver, the
firmware reads the size of each queue from its header.

The firmware is not given the queues yet; that happens when the VPU is
booted in the next patch.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Makefile     |   1 +
 drivers/media/platform/qcom/av1e/av1e_core.c  |  23 +++-
 drivers/media/platform/qcom/av1e/av1e_core.h  |  47 +++++++
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  61 +++++++++
 .../media/platform/qcom/av1e/av1e_hfi_queue.c | 120 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |  15 +++
 6 files changed, 265 insertions(+), 2 deletions(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_queue.h

diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index d3d5745e5ddb..c5d04945dcc7 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 qcom-av1e-y += av1e_core.o \
              av1e_firmware.o \
+             av1e_hfi_queue.o \
              av1e_probe.o \
              av1e_resources.o \
              av1e_session.o \
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index c8824edab082..637211428946 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -14,6 +14,7 @@
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
+#include "av1e_hfi_queue.h"
 #include "av1e_vpu_common.h"
 
 static int av1e_core_vpu_init(struct av1e_core *core, const struct firmware *fw)
@@ -32,6 +33,17 @@ static void av1e_core_vpu_deinit(struct av1e_core *core)
 		dev_err(core->dev, "PIL unload failed %d\n", ret);
 }
 
+/*
+ * HFI queues are initialised before the VPU is booted since INIT_VPU hands
+ * the queue table and SFR addresses to the firmware.
+ */
+static int av1e_core_hwl_start(struct av1e_core *core, const struct firmware *fw)
+{
+	av1e_hfi_queues_init(core);
+
+	return av1e_core_vpu_init(core, fw);
+}
+
 static int av1e_core_power_on(struct av1e_core *core)
 {
 	int ret;
@@ -82,11 +94,15 @@ int av1e_core_init(struct av1e_core *core)
 		goto exit;
 	}
 
-	ret = av1e_core_power_on(core);
+	ret = av1e_hfi_queues_allocate(core);
 	if (ret)
 		goto exit;
 
-	ret = av1e_core_vpu_init(core, fw);
+	ret = av1e_core_power_on(core);
+	if (ret)
+		goto err_queue_deallocate;
+
+	ret = av1e_core_hwl_start(core, fw);
 	if (ret)
 		goto err_power_off;
 
@@ -100,6 +116,8 @@ int av1e_core_init(struct av1e_core *core)
 
 err_power_off:
 	av1e_core_power_off(core);
+err_queue_deallocate:
+	av1e_hfi_queues_deallocate(core);
 exit:
 	release_firmware(fw);
 	mutex_unlock(&core->lock);
@@ -118,6 +136,7 @@ void av1e_core_deinit(struct av1e_core *core)
 	if (core->state != AV1E_CORE_DEINIT) {
 		av1e_core_vpu_deinit(core);
 		av1e_core_power_off(core);
+		av1e_hfi_queues_deallocate(core);
 		core->state = AV1E_CORE_DEINIT;
 	}
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 626c06565b33..5d4935894a43 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -11,6 +11,8 @@
 #include <linux/reset.h>
 #include <media/v4l2-device.h>
 
+#include "av1e_hfi_defines.h"
+
 struct dev_pm_domain_list;
 struct device;
 struct icc_bulk_data;
@@ -23,6 +25,50 @@ enum av1e_core_state {
 	AV1E_CORE_INIT,
 };
 
+/*
+ * One HFI queue: header, firmware address, kernel mapping and the size the
+ * host allocated. The firmware can write the shared header, so the indexes
+ * are bounded by q_size, not by qheader_q_size.
+ */
+struct av1e_iface_q_info {
+	struct av1e_hfi_queue_header *qhdr;
+	u32 engine_addr;
+	u8 *kva;
+	u32 q_size;
+};
+
+/* A buffer in the HFI allocation, after the queues */
+struct av1e_hfi_buf {
+	u32 buffer_size;
+	u32 engine_addr;
+	u8 *kva;
+};
+
+/* Layout of the HFI allocation */
+struct av1e_hfi_queue_info {
+	u32 sfr_offset;
+	u32 num_queues;
+	u32 qtable_size;
+	u32 sfr_buffer_size;
+	u32 max_pkt_size_per_cmd;
+	u32 max_dma_queue_entries;
+};
+
+/*
+ * struct av1e_hfi_data - HFI state
+ *
+ * @alloc_kva/@alloc_daddr/@alloc_size: one DMA buffer, laid out as drawn in
+ *	av1e_hfi_queue.c.
+ */
+struct av1e_hfi_data {
+	struct av1e_hfi_queue_info queue_info;
+	void *alloc_kva;
+	dma_addr_t alloc_daddr;
+	size_t alloc_size;
+	struct av1e_iface_q_info queue[AV1E_IFACEQ_NUMQ];
+	struct av1e_hfi_buf sfr_buffer;
+};
+
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
 struct av1e_vpu_info {
 	u32 hw_version;
@@ -98,6 +144,7 @@ struct av1e_core {
 	enum av1e_core_state state;
 	bool removed;
 	bool powered;
+	struct av1e_hfi_data hfi;
 	struct av1e_vpu_info vpu_info;
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
new file mode 100644
index 000000000000..b9be449b1366
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * AV1E HFI (host firmware interface) definitions.
+ *
+ * These are the firmware interface: every value and structure layout must
+ * stay bit-exact with the firmware. Names follow the firmware interface
+ * definitions; structures get an av1e_ prefix.
+ */
+
+#ifndef __AV1E_HFI_DEFINES_H__
+#define __AV1E_HFI_DEFINES_H__
+
+#include <linux/types.h>
+
+/* Queue indexes in the queue table */
+#define AV1E_IFACEQ_NUMQ				3
+#define AV1E_IFACEQ_CMDQ				0
+#define AV1E_IFACEQ_MSGQ				1
+#define AV1E_IFACEQ_DBGQ				2
+
+/* Queue directions */
+#define AV1E_IFACEQ_HOST_TO_ENGINE			0
+#define AV1E_IFACEQ_ENGINE_TO_HOST			1
+
+#define AV1E_HFI_MAX_PKT_SIZE_PER_CMD			0x4000
+
+/* Queue table header */
+struct av1e_hfi_queue_table_header {
+	u32 qtable_version;
+	u32 qtable_size;
+	u32 qtable_num_queues;
+	u32 reserved[5];
+};
+
+/* Queue header */
+struct av1e_hfi_queue_header {
+	u32 qheader_version;
+	u32 qheader_size;
+	u32 qheader_qstart_addr;
+	u32 qheader_q_size;
+	u32 qheader_q_type;
+	u32 reserved0[3];
+	u32 qheader_read_idx;
+	u32 reserved1[3];
+	u32 qheader_write_idx;
+	u32 reserved2[3];
+	u32 qheader_tx_req;
+	u32 reserved3[3];
+	u32 qheader_rx_req;
+	u32 reserved4[3];
+};
+
+/* Queue table size: table header and one header per queue */
+#define AV1E_IFACEQ_TABLE_SIZE	(sizeof(struct av1e_hfi_queue_table_header) + \
+				 sizeof(struct av1e_hfi_queue_header) * AV1E_IFACEQ_NUMQ)
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
new file mode 100644
index 000000000000..dc2c8a4216c0
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -0,0 +1,120 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * HFI queue transport: CmdQ (host to FW), MsgQ and DbgQ (FW to host).
+ *
+ * Memory layout (single DMA allocation):
+ *
+ *   +--------------------+ alloc_daddr
+ *   | queue table header |
+ *   | 3 x queue header   |  qtable_size = AV1E_IFACEQ_TABLE_SIZE
+ *   +--------------------+
+ *   | CmdQ               |  max_pkt_size_per_cmd * max_dma_queue_entries
+ *   | MsgQ               |
+ *   | DbgQ               |
+ *   +--------------------+ alloc_daddr + sfr_offset
+ *   | SFR                |  sfr_buffer_size
+ *   +--------------------+
+ *
+ * Read/write indexes are byte offsets from the start of each queue.
+ */
+
+#include <linux/dma-mapping.h>
+
+#include "av1e_core.h"
+#include "av1e_hfi_queue.h"
+
+#define AV1E_SFR_BUFFER_SIZE			0x1000
+
+/*
+ * The queue depth is set by the host: the firmware reads the size of each
+ * queue from its queue header. 8 entries of the largest packet take 128 KiB
+ * per queue.
+ */
+#define AV1E_MAX_DMA_QUEUE_ENTRIES		8
+
+int av1e_hfi_queues_allocate(struct av1e_core *core)
+{
+	struct av1e_hfi_queue_info *qinfo = &core->hfi.queue_info;
+	struct av1e_hfi_data *hfi = &core->hfi;
+
+	qinfo->num_queues = AV1E_IFACEQ_NUMQ;
+	qinfo->max_pkt_size_per_cmd = AV1E_HFI_MAX_PKT_SIZE_PER_CMD;
+	qinfo->max_dma_queue_entries = AV1E_MAX_DMA_QUEUE_ENTRIES;
+	qinfo->sfr_buffer_size = AV1E_SFR_BUFFER_SIZE;
+	qinfo->qtable_size = AV1E_IFACEQ_TABLE_SIZE;
+	qinfo->sfr_offset = qinfo->qtable_size +
+			    qinfo->max_pkt_size_per_cmd * qinfo->max_dma_queue_entries *
+			    qinfo->num_queues;
+
+	hfi->alloc_size = qinfo->sfr_offset + qinfo->sfr_buffer_size;
+
+	/*
+	 * The firmware is given the queue table and SFR addresses through
+	 * INIT_QTABLE_BASE/INIT_SFR_BASE, so any 32 bit IOVA works.
+	 */
+	hfi->alloc_kva = dma_alloc_attrs(core->dev, hfi->alloc_size, &hfi->alloc_daddr,
+					 GFP_KERNEL, DMA_ATTR_WRITE_COMBINE);
+	if (!hfi->alloc_kva)
+		return -ENOMEM;
+
+	return 0;
+}
+
+void av1e_hfi_queues_init(struct av1e_core *core)
+{
+	struct av1e_hfi_queue_info *qinfo = &core->hfi.queue_info;
+	struct av1e_hfi_data *hfi = &core->hfi;
+	struct av1e_hfi_queue_table_header *qtbl_hdr;
+	struct av1e_iface_q_info *q;
+	u32 q_size, offset, i;
+
+	q_size = qinfo->max_pkt_size_per_cmd * qinfo->max_dma_queue_entries;
+
+	/* Version 0, empty queues, CmdQ type HOST_TO_ENGINE: only the rest is set below */
+	memset(hfi->alloc_kva, 0, hfi->alloc_size);
+
+	qtbl_hdr = hfi->alloc_kva;
+	qtbl_hdr->qtable_size = qinfo->qtable_size;
+	qtbl_hdr->qtable_num_queues = qinfo->num_queues;
+
+	for (i = 0; i < qinfo->num_queues; i++) {
+		q = &hfi->queue[i];
+		offset = qinfo->qtable_size + i * q_size;
+
+		q->engine_addr = hfi->alloc_daddr + offset;
+		q->kva = hfi->alloc_kva + offset;
+		q->qhdr = hfi->alloc_kva + sizeof(*qtbl_hdr) + i * sizeof(*q->qhdr);
+		q->q_size = q_size;
+
+		q->qhdr->qheader_size = sizeof(*q->qhdr);
+		q->qhdr->qheader_qstart_addr = q->engine_addr;
+		q->qhdr->qheader_q_size = q_size;
+		q->qhdr->qheader_rx_req = 1;
+	}
+
+	hfi->queue[AV1E_IFACEQ_MSGQ].qhdr->qheader_q_type = AV1E_IFACEQ_ENGINE_TO_HOST;
+	hfi->queue[AV1E_IFACEQ_DBGQ].qhdr->qheader_q_type = AV1E_IFACEQ_ENGINE_TO_HOST;
+
+	/* The first u32 of the SFR is the buffer size */
+	hfi->sfr_buffer.engine_addr = hfi->alloc_daddr + qinfo->sfr_offset;
+	hfi->sfr_buffer.buffer_size = qinfo->sfr_buffer_size;
+	hfi->sfr_buffer.kva = hfi->alloc_kva + qinfo->sfr_offset;
+	*(u32 *)hfi->sfr_buffer.kva = qinfo->sfr_buffer_size;
+
+	/* Queue headers must be visible before the address is given to the VPU */
+	wmb();
+}
+
+void av1e_hfi_queues_deallocate(struct av1e_core *core)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+
+	if (hfi->alloc_kva)
+		dma_free_attrs(core->dev, hfi->alloc_size, hfi->alloc_kva,
+			       hfi->alloc_daddr, DMA_ATTR_WRITE_COMBINE);
+	hfi->alloc_kva = NULL;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
new file mode 100644
index 000000000000..6ecdc09eb102
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_HFI_QUEUE_H__
+#define __AV1E_HFI_QUEUE_H__
+
+struct av1e_core;
+
+int av1e_hfi_queues_allocate(struct av1e_core *core);
+void av1e_hfi_queues_init(struct av1e_core *core);
+void av1e_hfi_queues_deallocate(struct av1e_core *core);
+
+#endif
-- 
2.43.0

