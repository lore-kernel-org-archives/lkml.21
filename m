Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022772;
	b=YujbPMtltweBqALkiF5zfZf2AwPHACmEmrQX1q3bDX8kcluYE5ARLvuLR6temaqe01LC
	 /0xRSgZA5PCwBqmPxZYC3tZNXh/fn/ewrsCTujctyPZFG8tOfaxSZDvcd9V9XkvxqOnmA
	 s1M6v5rcpSoXFI65bZ3r2CxAWYwZjR1VD/slWkDjLJ9C03Mwla+QOiRRS7hg8OjDYmmp/
	 GYj10xOmgzsLA5APBtVK0LNxN73XTiCBrsEOye3uj1OxhC4yPy/7/orivFevuEFqqNKTn
	 DmOQfZT891LJAePXcQrOmKo9VyfnSk/2VGbmUu8bqwE6gNDyQeL3nA2cbrjRJ2Uj95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u7hVwe+r/HGX+UD5SVGXnQFEioLS6KccyQC9HU/kw5g=;
	b=Nbpb8O1ReKE7uLxnH41SCyC7IJ2qM+F4K1yitg+r+aqgrBl2sl3NbrDppNheTft99BYZ
	 raowsdiLLEfSNJzUO54IdBtnkyMuevzsh1b3mfZ8UzQyaReirkRqDKQLSErGu1eZpN7xg
	 pfnlTn0+Zs93qtUrKT48Mcpy1EUxBSdsMC5A2I7Qq6/WbXWU4UKun0h1Myj+GKIBtlNnU
	 5Mqs7+EXBuYTd+dXYfP62Hz9z8vh8oj1WxE7kpvqUXYrsfze0fXXgUprgCzUWb9QqyNSj
	 wt9buhpH9N0NfKpoaW8UMapdXnlDLgZ26gi8Rm04npHB8hZBv9Qpk8gxQIhBaiY7jkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmZ0FOxd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hihcpq6w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78348606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78348606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmZ0FOxd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hihcpq6w
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5H04B2040281
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u7hVwe+r/HGX+UD5SVGXnQFEioLS6KccyQC9HU/kw5g=; b=EmZ0FOxdxvI9u5oa
	Q/Mz0WLL6yo/73RUiKCwduSfvVjtm1iUH/T3JyF/Xcm5oAjiJTQpKrS/bxE5p7os
	qTf86y6FyjhhvgND6Cl3mWn3fBdCZMYH30SDqs1jIS2/o2jyBIGj02zG77IZ76ml
	etRS1dfzvxSbtRr43nwTDUf0YF1IjtR3nrmJjW1ZN8YvvoDxVcF7Y5uuO3WlWDNp
	YhtAgtKWHdNEHhxtW1QW4k44HJlOcYM7VElCikt6UJLX7L8j/mZBRE8XhG4fnEmG
	/PEzDpDv4XQ9df2gtIAWA3DdBg6g1f/xsS8UoN7xzYrwmpHXMGkr1ocYPji6AUvQ
	zpm4ww==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurddk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:49 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so3999649a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022769; x=1796627569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7hVwe+r/HGX+UD5SVGXnQFEioLS6KccyQC9HU/kw5g=;
        b=Hihcpq6wcFdE414fyB+EWv1JXonQTG+4kuGlHAvHlZdO2+cNR1iOKUe4nz+tWzVy3v
         miNsx3R+e2F37AREZCJ84kkKe9ArmBurdOqbYiMv+AZSHQqL+xJfQUU81RhojDW4+WAf
         sGkU6eTYlAzy25iJcCRLabEfYRidCrZs+9jNbK9ySdLCgs6LBRU85AASKQunhUHyi2Ge
         yEGQIPjhRFmT9M8TLP2hWfCjcg0pj2x3CTt3gs2AOFyFzVAZtozqZB+Qhsrl9WX1q4dz
         MsOx/knpXglvqDz5b2LikKMm80I2WE/6e5H0oPh0ZSL4sVUfkVjHEO6Sb/afBVwxQchc
         D6UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022769; x=1796627569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7hVwe+r/HGX+UD5SVGXnQFEioLS6KccyQC9HU/kw5g=;
        b=ahhYdyEfrHpNFt/7S3z7/ZqTr9RCQC/Xd0C1uPYz/qKzgGMOWFImmUgT8JsLFgbV8y
         Dh8MrweK7d3AlQRLCgfX4YncwrCy7hKi1U43bxhFd/HPLcS6f322TbY3nMZCeomU1qxN
         Iuj1fav0HCeFSqLTyIiXP0Nj5Gf5hI4KKkx8UiCzUhLNOLhjqAC0YUmQGGI+QXhqGPYb
         NYm/Jmo/KWtpsepiJSpv7MRA4pafq6RWXrxXor6BK+sV2h7F7YYy8EZoCjzvkQUO8/bf
         iIoVpaf9R52PcvhpWIa+ps0qIeKweslcUqOciVtEn5foBNFwJj2vYJYAR27wwu9IsZR1
         oA1g==
