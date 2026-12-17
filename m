Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533269;
	b=zZaiku2ygl2W7IsSpVNvfLL4v3K/HRHdVSZrMDc7ujMc9h01sV8QMmDszPi4W4qf72Ex
	 8VZ8AJW3eWmou3OlYIuOaXupEpEtu3/pgk8FNd2HaetYIEbtR7tdVpBG9XxrRlFo5MAgB
	 P59d7jdD4clt5BTFTnFB0YbDlUnXl9WeevZB6bWdQ/p45QSHLBVP+YI4940wFKDE2LT7l
	 GrFduZxRIbvtLyYdz3LpI/znwWRLNRmHf77HQeSjHSIM6jvpZPJo23aGGi54qPSBvNy1l
	 /Ec1rjf7MiuvmgNIs1V+/FMB0vKbvY9016WjB02Fpi6h3QZ1SQT1mccw6r+GCClqXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
	b=RcHdtfPMdpXcgNF2XPkKfHMeJu/6efYKuGT7fLnyQdsvs329VwOIkVI+6z5Umhy6AvIC
	 eC3qK2i3BHKadcFefQ57+PYyYxcMUsz74j1kez3TepjHzYA1PSVaG6QFP/Br4UtasbNir
	 bYznUZumS4A3vLtRN2eehw3QH4In1MVvwlyOa/QonhkYCdyIeGZDMcCPmJvgMnQ2pf9AY
	 6p1vHLBSrp2eCg93gMFHcIDBP9ErTO8QlWoEmQjI792SgeuKw8VpWF4knJiKviUldihNB
	 fZQp63lp3uR+7moT3vTnDw1JPyjRBnGfvko6VT+DInLiKaWojNo200z61qSqai+JZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AUIO2f/9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5HrL09i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAD6606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FAD6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUIO2f/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5HrL09i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8iWD4074245
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rF6JrPntEh9
	pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=; b=AUIO2f/9zhtx8pK8whmkzvsV63q
	BPZYFQqgkqlBnUE7bQ1B4VFZA6l83DoYWF+f08ctCisi+YE2DqQij7ZCWdpIhXB7
	Gi1HtcwcyKjqbUHSwQhNkfBvtH/jm1++VsLbv/LD2yl2lCK0bFETSLjQEAgXF4dN
	h8iZKgibC7HcSrpXqvxdS/RBtSJ3vpAtm7ne+3Qtb/J8rXrpoYY9aEdmf38BiQbg
	O8igtB+mpKxxaRtDaRWO9ryqeR6VynsLkWeAw9oTTlX/xgPecynbA78mNc6gIYQ/
	Cz84wO5n8xKjTxyTHBpgB/85ouvMDro43WMOuwGri9N58jyCwrx2/xfyI3A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq693c5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1079138a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533267; x=1798138067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
        b=Y5HrL09iyhh1kZT6eDm+Iuuv0oGWhw7n06dcVUcLUt+tkzj4Gi2BiHYVVIBn7J+7Wa
         zGSmKLof1Z5+IRfRsjZNf9NyPBMzqmNlYBszTnjzI3cpZb4Q8G2m6GD6Fvj0iXYMlMBs
         haIDLqx0oRezJeijNGgALPFRfI6KKAQdnrYbtctSPrRZCDYye34zmRdieafIt78Z7qJH
         D97zPj35XmzCQtwhTleiRna0l3loCIEn/9B01sWNpUdYckkttqHdjPpNxE3C8sNB5f4A
         nI9YQz+xlZ8KgHzOuAXb8g0qNllEzC0h2qxLjrHoMPSDPzsYel3twTw9KrzrpMpzykNf
         u+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533267; x=1798138067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rF6JrPntEh9pIXhXfhRjZLTEAU3zdGzHEIJr1G3wFpM=;
        b=L6CIpubPJdrCrrpZ9ckHWVwBf7Rn2Wz2EVpOJT0S3mCzmnJbepcqo7lghjEOPQXoeu
         r8DH1vEZRHuUiDABwn+cTOYdyWfYqxE/dDo42oqF2geFdNcV5U5TlpuHNwDNzE/FgGQf
         6GXQZw/2zWGdYEMPJE24nFslib9XkKBX8/39LTRg5MhJbEOdsJEurZNH8VbY7qEjEOP2
         49TnDhHAwhANP0onzSiHXyX7M7Ysdw+4MK7KmRPc1Jk/R593VVRLBL7d7dUo4fX9XJoB
         cZoDZ5U6soq3wv1/1svLwbrYjGYPIGKkuqca+xrF43eshh1Z4MpF+AuuaFxvuPmOArUx
         kNJQ==
