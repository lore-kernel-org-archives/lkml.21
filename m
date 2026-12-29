Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528098;
	b=aL2+WePK7qzSX/DQX/gRcvFBM4WzjbbsV9xScBiXII/CTDapG0UN4iIPlDopkhSIxlvW
	 MWEE4jp4iwieKb4n1iIeP0w8fKLUHDMPu4NRVDEM3p3GWStm8YLBUQPyKkhoVqHc7EmbV
	 Qvq7PC+X6mjOzBnkkoWKofuMpWXcCsXYj71HyUoV+OCJmzDnOb4AHC/0rIz/WXqAnKWmi
	 iTSLAAoZFCFuSH5puc1OFSG8J/OHpBRiTETfS7sjznTFPhDoiXQKaMx2fpdYNGuRl5ozX
	 zyU1X76QzjiqnlXNah52d0jk8TMdkFZrt0YlLKq0RRll1d22upTOx9GiTYSmnZ0QpKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qfDSpL+FVrf1YGB/Nv+cF1o45ORqO2SCdJ/6FBUCnFE=;
	b=JcliCAuiKhU09SSZy6xj4UlHzWDC87mRFIsNvOrHTOPB7gsFGcTGhN4C/4Weyi0fXeR1
	 1n8TLaCx9ftCc/NMyF36cKiJFCwQKy0k/naX4beNjby0ir1sKmUbihwpWATbn+pSM1l3c
	 zafUW2ckAWANOACqCCQ8EOie2u2wr9/gJ+P6Ov4mmScvQXXHWpm3Drc9HHL60TPE6vmCL
	 zKiTbriN1Xjf3Yz23HJXOtMVu+J0WNJcefkquU9uD1uyeI8k3nqeZc+4j8mQKxeqSPdvM
	 BgZd9fKLpka2PDgZv2GAqI+NglbJ48Wek3A30I6pHqfB5dZ7WI7cq28dEs8cE7FqMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p1g3QEyE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHeExv0B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF38606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF38606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p1g3QEyE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHeExv0B
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nCgQ2001788
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qfDSpL+FVrf1YGB/Nv+cF1o45ORqO2SCdJ/6FBUCnFE=; b=p1g3QEyESYd8umiI
	DzlM2zQARgl0Vbw6eJbXCRp7tsK6IO2YE/dGnaJXq9nS1fHPryyrSzEYKrRq56CF
	j89VeTVF9xJyxZx17nNrHb5dj3Bo0/xCWrBkIrqri+n68EeISOLUrcInI8ci2GU9
	Gcj+9s4zBvPYnDsN1n3RmWw0OSr5GANUZ6BYkzslPZjz49Y6b1HfS4CrOkjPiCsD
	HCMcLH+XISOps1XCHGsIB9uYmf3r8o0/w7LCAg1k1EgZpmpBdoW3mjtFnjM2tkte
	npbcWINXdM2zBY42Fq+1h999jWxgL8L/phf2bMXkeQG3OmtszaYOKl1DOACaE51f
	lMcfuQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn32us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so5780981a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528095; x=1799132895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfDSpL+FVrf1YGB/Nv+cF1o45ORqO2SCdJ/6FBUCnFE=;
        b=XHeExv0B4qjs8deimhylZUR5mtd8ZALd0YTHSk6FEdqjJPbpDNfGlz2V9hucQSnmcS
         W5Vwrq4G0uWGw5ws8mc/Qr5/zD+QxkbpytVRF+eHCU8KcGhpAkSkYlX19dYiUVfsLHr+
         W22fRiL6mwD4uqgjGQjFqAFUxWsJAelSKYiogvL1TnVGp/3Yr06czY7dNJ5u1EOYBr4V
         yXH80i070g3MIiquFxDLBNbuuJee4ws+RSIkpxcIvf15WSiQhbeab9T+DG1TOOAR9rDP
         BPDcuFv2vDQLnGNccYmtG3ICntTICPzrj14xT0uiRMwmdiFa6MJNqT79ub6Zqonw0s7F
         JKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528095; x=1799132895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfDSpL+FVrf1YGB/Nv+cF1o45ORqO2SCdJ/6FBUCnFE=;
        b=KKFXnxMAYRInb9sTitq9pWz7olGPI0rsCKliJ+RMESFkJP7DyYQ5cNBK/iM2AIExVP
         ocbpOla/6D7QHF5Eq9DI9GleWUA3xZn5gMaNDfxlgf0X0pyqxVqovkMTScHWC+BvHW4w
         orRC4CUis6/3SMvSH//ik26/45hvCj71uxSegLQ7fFetePtMhgehq2FSo8fRXuB3yPCf
         kFyKzMf+bQEdz1OZ4+Ui78seY3SL+Xa/0FcC+FEjHw6/3kbhlWJjVVw2xVhBVbKUnYQe
         GG057aTG4Pk7ACtUAxR/UaSeP8L+vK2E2OfDFL+sgy5yO4NcFCxn4bglK7yfCcey1AtZ
         pFog==
