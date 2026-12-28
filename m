Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450359;
	b=vohtC8rWz5yYTs1K8DFCGtpbv/rF5WcXT6a6uqw4TQ1PdVJ7Vg3q/IwBKtELZ7wdons8
	 V5Moo4NSR8kPJo4e9Nhly5SvfMQxZHzobQWj46sZa/7N+/+8pd19vWyC81jEON2dYsI2G
	 ah/ed0VEsmWDJRLpVwMOuGnCgFHHzXPkn1+iyCGxUxR/DmHXqcLZLr1bzto7Q0fpxlOpJ
	 Ph462ANDQozpRh6Q/XlA0ff5wa2Hd7tWsK7QfzykHuqjflC39jc0FDC9KZ4B94y88ZSFZ
	 sHMZb+/iH1BTWnFH0Kl4CxNlzxulLlhnGwexOvcfQ8ZWNckztBe1h8ahnpF3cPTmJmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
	b=Fsx6SIZ6ej7vZqFhXr/kXtOnpWkVzQjsdewsVaN8CUgPsPha7/D22ViiMghcMmdcBgaK
	 c434fTn9yARd0Slsl9OHooyHjjzFVWf/6BMNuksObEZnnR3ZYOzAKtJm77Y4oO7T2nqp1
	 H31pC1t/m9bks/gtcleL7QvzpiUFNkvJ0bGN9g9E4V8jP1JqCtTfiuu6de5jr2gmyzePV
	 E6B67YtugkyFKBVZkHkFlqeVeeeFBN/Umr1jMMWXaYJWNamE+TyXpthNaQbK/LVjLpq/B
	 Z0N+glJC6PP9DORVt6/AaFpV5ZLDurcKdMb+rU+MOnX410sUCCjFO/iGOy/IKSR59VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="on/DMvvk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnpDAm1F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF70606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF70606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=on/DMvvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnpDAm1F
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIqS2618363
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=; b=on/DMvvkt2ULw2oW
	n++OdM5pFSLJS5iILWdgMsesaNBYieTVIXJ4uKd/ZiZp8Q/lc/3FROoOv+oZeRmM
	SYkl8rCe7S7kFi1YQotNgYcUdW7GmcjpSbvBP5Fzr679kAs7m6ruAZqI5Qs4XmqM
	QW/44gz7alsU3HKLAuxtaSWlBtJ/uZovsGUfdlEd58ttK3Lzb97qv4koQlcyi0fT
	hXjpaJMnwAwVjPd3ATETCIRuxRqFOustkryAtruVVqKG/BMMk0ypue5lwffWs+fq
	lAYPD1gslmBZA7UdewM2iukjcUaNpHIetpLaLOnP08fSsONdXmSeYULHE8olKF5U
	ileKIQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vp4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso44856065ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450357; x=1799055157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
        b=RnpDAm1FQXPVeDnVIjOxCS+JjF/TqWeEB2tJXgBSy9pkXqwsfKheP+dM17IHHEJZta
         M49wzbvwlKYvLD66uiLCHHohbQLl7YDWWesH4BBDMJuLaZxGjPRnoAV0aI/NHprfi/ts
         9XLszC/5HXuq8c02qzYO5t2r/YujIPBELjjX5zaYeO9BZo+KPanfGgPowyp9ityIsHo5
         1UL0Vu1I3It7f2+I5KOlC6YQ5wt83rYFpLvfukvxXnoVFxAE6iPVME6SZ3ypl/Vn98mK
         xk4JrTp+Hb9kc9U7Jgti5GHgo5xvPkAP3K9JvqPm4uMwEMTCjjQu83CInG2k2tlOQerI
         hCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450357; x=1799055157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2DaRI/nggX1cwlWkuKBcoU9/lkJwcEhRIFwz0C4hF4=;
        b=JBkMpsV+fejvsyHUWABD2xdT8G20Ep6GO7GD8RD/T3CN1BzfqWhDmQhCNL+KBJjSxd
         c1Nr8D/QvNW3sFd5ui1IYTNpJg1vSnpiHrtt/SIH1oFjl/jOB/SkUayHQ+P3O/rFgD1P
         P3LSxs63/ZP/zPtDr7LE4NamN9mvuIPLNEsxEKYmzhcjLEeK5sTfu8ler7H0AcLsDims
         QWBgU2m0NOTXaQsHsz98xvmF2ir7+na7+lAXeAFgl6gazqZHKNeQNUHmhcf9G5vnCUa8
         FeXIII+E88jt6BmscAMb6NJXlk+7GgFIU0oOJjTIiriqS1xpUW2Zkc6gY/6JRhudmVrK
         J74g==
X-Forwarded-Encrypted: i=1; AL+hErEb3+lKyT5G5MfBRle3bRBsHpErXQTr+Ofho3E6dv/Eu96P2OKgqCVyTq5m/cmDiMr3i11ch8hFbN4zDOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH39HErlkYrSMmTD096jbM+69dWGFmqf/3g4NeT8X2vyKFdYsaE
	hRvdpl4sGFeGmomQTelo8iujZL6VdJcdwcd98XJ6mQ141G0IR29fsASYsNDRgBzzHFQhfs/USjD
	uY3Rk4QVyyRGmAm0o/EAOo4gxsmpeTDY42XC0rpQ0lhLmuhCPgpXwkWJ6CVfT7HMmaKY=