X-Gm-Message-State: APuU4Z/oxddEEZ8RGTKeMYmUF9piJH8nFJJF9ndeDk/NzIPX7zp9E76d
	A2/E10cumjI1O8x5P8g+NekXh3DuCLEJUWNJEp20ZU3ArrDyGODnIZ4SqqoyrxQQK/3RCtNPAdp
	k84MEpuYesOvVYAbLDLe3LkR/44SoHEATHpxbsVjABfFkj9QfOqsKQBqFGPVuNzOXD78=
X-Gm-Gg: AZFdTZel/DRltRle827OQhYmWsIMhhyPh+8U8T5rNy4jM8pe4/ZSggN078Tx3Bm0AqF
	OJTFmUYyxdp3f++F7wiL6bXjbHqvDZI4QUj25WbrtUnBCKKg9n9uwPD28F+FV+xrSfHo59If6fu
	C2ZiDJadfeZdksBpMr9fWeUPGbeiRKEnB/kEnbmpVxM83KvWZMo6UniPXS6BLsA8aJE4H0Lug+V
	2D0xkhOKPHj7aiqFdSlal5k5t4tKC83kOj2jBVhkZGhNZeVXuAJ4ztxZKv+AJKApgbPnA5+XYK7
	BB9N4Sc5RpzlCdwtuXjPqbWRg0KRQNp9NoOthTfyDOFLuc7o0yR3XTSDZoKh7D9clne4eyhaGfC
	sLwNGEil+4KEHtccO4Ov2U6eRXx1xON1I1+ofMNa2z9GriDm/CXNAJxd+u6gUA3Qvz+bWBURY37
	oatHj61836YV2livBX0GBKM4Ige1YXCv1ABbc=
X-Received: by 2002:a05:6a20:e593:b0:3cd:3e77:1dcd with SMTP id adf61e73a8af0-4014a271f38mr34975524637.1.1796022768799;
        Sun, 29 Nov 2026 23:12:48 -0800 (PST)
X-Received: by 2002:a05:6a20:e593:b0:3cd:3e77:1dcd with SMTP id adf61e73a8af0-4014a271f38mr34975493637.1.1796022768243;
        Sun, 29 Nov 2026 23:12:48 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:47 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:34 +0800
Subject: [PATCH v2 6/8] coresight: qcom: add QECP owned STM driver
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-6-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=22166;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=X0gdyClSNsAD+2FW0pZGBZ3JjLm0v+bDBXu+cBSTvq4=;
 b=hCbjZHUJUKV9LQDf5i5qpSjP7HghWVqS7d4oWUJReapqzWK/pJB7ygKgGsDvUoSsDCSXorrMD
 bpGlTmna7WYCLKXH7sBrvlBy0EobCdrk82v0wJmUONHO1QPOeNTWFod
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: TCdpjom9BJU_fqqYZIhfOZtXRLW1XrhT
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d21f1 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hWSllNC0E8almZlFYYIA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXzdPfM1VKFyCs
 YtNDoQQGDmuxXtqRlYg+ZcJDkl1aDYbkUjH6uuoeuVNvQLfTgYQcIY7vUuwpWqSPItVHlrF+5FD
 9KD8c7ewW1B7Qvs6i7i6HeEzsBGhxLqgvXuoQhFQwi96of2LA00mBELIDFk8LMHh3GY0qqw30RK
 hSFJPD+xKF+D6OxPLm6PvBTHMP9oscQNl4OJbB/vbWn24Yz5uwM+yJfbE7kEj8lPjsTGsjgwtvr
 4vo5UKzSnOK4z4mFXJnkWqeOHut2Z3sRE640HM7Rf0F4ej0N4dt485PQWs6iqTPsg4CJ5eS9Nfb
 FK5WDrxcGWBu71ngrHy2t3vo7jxIwi5QYz4Ju8isHEwU9jEGK0L6sI8L7l2XPVfk1JBzG5aW+AG
 9mCrW1gBL+W6KskYXmbD9UoUKaoWeZwEOVfKfXWBWgWTaRqqz7b9nj459B66d5A/MfEeWK1FHnB
 3Rq/zIhHE0YCsoQp+Hw==