X-Forwarded-Encrypted: i=1; AL+hErEBNc+qumS++lysmtnK7eGLFKfBNa3QP+ejaSu1Gkd09MGRUzkh86RVMMq8rLNYBjSjwYKXNpTArm7wkFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmxPd5i5gkN93aPuv9tpUsQczJoS/HUyFfozzNtWcnfQrpMKoO
	bEBCiRe2TJKtFvFXxRfq2rp+4MJJvr/1f2OkbviF0wAtQZngrXo7bG+Mc3FG8/RLoxP/X2oTsER
	5BuxKiCVwgSE9/YAqrWGexEGxRLoVjLHR6qyVSatJ0eKl1yAqLOUj3JYupCkTpeJ97+w=
X-Gm-Gg: AZFdTZcnEpt2x75mh7co+DVOft84kU+MhqRGNRwfux1laej/0+ZdvjD+aswOrTk/L6a
	Rk8r9P0ObMSMrKVfUrpZx0iD7OCmslE2eKzMsWXtJuxFcOaUijZO0HFUEQbNM73waSDPSR+khku
	x/gosKfG5hxjFnFj05ncamMWG6HLgB+jRYJ3HHJU8QUOD/p6UCo/e+gGJ1UqyVvE9g1mW+UymBC
	Di6LElXFTCceSKV/hUQPidJR6t/foRBWj/NGKGilR3olUGf/x2kxR6vkJlBCYxvw+tisCG2GoJA
	l41FDSLEiZyPGGF3+A58ayX+8g9zU91bZFe3qLK1iy/Ls5zlDRAgl8K6yniFaST69rU498YOXNz
	SF3bgbNucc90AIfxD5jlWtOTFl/Qtz5fFsJ3Z8F8KQ1oP4TesaXDl2g7l5i1cnNlREH5sogbNAo
	NDH7wdpNbJ6un4
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr2109540a91.19.1797533266903;
        Thu, 17 Dec 2026 10:47:46 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr2109526a91.19.1797533266333;
        Thu, 17 Dec 2026 10:47:46 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:45 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 07/36] media: qcom: av1e: Set up the firmware memory and device
Date: Fri, 18 Dec 2026 00:15:55 +0530
Message-ID: <20261217184700.2460913-8-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX8CIPLmxtr/Rp
 XNaDWEEueq0205DjcT1Dys5I+63W0DRE3Bi7ggoVDHKXO18u5xuAS2kVuU+XC/BgdlSV0UTdud0
 iKMX43KrXnbOos0i9q1InW5YS0XcqHIGk611R8MgaQVbsbVzwfnXmkGb9SXbNZvXQA39eMxErNo
 ZxCjhYMqoBWAVFMjALDSOsMoRbEwwi5Wccglcag17FobNnATWkeIMsnIJFg/SNkC6d4/GTj9sCu
 ficiUMN9diTMYTbzfxMUWXy7l3WJT6w1Hcp2kZ3CdYvx2rOQaxgWZG4mAILnVsY1a6DqIo/onRM
 CGLaJKxWSYxXq2w/qt0K1H2sz5DHQ+82aKj8tySfyqoMTrivqMOi9bqvSE3rr7lyA5ee+yNAvNl
 by9/+OSKNbQ4pAE6Lw6Sf9JG29PW70HrC4AmBk1WkWOXFb2Gitm4Ktpuyju51298a+jEP43IiTb
 CaAwZfOinBuYJc+TVDg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242e53 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=58PjalbSfxmeGYn6zRIA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX9GyL8i2j30O5
 yYrECUvI1i6kWGorg2oxVYx3/FVJl5ukqqZOrPjlRHLGjdH2f4tHhBW0Nr2asZNysWiR3bWRsUW
 hJF3iIm5sOq2BrICrJ/GiMzUDzf3ZV0=