X-Gm-Gg: AZFdTZcqF+lQ0+vyhvp6R8mOuE1SYUPPm9DGnF6fhLi5QxBEdmuVy97cVPS8w4nNz5c
	WVm3e77+0rs2L3l8wJSAFvf1rGwM/ISg0fWSYQTFQwB0ukrF1ywB6XMWkg314pn4zwRmU6g7/Lc
	s6cTDmSYrmRm26QnrZoF2g8falmBkgcImPxjoELU3TRyLy9gU1HhlPOFPIaWxCHwIt3MvIUC/Uu
	y3EiUjjvL0Ko+Ihf/hpT0F6+0PwWADOyOxCbtOLScIdBGxz01/glo0NmqA5hRe9+yoDRxDRMOxL
	7Oim+adMerX+POqhHQLwEl4ihQ1xtHUT4LOgWhY3r0S63LEdEQ3ppfSMUGiB4JjUAYvTHMpIExK
	G0mkOAar9shEawzkiR5K8scPX3erLuiN53wvn0bwbHr1LdAoULxKpdrsio+w3wWieMC6wzO7pj0
	9LYqmUdy6uKCBvMmN2g6fp
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr144959935ad.19.1798450356368;
        Mon, 28 Dec 2026 01:32:36 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:5d3d:4398 with SMTP id d9443c01a7336-2f77237ab48mr144959795ad.19.1798450355717;
        Mon, 28 Dec 2026 01:32:35 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:34 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:02:17 +0530
Subject: [PATCH v7 2/2] i2c: qcom-target: Add driver for Qualcomm I2C
 target controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-i2c-qcom-slave-v7-2-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
In-Reply-To: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=28790;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=pHJzF7gPoBX5og/R3ZH0wU4c2dQFeBVYIXRY7odz7pQ=;
 b=QIuJelGHHvauT3WoZGWy2xoePnLxCCSxOnLgrBFqBRvSomFWVhhx4xNTnU1tN+H7KRBbbWFlB
 jKB8rdx05QZDN9zS9mycj3d/z7adfKewufdOVFFqGAVYONMtPOYuFl/
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b322cb5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PQM2bLR20XjaRQUJH38A:9
 a=ANvjpTWec9JeJY7J:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX1R0ILx0oAKMH
 oIMfWBvMRXZ24UMJbNPGlQkOdftVPWCprOFNiC5UFEpunQajiyeHLFRv3nnT4h9ncdMy8+LpHTg
 /2h99zRY2QZgf09287CQQa/57LPCs1HWdvWu1DiKqH34b+ErhSSuOXlDuQNk8wTjhQ5aUvzxrZU
 8W7+bmfCbMMlw97u7H8Ovsx1SBsi9b1kylxN89U79H/3uDnUCmgmUkkwuZlhHpsW1HMiYIk+HXF
 pAc/E5BWanndsqLk/7eclhqPr9tihz6MmSLDLDeTDap34w7kOLdxbcIMsPm1GId7eIfs/khOToE
 tKeD4IWtHM4BpU12bj4APNXGQMSTTrCtBn/TWI8vRNTU56/BxJzo7EsEU3w4YfJ8ocm2XdVh3Bt
 MdDTlWJuxs+RI+9SdDhKbHRzYTLto0p0w72kiiAAOdezXBnPrPWjTSY/8Ldk9q30J3jYf6PeUMF
 JRrC96+jSqB8q/AX9sw==
X-Proofpoint-GUID: ZxrBCbK4zbf1Jse78bcufhPyh01t7Sab
X-Proofpoint-ORIG-GUID: ZxrBCbK4zbf1Jse78bcufhPyh01t7Sab
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX/BmeI4rCXp1P
 eSnkcPHkdcCWukYloACjMi97r4SbRq+yEB4E2aWNDguzqz7YO0uOSaXrSelmovorl3FbBZ8f00z
 4RE1lSZ4eTL9bv7MZ553skSI5fNlyqo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. The existing
Qualcomm I2C controller drivers, GENI and QUP, are master-only and
cannot serve systems where the SoC must respond as an I2C target on
the bus.

Register the controller with the Linux I2C slave framework through
i2c_algorithm.reg_slave and i2c_algorithm.unreg_slave. This allows
standard slave backends, such as slave-24c02, to be attached at
runtime through i2c_slave_register().

Handle IRQ events for RX FIFO service, clock stretching during read
and write phases, STOP and repeated-start conditions, and error
recovery through a software reset.

Enable the required AHB and XO clocks and vote for interconnect
bandwidth. Restore the hardware state across system suspend and
resume using regular system-sleep PM callbacks.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS                          |   9 +
 drivers/i2c/busses/Kconfig           |  15 +
 drivers/i2c/busses/Makefile          |   1 +
 drivers/i2c/busses/i2c-qcom-target.c | 782 +++++++++++++++++++++++++++++++++++
 4 files changed, 807 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..e688a1a38860 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23559,6 +23559,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i2c/qcom,i2c-geni-qcom.yaml
 F:	drivers/i2c/busses/i2c-qcom-geni.c
 
+QUALCOMM I2C TARGET CONTROLLER DRIVER
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+M:	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+L:	linux-i2c@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
+F:	drivers/i2c/busses/i2c-qcom-target.c
+
 QUALCOMM I2C CCI DRIVER
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
 M:	Robert Foss <rfoss@kernel.org>
diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
index 8e54f24bb06d..8ff6b65e1ce8 100644
--- a/drivers/i2c/busses/Kconfig
+++ b/drivers/i2c/busses/Kconfig
@@ -1094,6 +1094,21 @@ config I2C_QCOM_GENI
 	  This driver can also be built as a module.  If so, the module
 	  will be called i2c-qcom-geni.
 
