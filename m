Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221628;
	b=ucrJpSQU9qrO8vdo3rRdZygTq38DAmTwLlmip/RPGmCRct5rRZeArK+PPyaXk9QlTteZ
	 mVvbMo88tToYh04xG04Tc+y3SkyLBw6qKLuMXWnCADh/PlfqBuUw6qI6Sr+avPuxUC7yZ
	 aveUPON2TWUWUWGPobYrTIKWtx6vDlwREek4UFlr8OVTE6XM2q6ULkCMc0vC7uv3h5ctK
	 7Q14m7MDrKtcoz67Hog95HV5UmC6A7LZ4ygZ0EDVUbW6oMc12aTbByVq2NBElSEr6fSpp
	 ko6xSGtNLyLUNLgvOWw4yMI6Wlu8A1dTJYmbH6O+pTPPeX3zjXbK9e8JFlL1kvdzwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q5b1UbwBrIqiO9cTXlYyv2C5anzmLlQcXEYmpPpEubE=;
	b=07o9sd5GAd1UN1oJIahS3urQbD/kvrQLjI99Fao1mI3t1oWSun2mesGws4QxtJPqH8/y
	 PtLZHGVSas09QBVKYQoMEqVEbB0A0mQ11rGp3ThJmeVtuZXogWQ493DQY5dKOzgRW/Bi8
	 60v8gv9CieUABNdmRs9vkItMBzB7XG1Jxjv0szRw+EaFDRrIve5z++c0TK+7lcq4eKMUi
	 yOn7GeY09svmGDXezPXiDO6OAA3wu3DNUFfOI6VDEKjulG4Kn0klwsUkU5T6oVQXECfkv
	 zQ1rBcBvkOGU19rlWN/h/U3eDPRFbfuNTrpADUnUWe/LHlPe8/AWZPs+NxT+ELDstfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd6001A1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SaKRoZeh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACE4606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACE4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd6001A1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SaKRoZeh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3ewqf965397
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q5b1UbwBrIqiO9cTXlYyv2C5anzmLlQcXEYmpPpEubE=; b=kd6001A1c9z8Odtb
	B6gHcdmT0ibe9dg+eI3ORkYgWQpchqFOTlX5P2qGGWzZGThMr6sWHmpZ2Dz0leNI
	LRbPM5pBREyfMfYWjdV9ojauz+3bCmSSiPZQZZAOrMqx/dI/SptSL/uG/XDEbhIP
	ZP8pquTm9Y9b/1bnVw/Dl9YmNcflkWMvagU9HuPZmfIJIvk4ykoJVGuriPXj0552
	oCgj75dHTIHSYF9jzTHHnh/+dn2N6X6Tyjq8xjckFKr/yeCjqGurwpUHiPBXXZKh
	BIFb+zJVmIIPv1b3vd3Ti3SXTfHdh95QGjc4j1bDcXxdGmuAkJmey/gvYftPOWjH
	ZVK1Kg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvca7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so3617247eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797221626; x=1797826426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5b1UbwBrIqiO9cTXlYyv2C5anzmLlQcXEYmpPpEubE=;
        b=SaKRoZehhgkPAatNArDqzWD8xDPFpYDBVqfTZ/hqX5z/ErE7Et2y8D7j4XvyvHizjT
         pSHc4O14+Z2sF0oEIryDstFyY8pfFNeeDWRE0dNeWUxrjHKRftir7vVKKqwEhp/oxayp
         wH4CZ7ghJ5uirojwf28LWQYCHhzaf7aonRk7sljYFloszZb7ajDl06ADU9tdCAPvPEz1
         xqPvGA7I+r0trLZrDrcgIj3tQrd0c8FciEmbwyawsB9zj3dbb8eHptSFfxxAgeZwgB8I
         2/nFG2kcxoS1sirca5k5zRMN7LjOXB8xDIj0XsCe5QWDxHkRhWX8fZ0u2tB8auSRjFjx
         w1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221626; x=1797826426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5b1UbwBrIqiO9cTXlYyv2C5anzmLlQcXEYmpPpEubE=;
        b=WaStb+59X8Hd/5v4hjdJUgtKKzWFiaCYChJqTHwNcqeCeiOBmMZNKoE53ngNBHcrDj
         CWw4LxwT2p7WGStfXY0Bd83+wPBMtLdnTvUMx8IiUr8vgG9I/JJJf76osy0eT9pzZXu/
         ZDOzBt355UvAmTMkm7tkTVVJiuAVFD/2UVyhthsKSwm1ORIcMFJ6+iyW/ujhAuXoEN8J
         84aPejmCjnIGPaFpeLjq1LkazpeukRnFa4wrfW4Y71fIfMK5bhumekx1I1ugz1picZxN
         4aX5QnU8pmWxFwZHWBXyqO4ZKWuLAyODhh7b0ZeBL+fhAlsm9lbr5adhCmDd1nSFvI9h
         bsQQ==