X-Proofpoint-ORIG-GUID: TCdpjom9BJU_fqqYZIhfOZtXRLW1XrhT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXzSgdrTODKhiA
 RUS8laiTCEkBM5PmvvmmrSPWPWqXwDlFlCKB/CKKpSMv79m8BZpLEeIS5XwpBmDY3xhlMvv6d6Q
 4MliQvf8slPaXlINPnsY7fb+DcVA5hY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

On the Qualcomm Hawi and Maili SoCs, a CoreSight STM is owned by the
Qualcomm Embedded Co-Processor (QECP). Its control registers are not
accessible from the application processor; the QECP firmware enables
and disables the STM on request over the Qualcomm Debug Control
Protocol (QDCP). The stimulus ports remain accessible for writing trace
data.

Add a driver for this STM using the QDCP client library. Trace data is
written to the stimulus ports through the generic STM framework, once
the firmware has confirmed the STM is enabled, as the firmware owns its
clocks and power. The number of stimulus ports and the fundamental data
size are read from STMDEVID and STMSPFEAT2R through the firmware. The
firmware identifies the STM by the base address of its control register
region, which is not mapped.

If the firmware does not confirm a stop, the trace ID is kept allocated
on removal, so that no other source reuses an ID the firmware may still
apply.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/Kconfig                |  17 +
 drivers/hwtracing/coresight/Makefile               |   2 +
 .../hwtracing/coresight/coresight-qcom-qdcp-stm.c  | 614 +++++++++++++++++++++
 3 files changed, 633 insertions(+)

diff --git a/drivers/hwtracing/coresight/Kconfig b/drivers/hwtracing/coresight/Kconfig
index 6a4239ebb582..0f47b7da37f4 100644
--- a/drivers/hwtracing/coresight/Kconfig
+++ b/drivers/hwtracing/coresight/Kconfig
@@ -119,6 +119,23 @@ config ETM4X_IMPDEF_FEATURE
 	  ETM 4.x tracer module that can't reduce commit rate automatically.
 	  This avoids overflow between the ETM tracer module and the cpu core.
 
+config CORESIGHT_QCOM_QDCP_STM
+	tristate "Qualcomm QECP owned CoreSight STM driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on NET
+	select CORESIGHT_LINKS_AND_SINKS
+	select QCOM_QDCP
+	select STM
+	help
+	  This driver supports the CoreSight System Trace Macrocell (STM) owned
+	  by the Qualcomm Embedded Co-Processor (QECP) on some Qualcomm SoCs.
+	  Trace data is written to the STM stimulus ports directly, while the
+	  STM is enabled and disabled by the QECP firmware over the Qualcomm
+	  Debug Control Protocol (QDCP).
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called coresight-qcom-qdcp-stm.
+
 config CORESIGHT_STM
 	tristate "CoreSight System Trace Macrocell driver"
 	depends on (ARM && !(CPU_32v3 || CPU_32v4 || CPU_32v4T)) || ARM64
diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
index ab16d06783a5..d97e334fe1fc 100644
--- a/drivers/hwtracing/coresight/Makefile
+++ b/drivers/hwtracing/coresight/Makefile
@@ -23,6 +23,7 @@ condflags := \
 subdir-ccflags-y += $(condflags)
 
 CFLAGS_coresight-stm.o := -D__DISABLE_TRACE_MMIO__
+CFLAGS_coresight-qcom-qdcp-stm.o := -D__DISABLE_TRACE_MMIO__
 
 obj-$(CONFIG_CORESIGHT) += coresight.o
 coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
@@ -43,6 +44,7 @@ coresight-etm3x-y := coresight-etm3x-core.o coresight-etm-cp14.o \
 obj-$(CONFIG_CORESIGHT_SOURCE_ETM4X) += coresight-etm4x.o
 coresight-etm4x-y := coresight-etm4x-core.o coresight-etm4x-sysfs.o \
 			coresight-etm4x-cfg.o
+obj-$(CONFIG_CORESIGHT_QCOM_QDCP_STM) += coresight-qcom-qdcp-stm.o
 obj-$(CONFIG_CORESIGHT_STM) += coresight-stm.o
 obj-$(CONFIG_CORESIGHT_CPU_DEBUG) += coresight-cpu-debug.o
 obj-$(CONFIG_CORESIGHT_CATU) += coresight-catu.o