+config I2C_QCOM_TARGET
+	tristate "Qualcomm I2C target controller"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on COMMON_CLK
+	depends on INTERCONNECT
+	select I2C_SLAVE
+	help
+	  This driver supports I2C target mode on Qualcomm Technologies
+	  SoCs. If you say yes to this option, support will be included
+	  for the built-in I2C target controller on QDU1000 and other
+	  compatible Qualcomm SoCs.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called i2c-qcom-target.
+
 config I2C_QUP
 	tristate "Qualcomm QUP based I2C controller"
 	depends on ARCH_QCOM || COMPILE_TEST
diff --git a/drivers/i2c/busses/Makefile b/drivers/i2c/busses/Makefile
index f19df25eb9e2..8811a96c7900 100644
--- a/drivers/i2c/busses/Makefile
+++ b/drivers/i2c/busses/Makefile
@@ -103,6 +103,7 @@ obj-$(CONFIG_I2C_PXA)		+= i2c-pxa.o
 obj-$(CONFIG_I2C_PXA_PCI)	+= i2c-pxa-pci.o
 obj-$(CONFIG_I2C_QCOM_CCI)	+= i2c-qcom-cci.o
 obj-$(CONFIG_I2C_QCOM_GENI)	+= i2c-qcom-geni.o
+obj-$(CONFIG_I2C_QCOM_TARGET)	+= i2c-qcom-target.o
 obj-$(CONFIG_I2C_QUP)		+= i2c-qup.o
 obj-$(CONFIG_I2C_RIIC)		+= i2c-riic.o
 obj-$(CONFIG_I2C_RK3X)		+= i2c-rk3x.o