X-Proofpoint-ORIG-GUID: 808Us-Hz-e2BHtmMD7npLMqZZPDX7-51
X-Proofpoint-GUID: 808Us-Hz-e2BHtmMD7npLMqZZPDX7-51
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The AV1E firmware is loaded into a reserved memory region and handled by
TZ PAS. Get the region and allocate the PAS context at probe, deferring
the probe until TZ PAS is available.

When Linux runs at EL2 it owns the SMMU, and the firmware stream has its
own SID described by the "video-firmware" child node. Register that child
so that it gets an IOMMU domain, the carveout is mapped in it when the
firmware is loaded.

The AV1E context bank and the HFI addresses are 32 bit. Set a 32 bit
DMA mask, maximum segment size and segment boundary, so that the DMA
API only hands out IOVAs the firmware can use.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |   3 +
 drivers/media/platform/qcom/av1e/Makefile     |   3 +-
 drivers/media/platform/qcom/av1e/av1e_core.h  |  10 ++
 .../media/platform/qcom/av1e/av1e_firmware.c  | 119 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_firmware.h  |  14 +++
 drivers/media/platform/qcom/av1e/av1e_probe.c |  27 +++-
 6 files changed, 174 insertions(+), 2 deletions(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.h

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index 8eb2a4aca172..fffc710ec0d9 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -3,7 +3,10 @@ config VIDEO_QCOM_AV1E
 	tristate "Qualcomm AV1E V4L2 encoder driver"
 	depends on VIDEO_DEV
 	depends on ARCH_QCOM || COMPILE_TEST
+	depends on IOMMU_DMA || COMPILE_TEST
 	depends on PM
+	select QCOM_SCM
+	select QCOM_PAS
 	select PM_OPP
 	help
 	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index 1d941e462a7d..deb8de9474da 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-av1e-y += av1e_probe.o \
+qcom-av1e-y += av1e_firmware.o \
+             av1e_probe.o \
              av1e_session.o \
              av1e_vidc.o
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 7f6c2094b478..a4c4fdad51c0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -6,12 +6,15 @@
 #ifndef __AV1E_CORE_H__
 #define __AV1E_CORE_H__
 
+#include <linux/dma-mapping.h>
 #include <linux/reset.h>
 #include <media/v4l2-device.h>
 
 struct dev_pm_domain_list;
 struct device;
 struct icc_bulk_data;
+struct iommu_domain;
+struct qcom_pas_context;
 
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
@@ -37,6 +40,10 @@ enum av1e_icc_path {
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
  * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
+ * @fw_dev: "video-firmware" child device on its own SID, used for the TZ
+ *	carveout mapping when Linux owns the SMMU (EL2). NULL otherwise.
+ * @fw_iommu_domain: @fw_dev IOMMU domain, carveout mapped at IOVA 0
+ * @pas_ctx: TZ PAS context for the firmware image
  */
 struct av1e_core {
 	struct device *dev;
@@ -51,6 +58,9 @@ struct av1e_core {
 	struct reset_control_bulk_data *resets;
 	struct dev_pm_domain_list *pmdomain_tbl;
 	struct device *pd_dev;
+	struct device *fw_dev;
+	struct iommu_domain *fw_iommu_domain;
+	struct qcom_pas_context *pas_ctx;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/media/platform/qcom/av1e/av1e_firmware.c
new file mode 100644
index 000000000000..7fec5f6ad1ac
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Firmware handling through TZ PAS.
+ *
+ * When Linux runs at EL2 it owns the SMMU, and the carveout has to be mapped
+ * for the firmware stream (DT "video-firmware" child, its own SID) before TZ
+ * releases the core from reset, as qcom_q6v5_pas does for remoteprocs.
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/iommu.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+
+#include "av1e_core.h"
+#include "av1e_firmware.h"
+
+/* Glymur TZ PAS ID */
+#define AV1E_PAS_ID				42
+
+/*
+ * Register the "video-firmware" child and give the firmware SID a paging
+ * domain of its own. The default one may be an identity domain.
+ */
+static int av1e_fw_dev_init(struct av1e_core *core)
+{
+	struct platform_device_info info = {};
+	struct iommu_domain *domain;
+	struct platform_device *pdev;
+	struct device_node *np;
+	int ret;
+
+	np = of_get_child_by_name(core->dev->of_node, "video-firmware");
+	if (!np)
+		return 0;
+
+	info.fwnode = of_fwnode_handle(np);
+	info.parent = core->dev;
+	info.name = np->name;
+	info.dma_mask = DMA_BIT_MASK(32);
+
+	pdev = platform_device_register_full(&info);
+	of_node_put(np);
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	ret = of_dma_configure(&pdev->dev, pdev->dev.of_node, true);
+	if (ret)
+		goto err_unregister;
+
+	domain = iommu_paging_domain_alloc(&pdev->dev);
+	if (IS_ERR(domain)) {
+		ret = PTR_ERR(domain);
+		goto err_unregister;
+	}
+
+	ret = iommu_attach_device(domain, &pdev->dev);
+	if (ret)
+		goto err_domain_free;
+
+	core->fw_dev = &pdev->dev;
+	core->fw_iommu_domain = domain;
+
+	return 0;
+
+err_domain_free:
+	iommu_domain_free(domain);
+err_unregister:
+	platform_device_unregister(pdev);
+
+	return ret;
+}
+
+/* Called from probe once TZ PAS is available: firmware child and PAS context */
+int av1e_fw_init(struct av1e_core *core)
+{
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(core->dev->of_node, 0, &res);
+	if (ret)
+		return ret;
+
+	ret = av1e_fw_dev_init(core);
+	if (ret)
+		return ret;
+
+	core->pas_ctx = devm_qcom_pas_context_alloc(core->dev, AV1E_PAS_ID,
+						    res.start, resource_size(&res));
+	if (IS_ERR(core->pas_ctx)) {
+		ret = PTR_ERR(core->pas_ctx);
+		core->pas_ctx = NULL;
+		av1e_fw_deinit(core);
+		return ret;
+	}
+
+	core->pas_ctx->use_tzmem = !!core->fw_dev;
+
+	return 0;
+}
+
+void av1e_fw_deinit(struct av1e_core *core)
+{
+	if (!core->fw_dev)
+		return;
+
+	iommu_detach_device(core->fw_iommu_domain, core->fw_dev);
+	iommu_domain_free(core->fw_iommu_domain);
+	platform_device_unregister(to_platform_device(core->fw_dev));
+	core->fw_dev = NULL;
+	core->fw_iommu_domain = NULL;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.h b/drivers/media/platform/qcom/av1e/av1e_firmware.h
new file mode 100644
index 000000000000..54d798a6bbfe
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_FIRMWARE_H__
+#define __AV1E_FIRMWARE_H__
+
+struct av1e_core;
+
+int av1e_fw_init(struct av1e_core *core);
+void av1e_fw_deinit(struct av1e_core *core);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index e3a2925b8e16..d245d5299832 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/clk.h>
+#include <linux/dma-mapping.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/interconnect.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -13,6 +15,7 @@
 #include <linux/reset.h>
 
 #include "av1e_core.h"
+#include "av1e_firmware.h"
 #include "av1e_vidc.h"
 
 static int av1e_init_icc(struct av1e_core *core)
@@ -207,6 +210,8 @@ static void av1e_remove(struct platform_device *pdev)
 
 	v4l2_device_unregister(&core->v4l2_dev);
 
+	av1e_fw_deinit(core);
+
 	v4l2_device_put(&core->v4l2_dev);
 }
 
@@ -245,11 +250,29 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	/* The AV1E context bank and all HFI addresses are 32 bit */
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	if (ret)
+		goto err_free;
+
+	dma_set_max_seg_size(dev, DMA_BIT_MASK(32));
+	dma_set_seg_boundary(dev, DMA_BIT_MASK(32));
+
+	/* TZ PAS may not be up yet */
+	if (!qcom_pas_is_available()) {
+		ret = -EPROBE_DEFER;
+		goto err_free;
+	}
+
+	ret = av1e_fw_init(core);
+	if (ret)
+		goto err_free;
+
 	platform_set_drvdata(pdev, core);
 
 	ret = v4l2_device_register(dev, &core->v4l2_dev);
 	if (ret)
-		goto err_free;
+		goto err_fw_deinit;
 
 	ret = av1e_register_video_device(core);
 	if (ret)
@@ -262,6 +285,8 @@ static int av1e_probe(struct platform_device *pdev)
 
 err_v4l2_unreg:
 	v4l2_device_unregister(&core->v4l2_dev);
+err_fw_deinit:
+	av1e_fw_deinit(core);
 err_free:
 	kfree(core);
 
-- 
2.43.0

