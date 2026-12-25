Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191130;
	b=EjTh+jiUoh4xfI/a3EW8ZVEZI13ZYA3bUiQrLd8Ky0L7a6wqvbddmF9IkP8ob5TDdApv
	 eNtZx0H0ZDH9p5A20QrFOJwexD0WkjNdsX2+TgiWDY8/6Iuc9yX+NYQiyrklHBlAkkt3w
	 FyXALmcYUw0StvnAKHqfln1Imj8TXkC9dmsGOMQQbBKqo3FI0CEhESg+M5FBrIC9y60UW
	 fStqlMi78kZbcrX/li00LAKSPvZ+EHpVB1nv7yJN0knqbx1m5RQtkY0Rt24wgn/LJj3a+
	 HfgjDj1IeHZSTyvoSs9BWCSSEQ2ywvCqYnmjQLByZ2LyY9n23srGo5sXWqz2UXJQ8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
	b=I1w6Vf6AEnoYmL8Lp7VX9IgTr/WzvMeYJS2n+CJLAfLB7jDXFy107m365BQPPPJz8dRa
	 /2r/GUV0Ki2cKwogEKb0yx9v+zvc5qItch80A/DiNYnUMOLs9U8bP5zaellU8omfiM/DA
	 mJF37QBsP4jMONpCqz4QTRxNb9HStEuj1NAivUpovnq81y8j8ltvRaREigPZk/q/fgjwS
	 j9Q6G9+IRrLL7MU6esQL6wLsoraQyS7lMPmkL2sesaaKGrqZZfvFyGok0QaL/FHKyqTvf
	 75kTjd+jTWxKis2ExY5kwFR3F7hejyVrAvlNqd/43qLISgFLgu0dZia7tGgz9o/TWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aUx9VjEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QcYFHG/4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C6606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907C6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aUx9VjEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QcYFHG/4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86Zfq2017268
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=; b=aUx9VjEzg95Qz59I
	n5fonwlePl3DAanE4MEek6Sauw+0UqRXEP2szr6X3qQpRnd434Gx8S2psguXzZWk
	2Zx1LUzMpqr9RHnphhWSJqqhZRJUgNqvHLI70/qdoxKHtVsjwTWgX/SpZsAnncqT
	jZkyB041nif57q38bckKiOzt1+4hbMeZFNY40w4UVOzYDWW70v1I1TWy7Dh4uawF
	gsH3jkL2P8MqOLH4WwO2Uq6tp93JJaY6bibIOL5OHur+n/qQbwhXFiBIWfAgd8i0
	bMlozDd9ZgNNQIcFqNPJCYxhUy0bignHxO0JwkMpA4SQ3N6gycywnEyXzgeQSQk+
	Yf6Cvg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992skuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so3569470eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191124; x=1798795924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=QcYFHG/4bJiGDlFVIZQy45bXwV3azakU5aooPC7dZTqq7bR17+56eFja954zc90EmN
         HZ4n6uigs46jQQymSEcFW37JPrfkIZeD3Jc4xX1dovGz+hgWGCm93fBgbFnFhTP0sUt9
         ppkTpPvzePdb7iUgD6L8kW/Jgj0uTQwgG25U+xdnzFc3ebF5zTehb4cGMtPOoWXLuZ63
         TqditB4Kou6248IF7vNIWDcrDCc2wN4GqYXT7BOYDKTS1fp0lSVJO99e3w5GPJjlsxUm
         iNjnZSyT7FSe8wUgPLvldTSsbeNsOhZLefaBnPKqDjpgpuRr5SxfxDyTCh8/ykcIZrC4
         4tDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191124; x=1798795924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=UF4GKQU/ARLN7suP1qkLi2jcrBT1do8DBtCHLm1veqZuLk+8olNtrIe64oxeGRQIOD
         Xyp08UkowA/B4Rz9W4po/FszT8vPwFIdHqr3VL+6S2ud6i/wKj1IYw9kkR0X9JmUGdB9
         A4hFTR9hRMSjDSo8RxB6VlKqeQOnrbktqoBiJe6rS6RpOZELpkuah8FKHWpgRDM4NxI2
         fp8R9fJvl1UfNp51eFOCg+0v0QRF39d71Fy5rDLXzsp4ClLlhRE0KwEmqPfIsZlNV026
         +foIYRSjp+RUyXfHz0ApAp0al8QMRbssOxUPTg9z4J+r2dT8gCf/rsJ92Fc3ssKoLhov
         pJ8A==