X-Forwarded-Encrypted: i=1; AL+hErFeE7SMRazp0eaXbewZvlI2N4U+gOaW/ezY+5yFq2HriTq99dvW95AVkY8x2Q6/917R3ZEoqwK8GJDMB5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/immUHjviLyc5LSIMy2NWOAN4RfexdZHe6IDAVx+BbsWVn+WD
	22+Y5OIzc0UCk/JQLXdYVmYrhjmgoJAuKgZR0Cdg4xyaNOFgB0zNFTrCnfNzWkJFez2oDlFXDRW
	8XkaADY5UrZDaViES7h+/vqTKewRgcOCLO9EWb6WpvaATlXBKKmQZkkywW0TX6+mG8rw=
X-Gm-Gg: AZFdTZctfSfQyNnN4jLxKannTboLiW7JUx+ObDM+6fgUlJtoSBllEKB3zx++AU8vcDq
	9uRhs6e52+2RBWJj+WXNGgbgWYiMS9eoiZSML5m4kanulcGTDb8t0iksHtAV1Cdw1ka2x59HcFZ
	/KSrAPuLF22F5l3mSWpb3M2UjaXaaaEuQxlsCKP76rQ+XsHcBMxMZlD2Z/6WyuHyRWyQl4pwR89
	CzCQF8sj9umGhNFArFvdg7lyLGiQlH1lPrkdCLTAWF+oe4IqW+CdcuZ+gKstfXIxBtp3CGAgy3Z
	4GFBlJbS0t7J4dsjx+sWYP0PPkDL7aRmNDs8RTAWBIFtWWd8HIh7VjB3C6zcokqfc9nyqIdUlve
	P4H0nVTuze2BLUIs4qsjNXLeyQvwurVsapSHpLexTZ2a5VbnXxIshSzjBHr1D5E8gvRZ4RRTU0n
	lBgn/nIBy+vrttTYzqRnWWyhu7fA==
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5340196eec.6.1797221625612;
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5340184eec.6.1797221625039;
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm19741811c88.9.2026.12.13.20.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:13:44 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:13:36 -0800
Subject: [PATCH v4 3/4] rtc: Add Qualcomm GIO RTC driver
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
Message-Id: <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797221620; l=7060;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YdvC4AllEvJim7CE3ZnqwtSmQ47MOPxG7SMWmZTVxbw=;
 b=n2PZdllR9DmjcS9mjmnT7S46YAqJ4c56kYvvnHgNtq0hSRgC8xNB1RxdKsi9IzNe+jpikl1vU
 pTZLuha6tglApwO4P2RppLzDjfqsRsNI65Dc73DDm/XSg6lsAAvb+aG
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX3aNUWcfKNM5r
 5vMki8rzMElaw+rSruU5M4abBSUX4I73mdSwDJMMdgQ8uNFfTLybnKR47cBjDhpmCVrZY7duo1p
 MBaWfaJgAc0rNLKprYB2NcxQI393f3Y=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f6cfa cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ZQGgO5RXrHoI7YDIf3sA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: qhONqmfduroBzOxaPSMetZrpZws1tsMz
X-Proofpoint-GUID: qhONqmfduroBzOxaPSMetZrpZws1tsMz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX2HMPcoK9vwdy
 znte7AmUAwTN5m1TaVGkvMQHmApvTcV2zb904W2j98SpXzeX1aXjorHmsPNWXxdlAxKN1c58kBm
 8xqRdJGS4TT3cYlZKgkcM+iHIliGf7mHZI04s4h/NNBFqUCAfHo3aetrhaKLJkZnwWPMqiSnSI+
 7v8BxQbDL1nStd5bHn52pADHL/lpHKPiEGe2325EyiOeAZSPyCheP78cBtKwUfPGWR8VzxxRljA
 1D8NJxplDl7Il8Cq7SFISQxj217+i80pqr2rKyWoViNl2E51DQ5BCKwLkKmcnrs4obqcTJttM+r
 GZ4mfCZe3NZf7bGnvc7c9EEEjyrDh9/OWYBrpbqY0UvLKSTWzZT2kMRWr471wU4x/9R5btLPqRa
 2x0e9c9NPbCfw8uaEL6NqkKMKFOKfy0Pnfke5I8CdNslVPgyBN0Z7OiWu9tdofDMSWS+U5ko7nr
 98IZgPFIx1KPlMALkhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140016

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
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/rtc/Kconfig        |  11 ++++
 drivers/rtc/Makefile       |   1 +
 drivers/rtc/rtc-qcom-gio.c | 143 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 155 insertions(+)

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
index 000000000000..21102ad9f483
--- /dev/null
+++ b/drivers/rtc/rtc-qcom-gio.c
@@ -0,0 +1,143 @@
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

