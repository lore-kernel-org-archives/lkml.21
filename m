Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567322;
	b=J9dEB41zs7Z6Lz1ppPcs5kFZ7uDZa6k3naX6X2ReA3GcMebWbn2ITN3eAN4h2g0DhL6M
	 8sYtyDuMLMsgFLgx91DJdrHLrqc6cp37qeDCHllQgXiGU3QJHOaXPiUvvqSy3x9EWWc87
	 3x7edPqqOJl7gzn9P6paTUKwh/4V+vR5fpo4IhRDZwSQ/pkgAINYYjkqJjEtxey2Xs2vg
	 IzKRZyem2A4PzKYC33ZOLgQuRox9cmonxH2eQrTpyNv7iU/oViAOnqxDnSO9sZbHJvkcw
	 RTVE7ak6dH5vYK6EP1hS4whzEv0Xqil7su6t4b5VVS0EWw6NKIOuF3MYw7Yd/KpA4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
	b=jmwmaHppJEwtuTRPr0xCXiNmqGvcRLx0L9g4hV2A5FyGYRjzqexU9qL+iu7uFzKsToum
	 e1upY1DLirIiuwWwvzlY/BIc4scZFnpZDY5xsr+Z1ALb5Z/Z5AdMq0rwlcqsiss+b8psf
	 SGm1ytaoB+WaY8k6Aa1SvxYWI8gVczJ7BxzBe7WjAH7uyS0gvW8d5runh+eQ4WVP2o4Wq
	 TKXC3I8Us/9BIoGz+a07+iW5SSXEWMH2a9seV8vWWU8jkAjyUaMs/A5stPiN0YCqk8u7+
	 cXXmu2CdsTWI5sw1Uph7Wwp4RU6yUixrv1owEWXTPivRr1UojBL9Kd0/jVa+MbxGR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pvpyf8Z3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2JzELmi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3132606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3132606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pvpyf8Z3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2JzELmi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3axRG938054
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=; b=Pvpyf8Z3PQ13nImE
	EriVjJqfVBex7vHVlQ1Dnw+cm5VETzFwWVyjNnLAp6QZsBY+aegVHSOUQkRVAn+f
	SJGmnJbezV7hRDM6fBiK2LogvHWlB2lHLMRRXa9uTuVxoDhlys1semHfemX70C4e
	YtwEJNeC01RFhU9QEhOJbGrElZryw/rCZGTeNl/XMz9qFoOH0aQkG5bXE7/Ta4iP
	uP0GLP9k0l0uCnoU3YReZoKeAwrPhhs5BDLfGDBHDK1y6fiM6/XkpiSsS8olto2/
	aQCI56FRvn7IedwqvqZSBzxctnsuQXnArHDXuC43Hfpfo23dIMEjKsUr5nXOXfyb
	043/0A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58cr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:21 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso1869565c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567320; x=1798172120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=g2JzELmiCxTU+mQQxL1e9OSNlpn1z5Le3tIBJNEEzqNnSKWYom8l23aelWrYZ9J6Cw
         79x2iOXHRNKFOWKgfdVyNxpT/5ke6nQ3eJdeu4smLnsMWsNh74b2WFaica5QyagFNSLq
         RmgTcVDOtQnp6RvKeSXs1gbEUVKvtggpZ7/yny9qGAZ+k+u+LTnscztRO08StyBOOPjZ
         SzK4EguSKydim8SGs4fHOyJWBUrB+JhnOO1Vjfq92yEIxhELEnQBuNJQQhBfWjB0r+y3
         4HcUQsAuog6CxPR3FDQ4QiupLEDLuEmJ+vChbnIzKgkmVUismDTOQGAdPxSZbAAC/IOF
         75gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567320; x=1798172120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=OcGpKsidB9Uul56S367usoGSokj4AzhpDFxJ8M/F0lxKPUa011UuUV9yzBZNKBejXN
         4OPvgxPmqCpFC+KLSNwiceIICY2ihPeYHZCta9il1oS7N4RAipl4PFtv5+11f8v9ArqN
         lmVr3sPu25s0vUwvcOP3/cmltzew2IFTSlDSJiyvbvpsWnlI/1Wv4V6TJKseBjyekNNQ
         HAe1CpXasW+wZdGcuUa5CMErQ3+IKeh0oLwh+WhlymOqnV4oQ6pRnApiIz05EyZN/VyE
         1D1LNrJyXoS+mxLlsQUJnwZbbHOLTqBnP0ByC7Pb11zPfO2bzUFZ8+uWLPCgYGx4ZU5c
         q15g==