X-Forwarded-Encrypted: i=1; AL+hErEB9jVqXDvD3DA/453zdrtwVKQUEObASI577mTVi14sSTFHXYBdSXY3A08JcD8OHEpG5FL5fgP83GnFSFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUXpjnbj1YueG+mScUvkVowQGBaF5PZkw7+oD4qRXGm9k28by+
	BoukiUuC2rXPeBPo4d+EUvIEMxjwdWKRJSql/ATkVyk/vZNpr3tykQ980IJh/aR8+ETRDN92yPk
	5OrZLt7CtPXvFpcNti6UhhL6kKFa95B3vtXeFLQi1c3Txn+f34Zc1RNr68wODVsfitkg=
X-Gm-Gg: AZFdTZen/IRKTCIAyx60fbx9/mS5hv+IGSxxgZD7BFNkWdp93rgk3ENBXQw8TUSErgT
	nBk8VVas8TohzndICjkRQcajj/Mpgc9Awhar/FrdQiilirveph86CSZkxX3I4CGeDdgmXJjTfkn
	ZD6vzDD88LIZv6NAbaf94pLf64CDIJDFIBKNgifYyYlhZw7eLUCyRCs0I24Q1IfGZBQTk3IDrdV
	N+Sy7Tzac5+CdMoPLawKjaU/bBU4yhATeXVRZ8D/1GCNEsbYAzCfzmTS5Q/FFofuX4aS6ysH93H
	Ow8gKBalER1SDTttpBDydVn0blGzZfTcYGPsRAzkCcOrF+BKGc+IxC1+fdQJrYwBBIoWHXo5Qbb
	ECc5AGBK7UiDIb0s6bpOTzdt6jQ/e4Zf//hrRuP7zG6RfmtAZDRhd+AI8ds85Z80L7trtpsYp4o
	tgzKYWZZXhGZd8bfAUlUlZiPQQbg8b86aTMOm7
X-Received: by 2002:a05:693c:a798:10b0:38d:1c2:d937 with SMTP id 5a478bee46e88-38d01c2db4fmr9475620eec.27.1798191123540;
        Fri, 25 Dec 2026 01:32:03 -0800 (PST)
X-Received: by 2002:a05:693c:a798:10b0:38d:1c2:d937 with SMTP id 5a478bee46e88-38d01c2db4fmr9475610eec.27.1798191123004;
        Fri, 25 Dec 2026 01:32:03 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm56020039eec.4.2026.12.25.01.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:32:02 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:32:00 -0800
Subject: [PATCH v7 3/4] rtc: Add Qualcomm GIO RTC driver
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
Message-Id: <20261225-gio-framework-rtc-driver-2026-10-12-v7-3-732b31944ba9@oss.qualcomm.com>
References: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
In-Reply-To: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798191118; l=7185;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ZhmCyb9V8aHlDgZhutgzpYo13EOIXkEMig72sIqXCfo=;
 b=4odvo+nrSt0nDOVNXUGgig39r9HLJZudHrCGJ0GgVrSuxCH1bRRmLkP1NPk7OlLyTbanNDl8X
 11jiynUWUpIDR/Up7t1vt8BDHjXRNvkukMv8KnhVKyaw71gLGNvIDiW
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-ORIG-GUID: mSsOe1QDVV--AvYfUw1m_diuRPFktOJH
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e3814 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ZQGgO5RXrHoI7YDIf3sA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX1QSpzA+92i5X
 bIZGu5Or+j5LDrsmKN5Ec8g28YFyW3sR2q9Sxzqt+HoFB613ZnxDHE03zeZ/9y34eMenTDBzDAs
 gT0HnJoLUew4nRPfghOPReWXFqT4Nj8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfXzEsOyQYAi7b6
 hFtxMt76KVXCbYDlZdlfmf+PXpx6C9qYWiu2SOXWebbZyPuYHL9q5Ue7/1dN4Rr3sn+hEIrQnT+
 ZUFeUnv22IaUXJ5BTcFfxC92FujV/bYTYrbldNYMocHdRQKNlPpJeExrykE9854u8EQNyIm93Ek
 bbWrFzRCYok/41qakoyfYzByLhYmcwvaojHw+AI2ErKSjGx1wANpBsgHEFzhScoVWHy5AjQglig
 ka9s8DDVlFMGiIfe7o00G08lygxZx2Z0mEukUZypL5R7kg8uz7kLyrOAaPXkJYx0pzrTqwU0vdM
 lQypWvfuFe2aGRh2jNb0vWKBACFOggS9/GEFwa27TTISh5MD7GgOmmnLxjJcLHCpB87BXmEiW3g
 Dc5MjWNZ7Bym/L5RdSeRpApqMxkCw6CppEuVxCCI05NaC02NiXQA8nWirFcWWP5RGEC4gTTLbqm
 VAFyDK82GkgicVshy4Q==
X-Proofpoint-GUID: mSsOe1QDVV--AvYfUw1m_diuRPFktOJH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250037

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