X-Forwarded-Encrypted: i=1; AL+hErGdpc3KMEC/y8MiVSRXqvbEb0IFv5TflhgA6t7qYtBb6SisUEC5BvEju8JkqxDrQGiH+B7/HaihAs5Mylk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGus34keyXFJyVwT7EwRi4HR4AAhExM1mKx0FH5/hJRvVynNVHZ
	E252v2SkI7mWkFu5LY2Vkd3+z1sAMn1L8pmjFh44tmA6Jx7AhvoKYPmASMYynLCjbHE6yiJkKV8
	H4c2WNMz1IgKpC/mort+O4NkKt2Ir/GLDqZkZsKBtv9DbebDYnKZuv3RNHyMyJRbjzNk=
X-Gm-Gg: AZFdTZcSKnPxMpv+5GnfyCY0HfQouTmos4bPc0QPZAIFAS0YGmRxajJZ+3RTgr9MPpy
	gGI+Ik03Fcu5w0xh8bn1wwV/aCyzVp5QsYRQe9efXHTMo16984z90lQpMD6Hoy6/lO1BebgDxBq
	80fCNYyFvzWOYcrinx+NiGypPfy5FhgfNbMI1L5+ghfRKHokhDzPhyu/cNaeQlK1uEl+GMsVtzR
	mr4AdEavMAlecAt+xkz/GFmxNP3L+mDcaYb7E0OSUf+oGqbApOPErJmwqhkYC7bzudh00SvzLdX
	UKZS/a0+qsAsh/r1+J9DbmK3EYbbabvwttHkEWvExNSRri615vplaZKXgbca/xeXjK0j2kEIbYl
	WeprVXZYSwwytEP2eEtv5DaWEwI8ok4LYQrYfGV2C5cpH96eXBQW1V6RW7k3u4jd1TNHa5P831U
	G5stOqyzW3dTrhHn8x
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr12593083a91.20.1798528094994;
        Mon, 28 Dec 2026 23:08:14 -0800 (PST)
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr12593060a91.20.1798528094295;
        Mon, 28 Dec 2026 23:08:14 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:13 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:24 +0530
Subject: [PATCH RFC v2 6/6] firmware: qcom: Add TrustZone and QSEE log
 tracing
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-6-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: 8OFG_5GPcYZpMjjt0Flwj5i6IMgDIXYo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX0ugbYnuvt3U0
 kL06gi5NJFDwn8DWZk3A3fvp4ObLrV/STeUeR2oZEiQQggNT3TAhRVnWUZLv8X30bcN7thzjwMJ
 LufAfeWC/T+lwYd26jaTrwkSFssBlQ0=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b335c60 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=xoxG3CjEP3GhgmGqIIEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 8OFG_5GPcYZpMjjt0Flwj5i6IMgDIXYo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX1Fuv1696IZOI
 utava2ETxhxhlZ3pQI0pSg3WzM3PxauCYEdOGHhgWx+N1PstyZX0KSkxc9tvzBqnX5ghmIpOWqf
 B77Xvi9j5XgbmuGLkfWKD4r9xvB41jqCc4cC6ETDsr+CcMyZqSubNxVUM2FykGDcPVuzhiDRkUk
 5pF/Q0WXUEIn3KH+CfJz/hHOZOEYqJhSNcdUE3XWRkFhKtslMzslKVO2l2Ez2N5pkChXuNVfFK5
 Xm4gC7QmXYpwfhUjoplZuRhme86iphWbFRAqh69jT4bPs31ViGMudMTGYffGS1IJw3T/9oyRQGa
 4bgiSZ8hwEEA63i7hLvn8Yi0f38seWRvKLdKfvYHuT/e1tavx1+UmO3yJdvN1tTrpBIv1l+7Hzl
 2RXpKm2UgHPIChqmhUxrgsTHzBahUOTa/1z2MkYhMWXWv+a7gk/DP8hCDBLcxXC4B75PAd27PRn
 QnTRWtboVvubfrIddZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Qualcomm secure firmware maintains diagnostic logs for TrustZone and