X-Forwarded-Encrypted: i=1; AL+hErGSRIGrYyKhbCMPEQyD35eIq/4xB7YHcnMbfaTMq+CJSDyFkpZn3oRVtzALTQjYABIGsFshY1S96rv2FVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeT0ekVAT7QjoN7OoprsbSz84TjuiSSpmZFsRDO2kYr8vbtYs8
	ee20kLX9QVZcomMGfZA1iuk8jBiGOTLYqwuinW3b2ldPomDDU780CYVaXxv+TIgvl4cLSHI3QDF
	+wLri3dc5RI5wKTIJ6BwN0WNeHhMObCRqsmmxzrqSwXxN/G/n9m05cLDcWSmMbPoDrGQ=
X-Gm-Gg: AZFdTZe4YQFVtOG/zZ14OicZHoNCHCjrytD3SxYkUTW4iHicUxguC3TG2dqWmOAXJEW
	cyAWGq8y0JJAgZms/FRL9b6utn+90/+5Z+5OBLl27BlKvcv5vgvXZG8nje9txmxK7O7sGuFw8N+
	jGWjTccDbWhCuSKw5Oy6A9EOX35rmDTZ/JRm+unr7Stkof9AkbPz6UkUS4mDLMRF5LssE3e8584
	11T6wcWDD9HHbY3i5vvC9bwv0By9qwVW1YmMOKOPYgsYkAh1Rky6+7sm6D9UwiGOFTNkD6edEwj
	Bhu7kbWc2Eimr5F4sXpzCBqYU6CN1J4wIOSzzvpvJCMDN2pOGUOjZ5XkjnfOY2t5jDzR6H/ChkX
	XsZ3KHYLJu25Ss7WZv6C3H5/MIaNr/0+folVWlXFp5JtzYkwsKGLprAN9fLrGOBt2Y6rixIWoUX
	Y4HohX7IMB7zejewQ+uwXRb2nEwvsjGKkDHc1R
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr3731907c88.9.1797567320115;
        Thu, 17 Dec 2026 20:15:20 -0800 (PST)
X-Received: by 2002:a05:701a:cb96:10b0:1b7:86d3:3c0d with SMTP id a92af1059eb24-1bc09e42467mr3731871c88.9.1797567319144;
        Thu, 17 Dec 2026 20:15:19 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm138587c88.13.2026.12.17.20.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:15:18 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 20:15:13 -0800
Subject: [PATCH v5 3/4] rtc: Add Qualcomm GIO RTC driver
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
Message-Id: <20261217-gio-framework-rtc-driver-2026-10-12-v5-3-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797567313; l=7185;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ZhmCyb9V8aHlDgZhutgzpYo13EOIXkEMig72sIqXCfo=;
 b=4FsrzqMShhP9HhN8E2p67kyAA6unVrUkoXSYaxqT4aj+Cn7lM81qOhvoifFSI+DxaXGHgtGbh
 XfwbNIG1JVhCQf3XgnyFBA1bFBvalVkc2DM2tIVyGnIreTd0fNvxMSp
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX8EMiSV5KInPD
 VB0Ziuo2KOgUx/09K7eZXVlVbOPKas699ZsitlvY/E+bPfOG3fbPpCpK0dO41L9Pux+QxBWoGXL
 vYIXZQ2CK9LHVStBPljyIKPvuB9kYgaXFeASucEG/EzYvYZHZvKIlIsbj//V2lIF5XskNqaKLhm
 xj73+1VsDRmk0/ETIhqRtr7XlPSg3/N3+bhF7v8yEcCBno4ya/AcDKmhWJkQwKzwtDIhKKm/vRQ
 rLXRsWykNRgXku2A8X49tOhLsWS7GYW66jiVFAQ4am/Kx4+WsLleAOaJP9of0q514V4XR7tA8oW
 cg9+839/UFPymyFy/4HEvB6wTt5fWUT53UfM42ZBDvO37rDhOEIBNo7EEp0g8tXdZGpLgznnz9l
 GvJtm/gLhp1SgdA5ID89S8yBt4ekfb9OyLu/eEGMv/PUXe550HuP1lHL32ygTQZrlK+nEKQH6ro
 3lib2vB6k0hmRk8c6dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX5RElaaxhAjS1
 yflFAC9TAQS3pAkULBrn113ZsLyuv0AaSt76Va0v835L8El2310E7fzs0QC8hi9uLTc5oqoQdhl
 FIJGx/MOtxoEOqk9v6ZIvrC29aBgerM=