diff --git a/drivers/hwtracing/coresight/coresight-qcom-qdcp-stm.c b/drivers/hwtracing/coresight/coresight-qcom-qdcp-stm.c
new file mode 100644
index 000000000000..f8539bffb291
--- /dev/null
+++ b/drivers/hwtracing/coresight/coresight-qcom-qdcp-stm.c
@@ -0,0 +1,614 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Qualcomm QECP owned CoreSight STM driver. The STM control registers are
+ * owned by the QECP firmware, which enables and disables the STM over QDCP.
+ * The stimulus ports are written directly.
+ */
+
+#include <linux/bitmap.h>
+#include <linux/coresight.h>
+#include <linux/coresight-stm.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/log2.h>
+#include <linux/mm.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/perf_event.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/stm.h>
+#include <linux/string.h>
+
+#include "coresight-priv.h"
+#include <linux/soc/qcom/qdcp.h>
+#include "coresight-trace-id.h"
+
+#define QDCP_STM_BYTES_PER_CHANNEL	256
+#define QDCP_STM_SERVICE_TIMEOUT_MS	10000
+#define QDCP_STM_PKT_TYPE_DATA		0x98
+#define QDCP_STM_PKT_TYPE_FLAG		0xe8
+
+#define qdcp_stm_channel_addr(drvdata, channel) \
+	((drvdata)->stimulus_base + \
+	 ((channel) * QDCP_STM_BYTES_PER_CHANNEL))
+#define qdcp_stm_channel_off(type, options)	((type) & ~(options))
+
+/**
+ * struct qdcp_stm_match_data - SoC specific QECP STM description
+ * @svc:	QDCP service controlling the STM.
+ */
+struct qdcp_stm_match_data {
+	struct qdcp_service	svc;
+};
+
+/**
+ * struct qcom_qdcp_stm_drvdata - QDCP STM source data.
+ * @stm: generic STM interface handle.
+ * @csdev: CoreSight source device.
+ * @stimulus_base: mapped AP-visible STM stimulus aperture.
+ * @stimulus_phys: physical base of the STM stimulus aperture.
+ * @guaranteed: per-channel guaranteed/invariant delivery bitmap.
+ * @client: QDCP client used to control the STM.
+ * @source_id: firmware identifier of the STM, the base address of its
+ *	control registers.
+ * @lock: serializes the firmware requests and @fw_stop_failed.
+ * @fw_enabled: firmware confirmed the STM is enabled, so the stimulus ports
+ *	can be written.
+ * @traceid: CoreSight ATID assigned to this source.
+ * @fw_stop_failed: the last firmware stop was not confirmed, so firmware may
+ *	still be tagging trace with @traceid.
+ * @numsp: number of stimulus ports.
+ * @write_bytes: maximum naturally aligned stimulus write size.
+ * @port_mask: stimulus port enable mask sent to firmware. Like the STMSPER
+ *	register it mirrors, this is a 32-bit mask applied per 32-port group,
+ *	so enabling every bit covers all ports regardless of @numsp.
+ */
+struct qcom_qdcp_stm_drvdata {
+	struct stm_data		stm;
+	struct coresight_device	*csdev;
+	void __iomem		*stimulus_base;
+	phys_addr_t		stimulus_phys;
+	unsigned long		*guaranteed;
+	struct qdcp_client	*client;
+	u64			source_id;
+	/* Serializes the firmware requests and @fw_stop_failed */
+	struct mutex		lock;
+	bool			fw_enabled;
+	u8			traceid;
+	bool			fw_stop_failed;
+	u32			numsp;
+	u32			write_bytes;
+	u32			port_mask;
+};
+
+static bool qdcp_stm_addr_unaligned(const void *addr, u8 write_bytes)
+{
+	return (unsigned long)addr & (write_bytes - 1);
+}
+
+static void qdcp_stm_send(void __iomem *addr, const void *data,
+			  u32 size, u8 write_bytes)
+{
+	u8 payload[8];
+
+	if (qdcp_stm_addr_unaligned(data, write_bytes)) {
+		memcpy(payload, data, size);
+		data = payload;
+	}
+
+	switch (size) {
+#ifdef CONFIG_64BIT
+	case 8:
+		writeq_relaxed(*(u64 *)data, addr);
+		break;
+#endif
+	case 4:
+		writel_relaxed(*(u32 *)data, addr);
+		break;
+	case 2:
+		writew_relaxed(*(u16 *)data, addr);
+		break;
+	case 1:
+		writeb_relaxed(*(u8 *)data, addr);
+		break;
+	default:
+		break;
+	}
+}
+
+static ssize_t notrace qdcp_stm_packet(struct stm_data *stm_data,
+				       unsigned int master, unsigned int channel,
+				       unsigned int packet, unsigned int flags,
+				       unsigned int size,
+				       const unsigned char *payload)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+	void __iomem *channel_addr;
+	unsigned int stm_flags;
+
+	drvdata = container_of(stm_data, struct qcom_qdcp_stm_drvdata, stm);
+	/*
+	 * The firmware owns the STM clocks and power, only write to the
+	 * stimulus ports once it has confirmed the STM is enabled.
+	 */
+	if (!READ_ONCE(drvdata->fw_enabled))
+		return -EACCES;
+
+	if (channel >= drvdata->numsp)
+		return -EINVAL;
+
+	channel_addr = qdcp_stm_channel_addr(drvdata, channel);
+	stm_flags = flags & STP_PACKET_TIMESTAMPED ? STM_FLAG_TIMESTAMPED : 0;
+	stm_flags |= test_bit(channel, drvdata->guaranteed) ?
+		     STM_FLAG_GUARANTEED : 0;
+
+	switch (packet) {
+	case STP_PACKET_FLAG:
+		channel_addr += qdcp_stm_channel_off(QDCP_STM_PKT_TYPE_FLAG,
+							 stm_flags);
+		qdcp_stm_send(channel_addr, payload, 1, drvdata->write_bytes);
+		return 1;
+	case STP_PACKET_DATA:
+		if (!size)
+			return 0;
+		if (size > drvdata->write_bytes)
+			size = drvdata->write_bytes;
+		else
+			size = rounddown_pow_of_two(size);
+
+		stm_flags |= flags & STP_PACKET_MARKED ? STM_FLAG_MARKED : 0;
+		channel_addr += qdcp_stm_channel_off(QDCP_STM_PKT_TYPE_DATA,
+							 stm_flags);
+		qdcp_stm_send(channel_addr, payload, size, drvdata->write_bytes);
+		return size;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static phys_addr_t qdcp_stm_mmio_addr(struct stm_data *stm_data,
+				      unsigned int master, unsigned int channel,
+				      unsigned int nr_chans)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+	phys_addr_t addr;
+
+	drvdata = container_of(stm_data, struct qcom_qdcp_stm_drvdata, stm);
+	addr = drvdata->stimulus_phys +
+	       channel * QDCP_STM_BYTES_PER_CHANNEL;
+
+	if (offset_in_page(addr) ||
+	    offset_in_page(nr_chans * QDCP_STM_BYTES_PER_CHANNEL))
+		return 0;
+
+	return addr;
+}
+
+static int qdcp_stm_link(struct stm_data *stm_data, unsigned int master,
+			 unsigned int channel)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+
+	drvdata = container_of(stm_data, struct qcom_qdcp_stm_drvdata, stm);
+	if (!drvdata->csdev)
+		return -EINVAL;
+
+	return coresight_enable_sysfs(drvdata->csdev);
+}
+
+static void qdcp_stm_unlink(struct stm_data *stm_data, unsigned int master,
+			    unsigned int channel)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+
+	drvdata = container_of(stm_data, struct qcom_qdcp_stm_drvdata, stm);
+	if (drvdata->csdev)
+		coresight_disable_sysfs(drvdata->csdev);
+}
+
+static long qdcp_stm_set_options(struct stm_data *stm_data,
+				 unsigned int master, unsigned int channel,
+				 unsigned int nr_chans, unsigned long options)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+
+	drvdata = container_of(stm_data, struct qcom_qdcp_stm_drvdata, stm);
+	if (!coresight_get_mode(drvdata->csdev))
+		return -EINVAL;
+
+	if (channel >= drvdata->numsp)
+		return -EINVAL;
+
+	switch (options) {
+	case STM_OPTION_GUARANTEED:
+		set_bit(channel, drvdata->guaranteed);
+		break;
+	case STM_OPTION_INVARIANT:
+		clear_bit(channel, drvdata->guaranteed);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/*
+ * Stop the STM in the reverse order of qdcp_stm_enable(): disable the
+ * stimulus ports, the STM and clear its trace ID. Every step is attempted,
+ * the result tells whether the firmware confirmed the STM no longer uses
+ * the trace ID. Called with drvdata->lock held.
+ */
+static int qdcp_stm_fw_stop(struct qcom_qdcp_stm_drvdata *drvdata)
+{
+	int ret, err;
+
+	qdcp_stm_set_port_mask(drvdata->client, drvdata->source_id, 0);
+	ret = qdcp_source_disable(drvdata->client, QDCP_SOURCE_STM,
+				  drvdata->source_id);
+	err = qdcp_source_set_atid(drvdata->client, QDCP_SOURCE_STM,
+				   drvdata->source_id, 0);
+
+	return ret ?: err;
+}
+
+static int qdcp_stm_enable(struct coresight_device *csdev,
+			   struct perf_event *event, enum cs_mode mode,
+			   struct coresight_path *path)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+	int ret;
+
+	if (mode != CS_MODE_SYSFS)
+		return -EINVAL;
+
+	if (!coresight_take_mode(csdev, mode))
+		return -EBUSY;
+
+	drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	mutex_lock(&drvdata->lock);
+	ret = qdcp_source_set_atid(drvdata->client, QDCP_SOURCE_STM,
+				   drvdata->source_id, drvdata->traceid);
+	if (!ret)
+		ret = qdcp_stm_set_port_mask(drvdata->client,
+					     drvdata->source_id,
+					     drvdata->port_mask);
+	if (!ret)
+		ret = qdcp_source_enable(drvdata->client, QDCP_SOURCE_STM,
+					 drvdata->source_id);
+	if (ret) {
+		/*
+		 * A failed or timed out request may still have been executed
+		 * by firmware, make sure the STM is stopped.
+		 */
+		drvdata->fw_stop_failed = !!qdcp_stm_fw_stop(drvdata);
+	} else {
+		drvdata->fw_stop_failed = false;
+		WRITE_ONCE(drvdata->fw_enabled, true);
+	}
+	mutex_unlock(&drvdata->lock);
+
+	if (ret) {
+		coresight_set_mode(csdev, CS_MODE_DISABLED);
+		return ret;
+	}
+
+	dev_dbg(&csdev->dev, "QDCP STM tracing enabled\n");
+	return 0;
+}
+
+static void qdcp_stm_disable(struct coresight_device *csdev,
+			     struct perf_event *event)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+	int ret;
+
+	if (coresight_get_mode(csdev) != CS_MODE_SYSFS)
+		return;
+
+	drvdata = dev_get_drvdata(csdev->dev.parent);
+	WRITE_ONCE(drvdata->fw_enabled, false);
+
+	mutex_lock(&drvdata->lock);
+	ret = qdcp_stm_fw_stop(drvdata);
+	drvdata->fw_stop_failed = !!ret;
+	mutex_unlock(&drvdata->lock);
+
+	/*
+	 * The source disable operation cannot fail, the source is disabled
+	 * from the kernel point of view either way.
+	 */
+	coresight_set_mode(csdev, CS_MODE_DISABLED);
+	if (ret)
+		dev_warn(&csdev->dev,
+			 "firmware did not confirm QDCP STM disable: %d\n", ret);
+	else
+		dev_dbg(&csdev->dev, "QDCP STM tracing disabled\n");
+}
+
+static int qdcp_stm_trace_id(struct coresight_device *csdev,
+			     enum cs_mode mode, struct coresight_device *sink)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata;
+
+	drvdata = dev_get_drvdata(csdev->dev.parent);
+	return drvdata->traceid;
+}
+
+static const struct coresight_ops_source qdcp_stm_source_ops = {
+	.enable		= qdcp_stm_enable,
+	.disable	= qdcp_stm_disable,
+};
+
+static const struct coresight_ops qdcp_stm_cs_ops = {
+	.trace_id	= qdcp_stm_trace_id,
+	.source_ops	= &qdcp_stm_source_ops,
+};
+
+static ssize_t traceid_show(struct device *dev,
+			    struct device_attribute *attr, char *buf)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata = dev_get_drvdata(dev->parent);
+
+	return sysfs_emit(buf, "%#x\n", drvdata->traceid);
+}
+static DEVICE_ATTR_RO(traceid);
+
+static struct attribute *qdcp_stm_attrs[] = {
+	&dev_attr_traceid.attr,
+	NULL,
+};
+
+static const struct attribute_group qdcp_stm_group = {
+	.attrs = qdcp_stm_attrs,
+};
+
+static const struct attribute_group *qdcp_stm_groups[] = {
+	&qdcp_stm_group,
+	NULL,
+};
+
+/*
+ * The STM control registers are only accessible from the QECP, nothing may
+ * access them through csdev->access.
+ */
+static u64 qdcp_stm_access_read(u32 offset, bool relaxed, bool _64bit)
+{
+	WARN_ONCE(1, "QDCP STM register 0x%x is not accessible\n", offset);
+	return 0;
+}
+
+static void qdcp_stm_access_write(u64 val, u32 offset, bool relaxed,
+				  bool _64bit)
+{
+	WARN_ONCE(1, "QDCP STM register 0x%x is not accessible\n", offset);
+}
+
+static void qdcp_stm_init_stm_data(struct qcom_qdcp_stm_drvdata *drvdata,
+				   const char *name)
+{
+	struct stm_data *stm = &drvdata->stm;
+
+	stm->name = name;
+	stm->sw_start = 1;
+	stm->sw_end = 1;
+	stm->hw_override = true;
+	stm->sw_nchannels = drvdata->numsp;
+	stm->sw_mmiosz = QDCP_STM_BYTES_PER_CHANNEL;
+	stm->packet = qdcp_stm_packet;
+	stm->mmio_addr = qdcp_stm_mmio_addr;
+	stm->link = qdcp_stm_link;
+	stm->unlink = qdcp_stm_unlink;
+	stm->set_options = qdcp_stm_set_options;
+}
+
+static int qdcp_stm_probe(struct platform_device *pdev)
+{
+	const struct qdcp_stm_match_data *data;
+	struct qcom_qdcp_stm_drvdata *drvdata;
+	struct coresight_platform_data *pdata;
+	struct coresight_desc desc = { 0 };
+	struct device *dev = &pdev->dev;
+	struct resource *ctrl, *res;
+	u32 devid, spfeat2r;
+	const char *name;
+	u32 numsp;
+	int trace_id;
+	int ret;
+
+	data = device_get_match_data(dev);
+	if (!data)
+		return -EINVAL;
+
+	/*
+	 * The firmware identifies the STM by the base address of its control
+	 * registers. They are only accessible from the QECP, so the region is
+	 * not mapped.
+	 */
+	ctrl = platform_get_resource_byname(pdev, IORESOURCE_MEM, "stm-base");
+	if (!ctrl)
+		return dev_err_probe(dev, -EINVAL, "missing STM control region\n");
+
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM,
+					   "stm-stimulus-base");
+	if (!res)
+		return dev_err_probe(dev, -EINVAL, "missing stimulus port region\n");
+
+	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
+	if (!drvdata)
+		return -ENOMEM;
+
+	platform_set_drvdata(pdev, drvdata);
+
+	/*
+	 * Get the client first, so that it is released last and can still be
+	 * used from qdcp_stm_remove().
+	 */
+	drvdata->client = devm_qdcp_client_get(dev, &data->svc);
+	if (IS_ERR(drvdata->client))
+		return dev_err_probe(dev, PTR_ERR(drvdata->client),
+				     "failed to create QDCP client\n");
+	drvdata->source_id = ctrl->start;
+
+	drvdata->stimulus_base = devm_ioremap_resource(dev, res);
+	if (IS_ERR(drvdata->stimulus_base))
+		return PTR_ERR(drvdata->stimulus_base);
+	drvdata->stimulus_phys = res->start;
+
+	/* The STM configuration is read from its registers through firmware */
+	ret = qdcp_client_wait_for_service(drvdata->client,
+					   QDCP_STM_SERVICE_TIMEOUT_MS);
+	if (ret)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "QDCP service not available\n");
+
+	ret = qdcp_stm_get_param(drvdata->client, drvdata->source_id,
+				 QDCP_STM_PARAM_DEVID, &devid);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read QDCP STM DEVID\n");
+
+	ret = qdcp_stm_get_param(drvdata->client, drvdata->source_id,
+				 QDCP_STM_PARAM_SPFEAT2R, &spfeat2r);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to read QDCP STM SPFEAT2R\n");
+
+	/* NUMSP is 17 bits wide, 0 means 32 stimulus ports */
+	numsp = devid & GENMASK(16, 0);
+	if (!numsp)
+		numsp = 32;
+	if ((u64)numsp * QDCP_STM_BYTES_PER_CHANNEL > resource_size(res))
+		return dev_err_probe(dev, -EINVAL,
+				     "%u stimulus ports do not fit in %pR\n",
+				     numsp, res);
+
+	drvdata->numsp = numsp;
+	/* SPFEAT2R[15:12] is the fundamental data size, 0 for 32 bits */
+	drvdata->write_bytes = IS_ENABLED(CONFIG_64BIT) &&
+			       BMVAL(spfeat2r, 12, 15) ? 8 : 4;
+	/*
+	 * STMSPER-style mask: enable all ports in every 32-port group. The
+	 * firmware applies it to whichever group is active, so this covers
+	 * all ports irrespective of numsp.
+	 */
+	drvdata->port_mask = U32_MAX;
+	drvdata->guaranteed = devm_bitmap_zalloc(dev, numsp, GFP_KERNEL);
+	if (!drvdata->guaranteed)
+		return -ENOMEM;
+
+	ret = devm_mutex_init(dev, &drvdata->lock);
+	if (ret)
+		return ret;
+
+	name = coresight_alloc_device_name("qdcp_stm", dev);
+	if (!name)
+		return -ENOMEM;
+
+	trace_id = coresight_trace_id_get_system_id();
+	if (trace_id < 0)
+		return trace_id;
+	drvdata->traceid = trace_id;
+
+	pdata = coresight_get_platform_data(dev);
+	if (IS_ERR(pdata)) {
+		ret = PTR_ERR(pdata);
+		goto err_trace_id_put;
+	}
+	dev->platform_data = pdata;
+
+	desc.name = name;
+	desc.type = CORESIGHT_DEV_TYPE_SOURCE;
+	desc.subtype.source_subtype = CORESIGHT_DEV_SUBTYPE_SOURCE_SOFTWARE;
+	desc.ops = &qdcp_stm_cs_ops;
+	desc.pdata = pdata;
+	desc.dev = dev;
+	desc.groups = qdcp_stm_groups;
+	desc.access.read = qdcp_stm_access_read;
+	desc.access.write = qdcp_stm_access_write;
+	drvdata->csdev = coresight_register(&desc);
+	if (IS_ERR(drvdata->csdev)) {
+		ret = PTR_ERR(drvdata->csdev);
+		goto err_trace_id_put;
+	}
+
+	/*
+	 * The STM callbacks use drvdata->csdev and drvdata->traceid and are
+	 * reachable as soon as the STM device is registered.
+	 */
+	qdcp_stm_init_stm_data(drvdata, name);
+	ret = stm_register_device(dev, &drvdata->stm, THIS_MODULE);
+	if (ret) {
+		dev_err(dev, "failed to register STM: %d\n", ret);
+		goto err_coresight_unregister;
+	}
+
+	return 0;
+
+err_coresight_unregister:
+	coresight_unregister(drvdata->csdev);
+err_trace_id_put:
+	coresight_trace_id_put_system_id(drvdata->traceid);
+	return ret;
+}
+
+static void qdcp_stm_remove(struct platform_device *pdev)
+{
+	struct qcom_qdcp_stm_drvdata *drvdata = platform_get_drvdata(pdev);
+
+	/*
+	 * An enabled trace path and an open STM device both hold a reference
+	 * on this module, and unbinding through sysfs is not allowed, so the
+	 * STM is already disabled here.
+	 */
+	WARN_ON_ONCE(coresight_get_mode(drvdata->csdev) != CS_MODE_DISABLED);
+
+	stm_unregister_device(&drvdata->stm);
+	coresight_unregister(drvdata->csdev);
+
+	/*
+	 * If the last stop was not confirmed, the firmware may still tag
+	 * trace with this ID. Keep it allocated rather than let another
+	 * source reuse it.
+	 */
+	if (drvdata->fw_stop_failed)
+		dev_warn(&pdev->dev,
+			 "QDCP STM not confirmed stopped, leaking trace ID %u\n",
+			 drvdata->traceid);
+	else
+		coresight_trace_id_put_system_id(drvdata->traceid);
+}
+
+static const struct qdcp_stm_match_data hawi_qdcp_stm_data = {
+	.svc = {
+		.service_id	= 0x453,
+		.version	= 1,
+		.instance_id	= 32,
+	},
+};
+
+static const struct of_device_id qdcp_stm_match[] = {
+	{ .compatible = "qcom,hawi-qecp-stm", .data = &hawi_qdcp_stm_data },
+	{}
+};
+MODULE_DEVICE_TABLE(of, qdcp_stm_match);
+
+static struct platform_driver qdcp_stm_driver = {
+	.probe = qdcp_stm_probe,
+	.remove = qdcp_stm_remove,
+	.driver = {
+		.name = "coresight-qcom-qdcp-stm",
+		.of_match_table = qdcp_stm_match,
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(qdcp_stm_driver);
+
+MODULE_DESCRIPTION("Qualcomm QDCP CoreSight STM source driver");
+MODULE_AUTHOR("Jie Gan <jie.gan@oss.qualcomm.com>");
+MODULE_LICENSE("GPL");

-- 
2.34.1