QSEE applications. These logs are useful for investigating secure
firmware failures, but are not directly available through standard Linux
tracing infrastructure.

Add a driver to collect plaintext TrustZone and QSEE logs and expose
them through a trace event.

TrustZone logs are read from a firmware-owned diagnostic buffer whose
address is published through IMEM. QSEE logs use a separate
HLOS-allocated buffer registered with secure firmware through SCM.

The driver periodically collects available log data, handles ring buffer
wraparound and overwrites, and preserves partial records across
collection intervals. Complete log lines are emitted through a shared
trace event with their source identified as TZ or QSEE.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 MAINTAINERS                             |   8 +
 drivers/firmware/qcom/Kconfig           |  12 +
 drivers/firmware/qcom/Makefile          |   2 +
 drivers/firmware/qcom/qcom_secure_log.c | 559 ++++++++++++++++++++++++++++++++
 drivers/firmware/qcom/qcom_secure_log.h |  33 ++
 5 files changed, 614 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..71e17e0de993 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23725,6 +23725,14 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SECURE LOG DRIVER
+M:	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
+F:	drivers/firmware/qcom/qcom_secure_log.c
+F:	drivers/firmware/qcom/qcom_secure_log.h
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 L:	linux-arm-msm@vger.kernel.org
diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 54b9abfb6aad..76a5c029eedf 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -42,6 +42,18 @@ config QCOM_TZMEM_MODE_SHMBRIDGE
 	  With this selected, all buffers passed to the TrustZone must be allocated
 	  using the TZMem allocator or else the TrustZone will refuse to use them.
 
+config QCOM_SECURE_LOG
+	tristate "Qualcomm Secure log tracing"
+	depends on (ARCH_QCOM || COMPILE_TEST) && OF && TRACING
+	depends on QCOM_SCM
+	help
+	  Collect plaintext logs to help diagnose Qualcomm TrustZone firmware
+	  errors and, where supported, QSEE secure application failures.
+
+	  Enable the qcom_secure_log:qcom_log trace event to capture the logs.
+	  In trace output, each message begins with "TZ:" for TrustZone
+	  diagnostics or "QSEE:" for secure application logs.
+
 config QCOM_QSEECOM
 	bool "Qualcomm QSEECOM interface driver"
 	depends on QCOM_SCM=y
diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
index 74c655856b0c..4616411a7597 100644
--- a/drivers/firmware/qcom/Makefile
+++ b/drivers/firmware/qcom/Makefile
@@ -10,3 +10,5 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
 obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
 obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
 obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