X-Proofpoint-ORIG-GUID: gvKFwsqugC12sPTAlgUbBvgLquAr-SO4
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24b359 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ZQGgO5RXrHoI7YDIf3sA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: gvKFwsqugC12sPTAlgUbBvgLquAr-SO4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016

On the Glymur platform, the GIO (General I/O) interface communicates
with the SoCCP battery-management firmware and provides a set of TAD
(Time-Alarm-Device) registers for reading and writing RTC time. The
platform also includes registers for configuring an alarm timer and
initiating device boot-up into different power stages, such as:
charging only or fully powered-on system, based on the applied power
source (AC/DC). However, repurposing this alarm timer has very limited
value for an RTC driver because it does not expose an interrupt when
the timer expires.

Add an auxiliary RTC driver that corresponds to the auxiliary device
created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
by accessing to the TAD real-time register block through the regmap
interface exposed by the GIO device.

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/rtc/Kconfig        |  11 ++++
 drivers/rtc/Makefile       |   1 +
 drivers/rtc/rtc-qcom-gio.c | 144 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 156 insertions(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..3fc264a4ff45 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1863,6 +1863,17 @@ config RTC_DRV_PM8XXX
 	  To compile this driver as a module, choose M here: the
 	  module will be called rtc-pm8xxx.
 
+config RTC_DRV_QCOM_GIO
+	tristate "Qualcomm GIO RTC driver"
+	depends on QCOM_PMIC_GIO
+	help
+	  Say y here to support the real-time clock exposed in Qualcomm
+	  SoCCP battery management firmware through the GIO (General I/O)
+	  interface.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called rtc-qcom-gio.
+
 config RTC_DRV_TEGRA
 	tristate "NVIDIA Tegra Internal RTC driver"
 	depends on ARCH_TEGRA || COMPILE_TEST
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0fc2416..9cb76aac7897 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -142,6 +142,7 @@ obj-$(CONFIG_RTC_DRV_PM8XXX)	+= rtc-pm8xxx.o
 obj-$(CONFIG_RTC_DRV_POLARFIRE_SOC)	+= rtc-mpfs.o
 obj-$(CONFIG_RTC_DRV_PS3)	+= rtc-ps3.o
 obj-$(CONFIG_RTC_DRV_PXA)	+= rtc-pxa.o
+obj-$(CONFIG_RTC_DRV_QCOM_GIO)	+= rtc-qcom-gio.o
 obj-$(CONFIG_RTC_DRV_R7301)	+= rtc-r7301.o
 obj-$(CONFIG_RTC_DRV_R9701)	+= rtc-r9701.o
 obj-$(CONFIG_RTC_DRV_RPI)	+= rtc-raspberrypi.o
diff --git a/drivers/rtc/rtc-qcom-gio.c b/drivers/rtc/rtc-qcom-gio.c
new file mode 100644
index 000000000000..91326d0c64c2
--- /dev/null
+++ b/drivers/rtc/rtc-qcom-gio.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/rtc.h>
+#include <linux/soc/qcom/pmic_gio.h>
+#include <linux/soc/qcom/pmic_gio_regs.h>
+
+struct tad_rt {
+	u32 ymd;
+#define RT_YMD_DAY		GENMASK(31, 24)
+#define RT_YMD_MONTH		GENMASK(23, 16)
+#define RT_YMD_YEAR		GENMASK(15, 0)
+
+	u32 hms;
+#define RT_HMS_VALID		GENMASK(31, 24)
+#define RT_HMS_SEC		GENMASK(23, 16)
+#define RT_HMS_MINUTE		GENMASK(15, 8)
+#define RT_HMS_HOUR		GENMASK(7, 0)
+
+	u32 ms_tz;
+	u32 daylight;
+} __packed;
+
+static_assert(sizeof(struct tad_rt) == GIO_SVC_TAD_RT_SIZE);
+
+struct rtc_qcom_gio {
+	struct regmap *regmap;
+	struct rtc_device *rtc;
+};
+
+static int rtc_qcom_gio_read_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt;
+	int ret;
+
+	ret = regmap_bulk_read(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+			       sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+	if (ret)
+		return ret;
+
+	/*
+	 * VALID is set by the firmware once the RTC time has been programmed.
+	 * However, the firmware can be configured (via the
+	 * force-time-valid-flag-false devicetree property) to always report
+	 * VALID as cleared, as a workaround to make Windows resynchronize the
+	 * time after a BIOS to OS handover. A cleared VALID bit therefore does
+	 * not mean the time was never set or that the returned values are
+	 * wrong, so don't fail the read; only dump the registers for debugging.
+	 */
+	if (!FIELD_GET(RT_HMS_VALID, rt.hms))
+		dev_dbg(dev, "RTC registers: ymd=%#010x hms=%#010x\n", rt.ymd, rt.hms);
+
+	tm->tm_year = FIELD_GET(RT_YMD_YEAR, rt.ymd) - 1900;
+	tm->tm_mon = FIELD_GET(RT_YMD_MONTH, rt.ymd) - 1;
+	tm->tm_mday = FIELD_GET(RT_YMD_DAY, rt.ymd);
+	tm->tm_hour = FIELD_GET(RT_HMS_HOUR, rt.hms);
+	tm->tm_min = FIELD_GET(RT_HMS_MINUTE, rt.hms);
+	tm->tm_sec = FIELD_GET(RT_HMS_SEC, rt.hms);
+
+	return 0;
+}
+
+static int rtc_qcom_gio_set_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt = {};
+
+	/*
+	 * The firmware requires the whole TAD_RT block to be written in a
+	 * single transaction. Leave ms_tz and daylight zeroed, which
+	 * represents a UTC time without any daylight saving adjustment, as
+	 * the RTC time is always kept in UTC.
+	 */
+	rt.ymd = FIELD_PREP(RT_YMD_DAY, tm->tm_mday) |
+		 FIELD_PREP(RT_YMD_MONTH, tm->tm_mon + 1) |
+		 FIELD_PREP(RT_YMD_YEAR, tm->tm_year + 1900);
+
+	rt.hms = FIELD_PREP(RT_HMS_VALID, 1) |
+		 FIELD_PREP(RT_HMS_SEC, tm->tm_sec) |
+		 FIELD_PREP(RT_HMS_MINUTE, tm->tm_min) |
+		 FIELD_PREP(RT_HMS_HOUR, tm->tm_hour);
+
+	return regmap_bulk_write(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+				 sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+}
+
+static const struct rtc_class_ops rtc_qcom_gio_ops = {
+	.read_time = rtc_qcom_gio_read_time,
+	.set_time = rtc_qcom_gio_set_time,
+};
+
+static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct device *dev = &adev->dev;
+	struct rtc_qcom_gio *rtc;
+
+	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
+	if (!rtc)
+		return -ENOMEM;
+
+	rtc->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!rtc->regmap)
+		return -ENODEV;
+
+	dev_set_drvdata(dev, rtc);
+
+	rtc->rtc = devm_rtc_allocate_device(dev);
+	if (IS_ERR(rtc->rtc))
+		return PTR_ERR(rtc->rtc);
+
+	rtc->rtc->ops = &rtc_qcom_gio_ops;
+	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
+	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
+	clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);
+
+	return devm_rtc_register_device(rtc->rtc);
+}
+
+static const struct auxiliary_device_id rtc_qcom_gio_id_table[] = {
+	{ .name = "pmic_gio.rtc", },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, rtc_qcom_gio_id_table);
+
+static struct auxiliary_driver rtc_qcom_gio_driver = {
+	.name = "rtc_qcom_gio",
+	.probe = rtc_qcom_gio_probe,
+	.id_table = rtc_qcom_gio_id_table,
+};
+
+module_auxiliary_driver(rtc_qcom_gio_driver);
+
+MODULE_DESCRIPTION("Qualcomm GIO RTC driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0