diff --git a/drivers/i2c/busses/i2c-qcom-target.c b/drivers/i2c/busses/i2c-qcom-target.c
new file mode 100644
index 000000000000..f9c3b7351bfe
--- /dev/null
+++ b/drivers/i2c/busses/i2c-qcom-target.c
@@ -0,0 +1,782 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
+#include <linux/interconnect.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pinctrl/consumer.h>
+#include <linux/platform_device.h>
+
+/* Register offsets */
+#define I2C_S_DEVICE_ADDR			0x00
+#define I2C_S_IRQ_STATUS			0x08
+#define I2C_S_IRQ_CLR				0x0C
+#define I2C_S_IRQ_EN				0x10
+#define I2C_S_CONFIG				0x18
+#define I2C_S_CONTROL				0x1C
+#define I2C_S_FIFOS_STATUS			0x20
+#define I2C_S_TX_FIFO				0x24
+#define I2C_S_RX_FIFO				0x28
+#define I2C_S_DEBUG_REG1			0x3C
+#define I2C_S_DEBUG_REG2			0x40
+#define I2C_S_SW_RESET_REG			0x4C
+#define I2C_S_CLK_LOW_TIMEOUT			0x50
+#define I2C_S_CLK_RELEASE_DELAY_CNT_VAL	0x54
+#define I2C_S_SDA_HOLD_CNT_VAL			0x58
+
+/* I2C_S_CONFIG register fields */
+#define I2C_S_CORE_EN				BIT(0)
+
+/* I2C_S_CONTROL register fields */
+#define CLEAR_RX_FIFO				BIT(0)
+#define CLEAR_TX_FIFO				BIT(1)
+#define NACK					BIT(2)
+#define ACK_RESUME				BIT(3)
+
+/* I2C_S_SW_RESET_REG register fields */
+#define SW_RESET				BIT(0)
+
+/* I2C_S_FIFOS_STATUS register fields */
+#define RX_FIFO_COUNT_MASK			GENMASK(31, 16)
+
+/* Interconnect bandwidth vote in kilobytes per second */
+#define APPS_PROC_TO_I2C_TARGET_VOTE		Bps_to_icc(1190000)
+
+/**
+ * enum qcom_i2c_target_irq - IRQ bit positions in I2C_S_IRQ_STATUS
+ * @STOP_DETECTED:	I2C stop condition detected on the bus
+ * @RX_FIFO_FULL:	receive FIFO has reached capacity
+ * @TX_FIFO_EMPTY:	transmit FIFO is empty
+ * @RX_DATA_AVAIL:	receive data is available in the RX FIFO
+ * @CLOCK_LOW_TIMEOUT:	SCL held low longer than the configured timeout
+ * @STRCH_WR:		clock stretching during a write (Rx) phase
+ * @STRCH_RD:		clock stretching during a read (Tx) phase
+ * @GCA_DETECTED:	general call address detected (not used)
+ * @ERR_CONDITION:	unexpected start or stop bit detected (error)
+ * @RESTART_DETECTED:	repeated start condition detected
+ */
+enum qcom_i2c_target_irq {
+	STOP_DETECTED,
+	RX_FIFO_FULL,
+	TX_FIFO_EMPTY,
+	RX_DATA_AVAIL,
+	CLOCK_LOW_TIMEOUT,
+	STRCH_WR,
+	STRCH_RD,
+	GCA_DETECTED,
+	ERR_CONDITION,
+	RESTART_DETECTED,
+};
+
+/*
+ * TX_FIFO_EMPTY is excluded: this driver fills the TX FIFO one byte at a
+ * time in response to STRCH_RD (clock-stretch during read phase), so
+ * TX_FIFO_EMPTY adds no value and would double the interrupt rate.
+ * GCA (general call address) is unsupported.
+ */
+#define QCOM_I2C_TARGET_IRQ_MASK	GENMASK(RESTART_DETECTED, STOP_DETECTED)
+#define QCOM_I2C_TARGET_ALL_IRQ	(QCOM_I2C_TARGET_IRQ_MASK \
+				 & ~(BIT(GCA_DETECTED) | BIT(TX_FIFO_EMPTY)))
+
+/* Bit indices for the status bitmask, used with set_bit/test_bit/clear_bit */
+enum qcom_i2c_target_status {
+	READ_IN_PROGRESS,
+	WRITE_IN_PROGRESS,
+	WRITE_NACK,
+};
+
+/**
+ * struct qcom_i2c_target - Qualcomm I2C target controller private data
+ * @dev:		driver model device node
+ * @base:		base address of HW registers
+ * @adapter:		I2C adapter (target mode)
+ * @ahb_clk:		AHB bus clock
+ * @xo_clk:		XO reference clock
+ * @icc_path:		interconnect bandwidth path
+ * @lock:		serializes PM, target registration, and removal state
+ * @suspended:		controller resources are unavailable
+ * @target:		currently registered target backend client; written only
+ *			under @lock with the IRQ disabled so the ISR sees a stable
+ *			pointer for its entire execution
+ * @status:		bitmask of enum qcom_i2c_target_status flags; must be
+ *			unsigned long for set_bit/test_bit/clear_bit; accessed
+ *			only from the ISR and from reg_target()/unreg_target()
+ *			under disable_irq(), so no additional lock is needed
+ * @irq:		interrupt line number
+ */
+struct qcom_i2c_target {
+	struct device		*dev;
+	void __iomem		*base;
+	struct i2c_adapter	adapter;
+	struct clk		*ahb_clk;
+	struct clk		*xo_clk;
+	struct icc_path		*icc_path;
+	struct mutex		lock;
+	bool			suspended;
+	struct i2c_client	*target;
+	unsigned long		status;
+	int			irq;
+};
+
+static void qcom_i2c_target_dump_regs(struct qcom_i2c_target *target)
+{
+	dev_dbg(target->dev, "I2C_S_DEVICE_ADDR:               0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEVICE_ADDR));
+	dev_dbg(target->dev, "I2C_S_IRQ_STATUS:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_IRQ_STATUS));
+	dev_dbg(target->dev, "I2C_S_CONFIG:                    0x%x\n",
+		readl_relaxed(target->base + I2C_S_CONFIG));
+	dev_dbg(target->dev, "I2C_S_IRQ_EN:                    0x%x\n",
+		readl_relaxed(target->base + I2C_S_IRQ_EN));
+	dev_dbg(target->dev, "I2C_S_FIFOS_STATUS:              0x%x\n",
+		readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+	dev_dbg(target->dev, "I2C_S_DEBUG_REG1:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEBUG_REG1));
+	dev_dbg(target->dev, "I2C_S_DEBUG_REG2:                0x%x\n",
+		readl_relaxed(target->base + I2C_S_DEBUG_REG2));
+	dev_dbg(target->dev, "I2C_S_CLK_LOW_TIMEOUT:           0x%x\n",
+		readl_relaxed(target->base + I2C_S_CLK_LOW_TIMEOUT));
+	dev_dbg(target->dev, "I2C_S_CLK_RELEASE_DELAY_CNT_VAL: 0x%x\n",
+		readl_relaxed(target->base + I2C_S_CLK_RELEASE_DELAY_CNT_VAL));
+	dev_dbg(target->dev, "I2C_S_SDA_HOLD_CNT_VAL:          0x%x\n",
+		readl_relaxed(target->base + I2C_S_SDA_HOLD_CNT_VAL));
+}
+
+static void qcom_i2c_target_hw_init(struct qcom_i2c_target *target)
+{
+	dev_dbg(target->dev, "HW init: resetting FIFOs, enabling IRQs\n");
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	writel(QCOM_I2C_TARGET_IRQ_MASK, target->base + I2C_S_IRQ_CLR);
+	writel(QCOM_I2C_TARGET_ALL_IRQ, target->base + I2C_S_IRQ_EN);
+}
+
+static void qcom_i2c_target_hw_disable(struct qcom_i2c_target *target)
+{
+	writel(0, target->base + I2C_S_IRQ_EN);
+	writel(0, target->base + I2C_S_CONFIG);
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	writel(QCOM_I2C_TARGET_IRQ_MASK, target->base + I2C_S_IRQ_CLR);
+}
+
+static int qcom_i2c_target_write_requested(struct qcom_i2c_target *target)
+{
+	u8 val = 0;
+	int ret = 0;
+
+	if (!test_and_set_bit(WRITE_IN_PROGRESS, &target->status)) {
+		dev_dbg(target->dev, "Write phase started\n");
+		ret = i2c_slave_event(target->target, I2C_SLAVE_WRITE_REQUESTED, &val);
+		if (ret)
+			set_bit(WRITE_NACK, &target->status);
+	}
+
+	return ret;
+}
+
+static int qcom_i2c_target_drain_rx_fifo(struct qcom_i2c_target *target)
+{
+	unsigned int rx_count;
+	int ret = 0;
+	u8 val;
+
+	while (!ret) {
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (!rx_count)
+			break;
+
+		while (rx_count--) {
+			val = (u8)readl_relaxed(target->base + I2C_S_RX_FIFO);
+			dev_dbg(target->dev, "Data from RX FIFO: 0x%x\n", val);
+			ret = i2c_slave_event(target->target, I2C_SLAVE_WRITE_RECEIVED, &val);
+			if (ret)
+				break;
+		}
+	}
+
+	return ret;
+}
+
+static void qcom_i2c_target_hw_reset(struct qcom_i2c_target *target)
+{
+	/* Clear error bits before SW_RESET; the reset may not be instantaneous */
+	writel(BIT(ERR_CONDITION) | BIT(CLOCK_LOW_TIMEOUT),
+	       target->base + I2C_S_IRQ_CLR);
+	writel(SW_RESET, target->base + I2C_S_SW_RESET_REG);
+	/* Flush the posted reset write before starting its delay. */
+	readl(target->base + I2C_S_IRQ_STATUS);
+
+	/*
+	 * I2C_S_SW_RESET_REG is write-only so completion cannot be polled.
+	 * This helper is called from the hard IRQ handler, so the reset delay
+	 * must not sleep. Use a short busy wait before reconfiguring the
+	 * controller.
+	 */
+	udelay(20);
+	qcom_i2c_target_hw_init(target);
+	writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+	writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+}
+
+static irqreturn_t qcom_i2c_target_handle_error(struct qcom_i2c_target *target,
+						u32 irq_stat)
+{
+	u8 val = 0;
+
+	if (irq_stat & BIT(ERR_CONDITION))
+		dev_err_ratelimited(target->dev,
+				    "Error condition: unexpected Start/Stop bits\n");
+	else
+		dev_err_ratelimited(target->dev, "Clock low timeout\n");
+	qcom_i2c_target_dump_regs(target);
+	qcom_i2c_target_hw_reset(target);
+	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
+	target->status = 0;
+
+	return IRQ_HANDLED;
+}
+
+static irqreturn_t qcom_i2c_target_handle_stop(struct qcom_i2c_target *target,
+					       u32 irq_stat)
+{
+	u8 val = 0;
+
+	dev_dbg(target->dev, "Stop bit detected\n");
+	/*
+	 * Short-write corner case: WRITE_IN_PROGRESS was never set because
+	 * no RX_DATA_AVAIL or STRCH_WR fired before STOP. Notify the backend
+	 * before delivering the STOP event if data is still in the RX FIFO.
+	 */
+	if (!test_bit(WRITE_IN_PROGRESS, &target->status)) {
+		unsigned int rx_count;
+
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (rx_count)
+			qcom_i2c_target_write_requested(target);
+	}
+
+	if (!test_bit(WRITE_NACK, &target->status))
+		qcom_i2c_target_drain_rx_fifo(target);
+	i2c_slave_event(target->target, I2C_SLAVE_STOP, &val);
+	target->status = 0;
+	writel(CLEAR_TX_FIFO | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+	/*
+	 * STOP terminates the transaction, so any other Rx or clock
+	 * stretch bits latched in this same status read have already
+	 * been serviced by the drain above or are now stale. Ack the
+	 * whole word rather than just STOP_DETECTED; clearing only STOP
+	 * would leave those bits set and immediately re-enter the
+	 * handler, which for a co-asserted STRCH_RD would push a stale
+	 * byte into the TX FIFO.
+	 */
+	writel(irq_stat, target->base + I2C_S_IRQ_CLR);
+
+	return IRQ_HANDLED;
+}
+
+static void qcom_i2c_target_handle_rx_data(struct qcom_i2c_target *target,
+					   u32 rx_irq_bits)
+{
+	int ret;
+
+	dev_dbg(target->dev, "Rx data event (rx_irq_bits=0x%x)\n", rx_irq_bits);
+	ret = qcom_i2c_target_write_requested(target);
+	if (ret || test_bit(WRITE_NACK, &target->status)) {
+		dev_dbg(target->dev, "Backend requested NACK\n");
+		writel(NACK | CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+		writel(rx_irq_bits, target->base + I2C_S_IRQ_CLR);
+		return;
+	}
+
+	ret = qcom_i2c_target_drain_rx_fifo(target);
+	if (ret) {
+		dev_dbg(target->dev, "Backend requested NACK\n");
+		set_bit(WRITE_NACK, &target->status);
+	}
+
+	writel(ret ? NACK | CLEAR_RX_FIFO : ACK_RESUME,
+	       target->base + I2C_S_CONTROL);
+	writel(rx_irq_bits, target->base + I2C_S_IRQ_CLR);
+}
+
+static void qcom_i2c_target_handle_strch_rd(struct qcom_i2c_target *target)
+{
+	enum i2c_slave_event event = I2C_SLAVE_READ_PROCESSED;
+	u8 val = 0;
+
+	dev_dbg(target->dev, "Clock stretching during read (Tx) phase\n");
+	if (!test_and_set_bit(READ_IN_PROGRESS, &target->status)) {
+		/* Repeated-start: controller switched direction from write to read */
+		clear_bit(WRITE_IN_PROGRESS, &target->status);
+		event = I2C_SLAVE_READ_REQUESTED;
+	}
+
+	i2c_slave_event(target->target, event, &val);
+	dev_dbg(target->dev, "Data to TX FIFO: 0x%x\n", val);
+	writel(val, target->base + I2C_S_TX_FIFO);
+	writel(ACK_RESUME, target->base + I2C_S_CONTROL);
+	writel(BIT(STRCH_RD), target->base + I2C_S_IRQ_CLR);
+}
+
+static irqreturn_t qcom_i2c_target_irq(int irq, void *dev)
+{
+	struct qcom_i2c_target *target = dev;
+	u32 irq_stat, rx_bits;
+
+	/*
+	 * Dispatch priority (highest first):
+	 *   ERR_CONDITION / CLOCK_LOW_TIMEOUT  — hardware error, triggers SW reset
+	 *   STOP_DETECTED                      — end of transaction, clears all state
+	 *   RESTART_DETECTED                   — repeated start, completes any pending
+	 *                                        write data before resetting state
+	 *   RX_FIFO_FULL / RX_DATA_AVAIL /
+	 *   STRCH_WR                           — write-phase Rx, coalesced into one drain
+	 *   STRCH_RD                           — read-phase data supply
+	 */
+	irq_stat = readl_relaxed(target->base + I2C_S_IRQ_STATUS);
+	if (!irq_stat)
+		return IRQ_NONE;
+
+	dev_dbg(target->dev, "IRQ status: 0x%x\n", irq_stat);
+
+	/*
+	 * Load target->target once. Both reg_target() and unreg_target() disable
+	 * the IRQ before writing the pointer, so it cannot change while this
+	 * handler runs. Sub-handlers may dereference target->target directly.
+	 *
+	 * The core is enabled only in reg_target() and disabled in unreg_target(),
+	 * so no bus activity is expected here. Clear and discard any stale IRQ.
+	 */
+	if (!READ_ONCE(target->target)) {
+		writel(irq_stat, target->base + I2C_S_IRQ_CLR);
+		return IRQ_HANDLED;
+	}
+
+	if (irq_stat & (BIT(ERR_CONDITION) | BIT(CLOCK_LOW_TIMEOUT)))
+		return qcom_i2c_target_handle_error(target, irq_stat);
+
+	if (irq_stat & BIT(STOP_DETECTED))
+		return qcom_i2c_target_handle_stop(target, irq_stat);
+
+	rx_bits = irq_stat & (BIT(RX_FIFO_FULL) | BIT(RX_DATA_AVAIL) |
+			      BIT(STRCH_WR));
+
+	if (irq_stat & BIT(RESTART_DETECTED)) {
+		bool old_read = test_bit(READ_IN_PROGRESS, &target->status);
+		bool old_write = test_bit(WRITE_IN_PROGRESS, &target->status);
+		unsigned int rx_count;
+		int ret;
+
+		dev_dbg(target->dev, "Repeated start bit detected\n");
+		/*
+		 * A repeated start can leave the last byte of the old write in the
+		 * FIFO. The controller can also omit the Rx interrupt for a short
+		 * write, so inspect the FIFO before retiring the old transaction.
+		 * Do not consume Rx data after a read: it belongs to the new write
+		 * phase and must be processed after the old state is cleared.
+		 */
+		rx_count = FIELD_GET(RX_FIFO_COUNT_MASK,
+				     readl_relaxed(target->base + I2C_S_FIFOS_STATUS));
+		if (!old_read && (old_write || rx_count)) {
+			ret = qcom_i2c_target_write_requested(target);
+			if (!ret && !test_bit(WRITE_NACK, &target->status)) {
+				ret = qcom_i2c_target_drain_rx_fifo(target);
+				if (ret)
+					set_bit(WRITE_NACK, &target->status);
+			}
+			if (ret || test_bit(WRITE_NACK, &target->status))
+				writel(CLEAR_RX_FIFO, target->base + I2C_S_CONTROL);
+			if (rx_bits)
+				writel(rx_bits, target->base + I2C_S_IRQ_CLR);
+			rx_bits = 0;
+		}
+		if (old_read)
+			writel(CLEAR_TX_FIFO, target->base + I2C_S_CONTROL);
+		target->status = 0;
+		/*
+		 * Keep clock stretch asserted when STRCH_RD is co-asserted so
+		 * qcom_i2c_target_handle_strch_rd() can fill TX FIFO first.
+		 */
+		if (!(irq_stat & BIT(STRCH_RD)))
+			writel(ACK_RESUME, target->base + I2C_S_CONTROL);
+		writel(BIT(RESTART_DETECTED), target->base + I2C_S_IRQ_CLR);
+	}
+
+	/*
+	 * Coalesce all write-phase Rx bits into a single drain+ACK. When the
+	 * RX FIFO fills at threshold, RX_FIFO_FULL, RX_DATA_AVAIL and STRCH_WR
+	 * can all assert in the same irq_stat snapshot. Pass the combined mask
+	 * so ACK_RESUME is written exactly once and all bits are cleared together.
+	 */
+	if (rx_bits)
+		qcom_i2c_target_handle_rx_data(target, rx_bits);
+
+	if (irq_stat & BIT(STRCH_RD))
+		qcom_i2c_target_handle_strch_rd(target);
+
+	return IRQ_HANDLED;
+}
+
+static int qcom_i2c_target_reg_target(struct i2c_client *client)
+{
+	struct qcom_i2c_target *target = i2c_get_adapdata(client->adapter);
+	int ret = 0;
+
+	if (client->flags & I2C_CLIENT_TEN)
+		return -EAFNOSUPPORT;
+
+	mutex_lock(&target->lock);
+	if (target->suspended) {
+		ret = -EHOSTDOWN;
+		goto unlock;
+	}
+
+	if (target->target) {
+		ret = -EBUSY;
+	} else {
+		disable_irq(target->irq);
+		WRITE_ONCE(target->target, client);
+		qcom_i2c_target_hw_init(target);
+		writel(client->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+		enable_irq(target->irq);
+	}
+
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int qcom_i2c_target_unreg_target(struct i2c_client *client)
+{
+	struct qcom_i2c_target *target = i2c_get_adapdata(client->adapter);
+	int ret = 0;
+
+	mutex_lock(&target->lock);
+	if (target->target != client) {
+		ret = -EINVAL;
+	} else if (target->suspended) {
+		WRITE_ONCE(target->target, NULL);
+		target->status = 0;
+	} else {
+		disable_irq(target->irq);
+		qcom_i2c_target_hw_disable(target);
+		WRITE_ONCE(target->target, NULL);
+		target->status = 0;
+		writel(0, target->base + I2C_S_DEVICE_ADDR);
+		enable_irq(target->irq);
+	}
+
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int qcom_i2c_target_icc_init(struct qcom_i2c_target *target)
+{
+	int ret;
+
+	target->icc_path = devm_of_icc_get(target->dev, NULL);
+	if (IS_ERR(target->icc_path))
+		return dev_err_probe(target->dev, PTR_ERR(target->icc_path),
+				     "failed to get ICC path\n");
+	if (!target->icc_path)
+		return dev_err_probe(target->dev, -EINVAL,
+				     "missing ICC path\n");
+
+	/*
+	 * The controller only needs interconnect bandwidth while it is
+	 * powered. The vote is placed here and across resume with
+	 * icc_set_bw(), and dropped with icc_set_bw(path, 0, 0) on suspend
+	 * and remove, so the vote and unvote are always symmetric.
+	 */
+	ret = icc_set_bw(target->icc_path, APPS_PROC_TO_I2C_TARGET_VOTE,
+			 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (ret)
+		return dev_err_probe(target->dev, ret, "icc_set_bw failed\n");
+
+	return 0;
+}
+
+static u32 qcom_i2c_target_func(struct i2c_adapter *adapter)
+{
+	return I2C_FUNC_SLAVE;
+}
+
+static const struct i2c_algorithm qcom_i2c_target_algo = {
+	.reg_target	= qcom_i2c_target_reg_target,
+	.unreg_target	= qcom_i2c_target_unreg_target,
+	.functionality	= qcom_i2c_target_func,
+};
+
+static int qcom_i2c_target_adapter_init(struct qcom_i2c_target *target)
+{
+	target->adapter.owner = THIS_MODULE;
+	target->adapter.algo = &qcom_i2c_target_algo;
+	target->adapter.dev.parent = target->dev;
+	target->adapter.dev.of_node = target->dev->of_node;
+	strscpy(target->adapter.name, "qcom-i2c-target",
+		sizeof(target->adapter.name));
+	i2c_set_adapdata(&target->adapter, target);
+
+	return i2c_add_adapter(&target->adapter);
+}
+
+static int qcom_i2c_target_probe(struct platform_device *pdev)
+{
+	struct qcom_i2c_target *target;
+	struct device *dev = &pdev->dev;
+	int cleanup_ret;
+	int ret;
+
+	target = devm_kzalloc(dev, sizeof(*target), GFP_KERNEL);
+	if (!target)
+		return -ENOMEM;
+
+	target->dev = dev;
+	mutex_init(&target->lock);
+
+	target->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(target->base))
+		return dev_err_probe(dev, PTR_ERR(target->base),
+				     "failed to map registers\n");
+
+	target->xo_clk = devm_clk_get(dev, "xo");
+	if (IS_ERR(target->xo_clk))
+		return dev_err_probe(dev, PTR_ERR(target->xo_clk),
+				     "failed to get XO clock\n");
+
+	target->ahb_clk = devm_clk_get(dev, "ahb");
+	if (IS_ERR(target->ahb_clk))
+		return dev_err_probe(dev, PTR_ERR(target->ahb_clk),
+				     "failed to get AHB clock\n");
+
+	ret = clk_prepare_enable(target->xo_clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable XO clock\n");
+
+	ret = clk_prepare_enable(target->ahb_clk);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to enable AHB clock\n");
+		goto err_disable_xo;
+	}
+
+	target->irq = platform_get_irq(pdev, 0);
+	if (target->irq < 0) {
+		ret = target->irq;
+		goto err_disable_ahb;
+	}
+
+	ret = qcom_i2c_target_icc_init(target);
+	if (ret)
+		goto err_disable_ahb;
+
+	qcom_i2c_target_hw_disable(target);
+	writel(0, target->base + I2C_S_DEVICE_ADDR);
+
+	ret = devm_request_irq(dev, target->irq, qcom_i2c_target_irq, 0,
+			       dev_name(dev), target);
+	if (ret) {
+		dev_err_probe(dev, ret, "request_irq failed for IRQ %d\n",
+			      target->irq);
+		goto err_disable_icc;
+	}
+
+	platform_set_drvdata(pdev, target);
+
+	ret = qcom_i2c_target_adapter_init(target);
+	if (ret) {
+		dev_err_probe(dev, ret, "i2c_add_adapter failed\n");
+		goto err_free_irq;
+	}
+
+	return 0;
+
+err_free_irq:
+	qcom_i2c_target_hw_disable(target);
+	devm_free_irq(dev, target->irq, target);
+err_disable_icc:
+	cleanup_ret = icc_set_bw(target->icc_path, 0, 0);
+	if (cleanup_ret)
+		dev_warn(dev, "failed to remove ICC vote: %d\n", cleanup_ret);
+err_disable_ahb:
+	clk_disable_unprepare(target->ahb_clk);
+err_disable_xo:
+	clk_disable_unprepare(target->xo_clk);
+
+	return ret;
+}
+
+static void qcom_i2c_target_remove(struct platform_device *pdev)
+{
+	struct qcom_i2c_target *target = platform_get_drvdata(pdev);
+	int ret;
+
+	i2c_del_adapter(&target->adapter);
+
+	mutex_lock(&target->lock);
+	if (!target->suspended)
+		qcom_i2c_target_hw_disable(target);
+	devm_free_irq(&pdev->dev, target->irq, target);
+	ret = icc_set_bw(target->icc_path, 0, 0);
+	if (ret)
+		dev_warn(&pdev->dev, "failed to remove ICC vote: %d\n", ret);
+	if (!target->suspended) {
+		clk_disable_unprepare(target->ahb_clk);
+		clk_disable_unprepare(target->xo_clk);
+	}
+	mutex_unlock(&target->lock);
+}
+
+static int __maybe_unused qcom_i2c_target_suspend(struct device *dev)
+{
+	struct qcom_i2c_target *target = dev_get_drvdata(dev);
+	int restore_ret;
+	int ret = 0;
+
+	mutex_lock(&target->lock);
+	if (target->suspended)
+		goto unlock;
+
+	disable_irq(target->irq);
+	qcom_i2c_target_hw_disable(target);
+
+	ret = pinctrl_pm_select_sleep_state(dev);
+	if (ret)
+		goto err_restore_active;
+
+	ret = icc_set_bw(target->icc_path, 0, 0);
+	if (ret) {
+		dev_err(dev, "icc_set_bw failed on suspend: %d\n", ret);
+		goto err_restore_icc;
+	}
+
+	clk_disable_unprepare(target->ahb_clk);
+	clk_disable_unprepare(target->xo_clk);
+	target->suspended = true;
+	goto unlock;
+
+err_restore_icc:
+	restore_ret = icc_set_bw(target->icc_path,
+				 APPS_PROC_TO_I2C_TARGET_VOTE,
+				 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (restore_ret)
+		dev_err(dev, "failed to restore ICC vote: %d\n", restore_ret);
+
+err_restore_active:
+	restore_ret = pinctrl_pm_select_default_state(dev);
+	if (restore_ret)
+		dev_err(dev, "failed to restore default pinctrl state: %d\n",
+			restore_ret);
+	target->status = 0;
+	if (target->target) {
+		qcom_i2c_target_hw_init(target);
+		writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+	}
+	enable_irq(target->irq);
+
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static int __maybe_unused qcom_i2c_target_resume(struct device *dev)
+{
+	struct qcom_i2c_target *target = dev_get_drvdata(dev);
+	int restore_ret;
+	int ret;
+
+	mutex_lock(&target->lock);
+	if (!target->suspended) {
+		ret = 0;
+		goto unlock;
+	}
+
+	ret = pinctrl_pm_select_default_state(dev);
+	if (ret)
+		goto unlock;
+
+	ret = clk_prepare_enable(target->xo_clk);
+	if (ret) {
+		dev_err(dev, "failed to enable XO clock\n");
+		goto err_restore_sleep;
+	}
+
+	ret = clk_prepare_enable(target->ahb_clk);
+	if (ret) {
+		dev_err(dev, "failed to enable AHB clock\n");
+		goto err_disable_xo;
+	}
+
+	ret = icc_set_bw(target->icc_path, APPS_PROC_TO_I2C_TARGET_VOTE,
+			 APPS_PROC_TO_I2C_TARGET_VOTE);
+	if (ret) {
+		dev_err(dev, "icc_set_bw failed\n");
+		goto err_disable_ahb;
+	}
+
+	target->status = 0;
+	if (target->target) {
+		qcom_i2c_target_hw_init(target);
+		writel(target->target->addr, target->base + I2C_S_DEVICE_ADDR);
+		writel(I2C_S_CORE_EN, target->base + I2C_S_CONFIG);
+	}
+
+	target->suspended = false;
+	enable_irq(target->irq);
+
+	ret = 0;
+	goto unlock;
+
+err_disable_ahb:
+	clk_disable_unprepare(target->ahb_clk);
+err_disable_xo:
+	clk_disable_unprepare(target->xo_clk);
+err_restore_sleep:
+	restore_ret = pinctrl_pm_select_sleep_state(dev);
+	if (restore_ret)
+		dev_warn(dev, "failed to restore sleep pinctrl state: %d\n",
+			 restore_ret);
+unlock:
+	mutex_unlock(&target->lock);
+
+	return ret;
+}
+
+static const struct dev_pm_ops qcom_i2c_target_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(qcom_i2c_target_suspend,
+				qcom_i2c_target_resume)
+};
+
+static const struct of_device_id qcom_i2c_target_dt_match[] = {
+	{ .compatible = "qcom,qdu1000-i2c-target" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, qcom_i2c_target_dt_match);
+
+static struct platform_driver qcom_i2c_target_driver = {
+	.driver = {
+		.name		= "qcom-i2c-target",
+		.pm		= &qcom_i2c_target_pm_ops,
+		.of_match_table	= qcom_i2c_target_dt_match,
+	},
+	.probe	= qcom_i2c_target_probe,
+	.remove	= qcom_i2c_target_remove,
+};
+module_platform_driver(qcom_i2c_target_driver);
+
+MODULE_DESCRIPTION("Qualcomm I2C target controller driver");
+MODULE_AUTHOR("Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>");
+MODULE_LICENSE("GPL");

-- 
2.34.1