+obj-$(CONFIG_QCOM_SECURE_LOG) += qcom_secure_log.o
+CFLAGS_qcom_secure_log.o := -I$(src)
diff --git a/drivers/firmware/qcom/qcom_secure_log.c b/drivers/firmware/qcom/qcom_secure_log.c
new file mode 100644
index 000000000000..efb58c23a6a3
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_secure_log.c
@@ -0,0 +1,559 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/dma-mapping.h>
+#include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/firmware/qcom/qcom_tzmem.h>
+#include <linux/io.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/jiffies.h>
+#include <linux/limits.h>
+#include <linux/list.h>
+#include <linux/mm.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/workqueue.h>
+
+static int qcom_log_trace_enable(void);
+static void qcom_log_trace_disable(void);
+
+#define CREATE_TRACE_POINTS
+#include "qcom_secure_log.h"
+
+#define QCOM_LOG_POLL_MS	50
+/* Leave room for tracing headers on the smallest supported page size. */
+#define QCOM_LOG_MAX_LINE_LEN	SZ_2K
+#define QCOM_QSEE_LOG_SIZE	SZ_32K
+#define QCOM_QSEE_LOG_SIZE_V2	SZ_128K
+
+#define QCOM_SCM_FEAT_DIAG_ID		0x06
+#define QCOM_SCM_SECURE_LOG_ENCRYPTED	BIT(0)
+#define QCOM_SCM_SECURE_LOG_PLAIN_TEXT	BIT(1)
+
+/* Prefix of the diagnostic header; offsets are relative to its start. */
+struct qcom_tz_diag_header {
+	__le32 magic;
+	__le32 version;
+	__le32 cpu_count;
+	__le32 vmid_off;
+	__le32 boot_off;
+	__le32 reset_off;
+	__le32 interrupt_off;
+	__le32 ring_off;
+	__le32 ring_len;
+};
+
+struct qcom_log_position_legacy {
+	__le16 wrap;
+	__le16 offset;
+};
+
+struct qcom_log_position {
+	__le32 wrap;
+	__le32 offset;
+};
+
+/* Native-width cursor; legacy values are widened when reading the producer. */
+struct qcom_log_cursor {
+	u32 wrap;
+	u32 offset;
+};
+
+enum qcom_log_source {
+	QCOM_LOG_TZ,
+	QCOM_LOG_QSEE,
+};
+
+struct qcom_log_ring {
+	enum qcom_log_source source;
+	struct device *dev;
+	struct list_head node;
+	struct delayed_work work;
+	u32 ring_len;
+	struct qcom_log_cursor consumer;
+	char *line;
+	size_t line_len;
+	bool discard_line;
+	bool enlarged;
+};
+
+struct qcom_tz_log {
+	struct qcom_log_ring ring;
+	void __iomem *base;
+	u32 ring_off;
+};
+
+struct qcom_qsee_log {
+	struct qcom_log_ring ring;
+	void *buf;
+};
+
+struct qcom_secure_log {
+	struct qcom_tz_log tz;
+	struct qcom_qsee_log *qsee;
+};
+
+static LIST_HEAD(qcom_secure_logs);
+static DEFINE_MUTEX(qcom_secure_logs_lock);
+static bool qcom_log_trace_active;
+static struct device *qcom_qsee_log_dev;
+
+static int qcom_log_trace_enable(void)
+{
+	struct qcom_log_ring *log;
+
+	mutex_lock(&qcom_secure_logs_lock);
+	WRITE_ONCE(qcom_log_trace_active, true);
+	list_for_each_entry(log, &qcom_secure_logs, node)
+		if (enable_delayed_work(&log->work))
+			schedule_delayed_work(&log->work, 0);
+	mutex_unlock(&qcom_secure_logs_lock);
+	return 0;
+}
+
+static void qcom_log_trace_disable(void)
+{
+	struct qcom_log_ring *log;
+
+	mutex_lock(&qcom_secure_logs_lock);
+	WRITE_ONCE(qcom_log_trace_active, false);
+	list_for_each_entry(log, &qcom_secure_logs, node)
+		disable_delayed_work_sync(&log->work);
+	mutex_unlock(&qcom_secure_logs_lock);
+}
+
+static int qcom_secure_log_get_layout(struct device *dev, bool *enlarged)
+{
+	u64 version;
+	u32 major, minor;
+	int ret;
+
+	ret = qcom_scm_get_feat_version(QCOM_SCM_FEAT_DIAG_ID, &version);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot query TZ diagnostic feature version\n");
+
+	major = FIELD_GET(GENMASK_ULL(31, 22), version);
+	minor = FIELD_GET(GENMASK_ULL(21, 12), version);
+	/* Diagnostic feature versions 9.2, 9.3 and 9.4 use 32-bit positions. */
+	*enlarged = major == 9 && (minor == 2 || minor == 3 || minor == 4);
+	return 0;
+}
+
+static size_t qcom_log_position_size(const struct qcom_log_ring *log)
+{
+	return log->enlarged ? sizeof(struct qcom_log_position) :
+			       sizeof(struct qcom_log_position_legacy);
+}
+
+static bool qcom_log_read_position(struct qcom_log_ring *log,
+				   struct qcom_log_cursor *pos)
+{
+	union {
+		struct qcom_log_position_legacy legacy;
+		struct qcom_log_position wide;
+	} state;
+
+	if (log->source == QCOM_LOG_TZ) {
+		const struct qcom_tz_log *tz = container_of(log, struct qcom_tz_log, ring);
+		size_t size = qcom_log_position_size(log);
+
+		memcpy_fromio(&state, tz->base + tz->ring_off - size, size);
+	} else {
+		const struct qcom_qsee_log *qsee = container_of(log, struct qcom_qsee_log, ring);
+
+		if (log->enlarged) {
+			const struct qcom_log_position *producer = qsee->buf;
+
+			state.wide.wrap = READ_ONCE(producer->wrap);
+			state.wide.offset = READ_ONCE(producer->offset);
+		} else {
+			const struct qcom_log_position_legacy *producer = qsee->buf;
+
+			state.legacy.wrap = READ_ONCE(producer->wrap);
+			state.legacy.offset = READ_ONCE(producer->offset);
+		}
+	}
+
+	if (log->enlarged) {
+		pos->wrap = le32_to_cpu(state.wide.wrap);
+		pos->offset = le32_to_cpu(state.wide.offset);
+	} else {
+		pos->wrap = le16_to_cpu(state.legacy.wrap);
+		pos->offset = le16_to_cpu(state.legacy.offset);
+	}
+
+	/* Read ring data only after sampling the producer. */
+	rmb();
+	return pos->offset < log->ring_len;
+}
+
+static void qcom_log_emit_char(struct qcom_log_ring *log, char c)
+{
+	if (c == '\n') {
+		if (!log->discard_line && log->line_len) {
+			log->line[log->line_len] = '\0';
+			trace_qcom_log(log->source == QCOM_LOG_QSEE ? "QSEE" : "TZ", log->line);
+		}
+		log->line_len = 0;
+		log->discard_line = false;
+	} else if (c && c != '\r' && !log->discard_line) {
+		if (log->line_len == QCOM_LOG_MAX_LINE_LEN) {
+			log->line_len = 0;
+			log->discard_line = true;
+			dev_warn_ratelimited(log->dev, "Discarding overlong %s log line\n",
+					     log->source == QCOM_LOG_QSEE ? "QSEE" : "TZ");
+		} else {
+			log->line[log->line_len++] = c;
+		}
+	}
+}
+
+static void qcom_log_copy(struct qcom_log_ring *log, void *dst, u32 offset, u32 len)
+{
+	if (log->source == QCOM_LOG_QSEE) {
+		struct qcom_qsee_log *qsee = container_of(log, struct qcom_qsee_log, ring);
+
+		memcpy(dst, qsee->buf + qcom_log_position_size(log) + offset, len);
+	} else {
+		struct qcom_tz_log *tz = container_of(log, struct qcom_tz_log, ring);
+
+		memcpy_fromio(dst, tz->base + tz->ring_off + offset, len);
+	}
+}
+
+static u64 qcom_log_position_distance(const struct qcom_log_ring *log,
+				      const struct qcom_log_cursor *newer,
+				      const struct qcom_log_cursor *older)
+{
+	u32 wrap_mask = log->enlarged ? U32_MAX : U16_MAX;
+	u32 wraps = (newer->wrap - older->wrap) & wrap_mask;
+
+	return (u64)wraps * log->ring_len + newer->offset - older->offset;
+}
+
+/* Copy unread data and retain bytes not overtaken by the sampled producer. */
+static void qcom_log_read_log(struct qcom_log_ring *log,
+			      const struct qcom_log_cursor *producer)
+{
+	struct qcom_log_cursor *consumer = &log->consumer;
+	struct qcom_log_cursor after;
+	const char *source = log->source == QCOM_LOG_QSEE ? "QSEE" : "TZ";
+	u64 available, advanced;
+	u32 start = consumer->offset, count, first, i, skipped = 0;
+	bool overwritten;
+	char *data;
+
+	if (producer->wrap == consumer->wrap && producer->offset < start)
+		return;
+	available = qcom_log_position_distance(log, producer, consumer);
+	overwritten = available > log->ring_len;
+	count = min_t(u64, available, log->ring_len);
+	if (overwritten) {
+		start = producer->offset;
+		dev_warn_ratelimited(log->dev, "%s ring overrun; discarding incomplete records\n",
+				     source);
+	}
+	if (!count)
+		return;
+
+	data = kvmalloc(count, GFP_KERNEL);
+	if (!data)
+		return;
+	first = min(count, log->ring_len - start);
+	qcom_log_copy(log, data, start, first);
+	if (count > first)
+		qcom_log_copy(log, data + first, 0, count - first);
+	/* Finish the copy before re-reading producer metadata. */
+	rmb();
+	/* Keep only the suffix not overtaken by intervening firmware writes. */
+	if (!qcom_log_read_position(log, &after) ||
+	    (after.wrap == producer->wrap && after.offset < producer->offset))
+		goto out;
+	advanced = qcom_log_position_distance(log, &after, producer);
+	if (advanced > log->ring_len - count) {
+		skipped = min_t(u64, count, advanced - (log->ring_len - count));
+		if (!overwritten)
+			dev_warn_ratelimited(log->dev,
+					     "%s ring overrun; discarding incomplete records\n",
+					     source);
+		overwritten = true;
+		if (skipped == count)
+			goto out;
+	}
+
+	if (overwritten) {
+		log->line_len = 0;
+		log->discard_line = true;
+	}
+
+	for (i = skipped; i < count; i++)
+		qcom_log_emit_char(log, data[i]);
+	*consumer = *producer;
+out:
+	kvfree(data);
+}
+
+static void qcom_log_collect(struct work_struct *work)
+{
+	struct qcom_log_ring *log = container_of(to_delayed_work(work),
+						 struct qcom_log_ring, work);
+	struct qcom_log_cursor producer;
+
+	if (!READ_ONCE(qcom_log_trace_active))
+		return;
+	if (!trace_qcom_log_enabled())
+		goto out;
+	if (!qcom_log_read_position(log, &producer))
+		goto out;
+
+	qcom_log_read_log(log, &producer);
+out:
+	/* Trace-disable prevents the worker from rearming. */
+	if (READ_ONCE(qcom_log_trace_active))
+		schedule_delayed_work(&log->work, msecs_to_jiffies(QCOM_LOG_POLL_MS));
+}
+
+/*
+ * Accept only a successful full-status query with plaintext enabled and
+ * encryption disabled. Query errors do not permit logging.
+ * If full status is unsupported, the legacy query only diagnoses encryption;
+ * it cannot establish plaintext access, even when encryption is disabled.
+ */
+static int qcom_secure_log_query_status(struct device *dev)
+{
+	u64 encrypted;
+	u32 status;
+	int ret;
+
+	ret = qcom_scm_query_secure_log_status(&status);
+	if (!ret) {
+		if (!(status & QCOM_SCM_SECURE_LOG_PLAIN_TEXT) ||
+		    status & QCOM_SCM_SECURE_LOG_ENCRYPTED)
+			return dev_err_probe(dev, -EOPNOTSUPP,
+					     "Only unencrypted secure logs are supported\n");
+		return 0;
+	}
+	if (ret != -EOPNOTSUPP)
+		return dev_err_probe(dev, ret, "Cannot query secure log status\n");
+
+	ret = qcom_scm_query_encrypted_log_feature(&encrypted);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot query secure log encryption\n");
+	/* The legacy query cannot confirm plaintext buffer access. */
+	return dev_err_probe(dev, -EOPNOTSUPP,
+			     encrypted ? "Encrypted secure logs are unsupported\n" :
+			     "Legacy log query cannot verify plaintext buffer access\n");
+}
+
+static int qcom_secure_log_tz_init(struct platform_device *pdev, struct qcom_tz_log *tz,
+				   bool enlarged)
+{
+	struct qcom_log_ring *log = &tz->ring;
+	struct device *dev = &pdev->dev;
+	phys_addr_t phys, end;
+	struct resource *res;
+	void __iomem *slot;
+	u32 diag_size;
+	u64 addr;
+	int ret;
+
+	ret = of_property_read_u32(dev->of_node, "qcom,tz-log-size", &diag_size);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot read qcom,tz-log-size\n");
+
+	log->dev = dev;
+	log->enlarged = enlarged;
+	if (diag_size < sizeof(struct qcom_tz_diag_header) + qcom_log_position_size(log) + 2)
+		return dev_err_probe(dev, -EINVAL, "TZ diagnostic buffer is too small\n");
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res || resource_size(res) != sizeof(u64) ||
+	    !IS_ALIGNED(res->start, sizeof(u64)))
+		return -EINVAL;
+	/* IMEM is shared with the parent SRAM driver. */
+	slot = devm_ioremap(dev, res->start, sizeof(u64));
+	if (!slot)
+		return -ENOMEM;
+	addr = readq(slot);
+	phys = addr;
+	if (!phys || phys != addr || !IS_ALIGNED(phys, sizeof(u32)) ||
+	    check_add_overflow(phys, (phys_addr_t)diag_size - 1, &end))
+		return -EINVAL;
+
+	tz->base = devm_ioremap(dev, phys, diag_size);
+	if (!tz->base)
+		return -ENOMEM;
+	tz->ring_off = readl(tz->base + offsetof(struct qcom_tz_diag_header, ring_off));
+	log->ring_len = readl(tz->base + offsetof(struct qcom_tz_diag_header, ring_len));
+	if (tz->ring_off < sizeof(struct qcom_tz_diag_header) + qcom_log_position_size(log) ||
+	    log->ring_len < 2 ||
+	    range_overflows_t(size_t, tz->ring_off, log->ring_len, diag_size))
+		return dev_err_probe(dev, -EINVAL, "Invalid TZ diagnostic ring bounds\n");
+	log->line = devm_kmalloc(dev, QCOM_LOG_MAX_LINE_LEN + 1, GFP_KERNEL);
+	if (!log->line)
+		return -ENOMEM;
+	return 0;
+}
+
+static int qcom_secure_log_qsee_init(struct device *dev, struct qcom_secure_log *log,
+				     bool enlarged)
+{
+	size_t size = enlarged ? QCOM_QSEE_LOG_SIZE_V2 : QCOM_QSEE_LOG_SIZE;
+	size_t alloc_size = PAGE_ALIGN(size);
+	struct qcom_qsee_log *qsee;
+	dma_addr_t dma;
+	u64 bridge = 0;
+	int ret;
+
+	/* The supported TZ log devices use identity DMA ranges. */
+	if (device_iommu_mapped(dev))
+		return -EOPNOTSUPP;
+
+	guard(mutex)(&qcom_secure_logs_lock);
+	if (qcom_qsee_log_dev)
+		return -EBUSY;
+
+	qsee = devm_kzalloc(dev, sizeof(*qsee), GFP_KERNEL);
+	if (!qsee)
+		return -ENOMEM;
+	qsee->ring.line = devm_kmalloc(dev, QCOM_LOG_MAX_LINE_LEN + 1, GFP_KERNEL);
+	if (!qsee->ring.line) {
+		ret = -ENOMEM;
+		goto free_qsee;
+	}
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	if (ret)
+		goto free_line;
+	qsee->buf = dma_alloc_coherent(dev, alloc_size, &dma, GFP_KERNEL);
+	if (!qsee->buf) {
+		ret = -ENOMEM;
+		goto free_line;
+	}
+
+	if (!dma || !IS_ALIGNED(dma, PAGE_SIZE) || dma > U32_MAX - (alloc_size - 1)) {
+		ret = -ERANGE;
+		goto free_buf;
+	}
+
+	memset(qsee->buf, 0, alloc_size);
+	dma_wmb();
+	ret = qcom_tzmem_shm_bridge_create(dma, alloc_size, &bridge);
+	if (ret)
+		goto free_buf;
+	if (!try_module_get(THIS_MODULE)) {
+		ret = -ENODEV;
+		goto delete_bridge;
+	}
+	ret = qcom_scm_register_qsee_log_buf(dma, size);
+	if (ret) {
+		module_put(THIS_MODULE);
+		goto delete_bridge;
+	}
+
+	/* Keep the buffer, bridge and references while firmware may access it. */
+	qcom_qsee_log_dev = get_device(dev);
+	qsee->ring.dev = dev;
+	qsee->ring.enlarged = enlarged;
+	qsee->ring.source = QCOM_LOG_QSEE;
+	qsee->ring.ring_len = size - qcom_log_position_size(&qsee->ring);
+	log->qsee = qsee;
+
+	return 0;
+
+delete_bridge:
+	qcom_tzmem_shm_bridge_delete(bridge);
+free_buf:
+	dma_free_coherent(dev, alloc_size, qsee->buf, dma);
+free_line:
+	devm_kfree(dev, qsee->ring.line);
+free_qsee:
+	devm_kfree(dev, qsee);
+	return ret;
+}
+
+static void qcom_log_add(struct qcom_log_ring *log)
+{
+	INIT_DELAYED_WORK(&log->work, qcom_log_collect);
+	list_add_tail(&log->node, &qcom_secure_logs);
+	if (qcom_log_trace_active)
+		schedule_delayed_work(&log->work, 0);
+	else
+		disable_delayed_work(&log->work);
+}
+
+static int qcom_secure_log_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct qcom_secure_log *log;
+	bool enlarged;
+	int ret;
+
+	if (!qcom_scm_is_available())
+		return dev_err_probe(dev, -EPROBE_DEFER, "SCM is not ready\n");
+	log = devm_kzalloc(dev, sizeof(*log), GFP_KERNEL);
+	if (!log)
+		return -ENOMEM;
+	ret = qcom_secure_log_query_status(dev);
+	if (ret)
+		return ret;
+	ret = qcom_secure_log_get_layout(dev, &enlarged);
+	if (ret)
+		return ret;
+	ret = qcom_secure_log_tz_init(pdev, &log->tz, enlarged);
+	if (ret)
+		return ret;
+
+	ret = qcom_secure_log_qsee_init(dev, log, enlarged);
+	if (ret && ret != -EOPNOTSUPP)
+		dev_warn(dev, "QSEE log registration unavailable: %d\n", ret);
+
+	platform_set_drvdata(pdev, log);
+	mutex_lock(&qcom_secure_logs_lock);
+	qcom_log_add(&log->tz.ring);
+	if (log->qsee)
+		qcom_log_add(&log->qsee->ring);
+	mutex_unlock(&qcom_secure_logs_lock);
+	return 0;
+}
+
+static void qcom_secure_log_remove(struct platform_device *pdev)
+{
+	struct qcom_secure_log *log = platform_get_drvdata(pdev);
+
+	mutex_lock(&qcom_secure_logs_lock);
+	list_del(&log->tz.ring.node);
+	disable_delayed_work_sync(&log->tz.ring.work);
+	if (log->qsee) {
+		list_del(&log->qsee->ring.node);
+		disable_delayed_work_sync(&log->qsee->ring.work);
+	}
+	mutex_unlock(&qcom_secure_logs_lock);
+}
+
+static const struct of_device_id qcom_secure_log_of_match[] = {
+	{ .compatible = "qcom,tz-log" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_secure_log_of_match);
+
+static struct platform_driver qcom_secure_log_driver = {
+	.probe = qcom_secure_log_probe,
+	.remove = qcom_secure_log_remove,
+	.driver = {
+		.name = "qcom_secure_log",
+		.of_match_table = qcom_secure_log_of_match,
+	},
+};
+module_platform_driver(qcom_secure_log_driver);
+
+MODULE_DESCRIPTION("Qualcomm Secure log tracing");
+MODULE_LICENSE("GPL");
diff --git a/drivers/firmware/qcom/qcom_secure_log.h b/drivers/firmware/qcom/qcom_secure_log.h
new file mode 100644
index 000000000000..1eca1f20fd15
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_secure_log.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM qcom_secure_log
+
+#if !defined(_QCOM_SECURE_LOG_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _QCOM_SECURE_LOG_TRACE_H
+
+#include <linux/tracepoint.h>
+
+TRACE_EVENT_FN(qcom_log,
+	TP_PROTO(const char *source, const char *line),
+	TP_ARGS(source, line),
+	TP_STRUCT__entry(
+		__string(source, source)
+		__string(line, line)
+	),
+	TP_fast_assign(
+		__assign_str(source);
+		__assign_str(line);
+	),
+	TP_printk("%s: %s", __get_str(source), __get_str(line)),
+	qcom_log_trace_enable,
+	qcom_log_trace_disable
+);
+
+#endif
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE qcom_secure_log
+
+#include <trace/define_trace.h>

-- 
2.34.1

