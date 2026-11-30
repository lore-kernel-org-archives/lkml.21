Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022757;
	b=1yPbzVPkeZYrodqrMCeOsOVfOIN/8uanQ7Uy5OXofR/YXOf40NkXFbWivFDG5llu+Vim
	 tahMVrt648KpaTDwrMoyQYEld2jDstiLCy0BK0xTej5toFJBrG9Ley0TlmhAyLoR+Toj3
	 C7DeaywdzOYRG6uREUF1HD4aXV6+c6yl5JxMZhtNIAgtXR+Bzzy6A3nIAAxz2fsGFRmsU
	 QKMjeK9DvjBJmdjy1zH13MlfSoHYgIKiq6OAde05/1JBbC95jY/8xB1yHhJWNJepTmJkb
	 UC9PTiFia82DdTD5p9F7uGIPlaVdVEpQ/vGp+H2pQ5RRwYetj0muJn5TpIsmHvx97qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
	b=s1obXaK98kd/hBhh6BVzDXT+vZqV9Eblc9BhHPK2DEL/g0CntzeoqwVLICX5+iufzZul
	 Fw6dFqJ5aSrOZ3qJ+Y1+AERjTrBgzLAhvrXFenf1n48+J2W4x/3tBgL1LQYbemwLNa7fw
	 u1ypBaK10mJATXnsk5ngM/ELjbO7T41V9T1R5WV9/EYze0B8LFgbE/lqfLNB2WO2Golj2
	 aFwNR4+e+WE5QiiaYWhWLrFPo7nR4PrWkTLTjLBVNX0Atdy3/1BeEBzDPg38SxrSysiic
	 EkRsCDHczQSAk42mwvl9YwLuk93y85pQd72N9VdzemBMjxFfFAGvXJf7r+YNwt/i9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iiv9Z+68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LU2skwKW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07142606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07142606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iiv9Z+68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LU2skwKW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gceg008370
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=; b=Iiv9Z+68gdGw+nJQ
	OXdX1XEcUp3fu+e3SFK0oq3vofqHDM/PP9mIQ41ga8eXtf6sDXxQCOlQsca8xYSd
	FqZ0a9OaCsvx8D0vHEbzet+wLMbNTw0KXKesWm80UdMKHVJIHhh+tmkIwcN71WUQ
	t5RO71A6glyj/1Zz2V/30AKT2xfpzO9VcY3kSsZTaKvbC861MjBjnyqky4VZAw9N
	uMKs1heoDE5/JpZvxc46deXrIJGoirnRqqvZQlUYH4/RNgexmIeEMYm60BT4ttSk
	FigrQOsu73U5F4uW62geVQnXkf3rOlWMek4y43EeX2rD6R6enT780fmqokfbdWmR
	eVe9sQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jd07k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:32 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso1476607b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022752; x=1796627552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=LU2skwKW8zWI+d5ywQo1tJ8lTNmHsQMF8w4H+EPBaFqqXcuDIkExAPe0IgWdHtvpZQ
         M2fZRKIgfuJLIZbamPSMQ3dN3s9EoRdvvAR58y2YhhaCseVYRU07efscBhZMgTB23lYy
         87zeZnCfUSYjBdHqTaFaO76RVpgq9avKX68LmSAa4ffqGDdVL23Q/cbsuqNzZdMhc2G6
         kXCEFeFVML9CIElGDSOxFFKmQlplxiSWJb5UOkaQn15pIx6ErLqqU+py7at4olpdKG3m
         CQ8BhB4E9VbYfewOg3wuDZ3l8f2SILyw5KWGJMOdtaBh/qE7JzF6I+w09X9R4HlQ07XT
         giQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022752; x=1796627552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=sTniNahX7bft80hhD0nRH3Z/EDoT5twb5SbO+ZF0TNBBua4n6QTmFjG5bXhzRidddr
         Ml1mJE5bEPaeQT2FHp7GayTT0CrdBk7fnPZv6WfxfnirkzNOesMk+y3HFLOK52xioaPR
         5lXlrrXeNYwMwoUQ+UmIgo+4zsRUY+Yc/1VX6ETgk6uodOqmVCReaUjnTKvkg0yKpZBM
         BsKJS74sOCUTlN0juBN/HnnVL6nWKHeygL2Lh9Vlafp1/xewQzeeGKZmn4e2OVKrrmsl
         fX8mk6+Q5SByVfnUKYRlE3VK5rOIvsgxpUqIHG9q4iCrVzl9StkWBaUd79vk0LacJ0YV
         R98w==
X-Gm-Message-State: APuU4Z8lrflapIrK2F3ysvtAZaCjzAchd2ARHizstAYwNPrRQ3d/Fssi
	OSjOOegW0jLueE7RXFPtGGJt2xim/8VkyVNpTOuJcvf91vO4kDYqASa21JrrieYrIT8opTYHPey
	umVVu5eDF+lFgtV5ZA0Xjp6e2zim1x6zv80AQab+X/VDaALwGC5vpiWSSU1qEwjcEGjY=
X-Gm-Gg: AZFdTZeNlz+Gz1dPMin28dgYn7O8jcFjxRedgT5Fr9EZf0HmZSBSPnVT4Yfygu840kW
	kxSVbQ/d+p11mCd4pHDBxgByIvLaygVaA3m+Qa2soqnO6nSdpGxY36+vfJz+PKrhk57oOHukVd4
	8qOHd0zczAG6ekOCOz36GoXBqHXMmtyuDSjb8eVhRVgkrGyoPY1PzuBq51qJbDU3nHUvZHLAIBk
	ColQycjD3hQBQuT7l2veQ2YzSG3q52wS23LVdBof4GN/vVioFcZTLEz+VAzR35dDKgdwTTVz9tt
	32PsFF1o2WcfuoMHahFXlmROxM7SYJyy4v+2mdgZef8oGRL1kqmrI5Fu//LcCoigDE9eMXOUXoj
	egpEKzw1kq+0EgI/KIAJQEM0YAesp5b4nVVLSaX2N1dC9hf1xk5TXtOtmGcdw1W0+DFSFxty9P1
	DPhLW/Av3i7IRdhj5kPHDiomgSc+idhYh/i7M=
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238329b3a.34.1796022751565;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238300b3a.34.1796022751032;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:30 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:31 +0800
Subject: [PATCH v2 3/8] coresight: tmc: factor out common ETR probe
 initialisation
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-3-dff9ae87327b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=5940;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=OaUeDFlDMnOQ400hBbHqihjFwmjEI3LkX1J0k3ptzKM=;
 b=9ElrM5s5plC+VtqDzHtw0CnVwxkw9+qfzUVwjF+MLsVGJratSfYPJOAXqQbwgF27GFIqX1RXN
 ZJlvv6zqkcnBmNPRxDtokC2hUW3eeyyxw3dR78NX4/u/p/tKqjvQzLi
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: qhuTUFKOZHs26uNeOM-6H-HhWk_x1AYx
X-Proofpoint-GUID: qhuTUFKOZHs26uNeOM-6H-HhWk_x1AYx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX/P4Rio+Nrht5
 EEgjbN3oM0oJwZYppHt76Jpa76aGrNPp/kahR/h2E3kCi8mQTelIip1o855skQC+5SIXmk72oxV
 2WJNm0DKolKLQpTsehslZvCDMWBCxNs87Bh/zlFFmwlYbeqkRLGurst72zAteBi0oU/aK2/ity+
 w/kRjoiyTV4kJ2REP4kHY+V0HYOBaVnFg33ZoV7BB5gLKbAeSL7bKyEQtdVsvrxj2APNHWMwQYJ
 3vhVsbuzwb1UVpz3464SCHKwSxaQYyI1tNzKOraT8ta8evrtc43gDVp5Qb7LwsmAxi1OOe8r657
 1DETPiIGw0w2hqRcruyilZZjns3+heQ7N/dubq/yXni2b0cVLN1ZvXBeGgZfNlTVKfPek69nlq4
 +8nEFdLh5nDMCh3+SZdy4wKubNLIU82A+cXQkNHXb8gP1aogeSgMgPqizG9Il23ILlp3hvCA+3t
 PCq1cgbShXJH+vvrNRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX7AbsMAtC06BM
 316msrYdJU9mdv8HhBTT9u+Z3V6eUrYyIsDj+LAFZIHMRqLJ0T1/T2HCDyYOqB1FJk5DhPa1Nao
 sXXWqShmVuBOTZBPQA6gzq+Kw+KdRQA=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d21e0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mLp6BA_F2S4cr3UhA4AA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The TMC ETR probe mixes configuration that needs access to the TMC
registers, the AUTHSTATUS check and the PID based unadvertised
capabilities, with configuration derived only from DEVID and the
firmware properties: the buffer and AXI burst sizes, scatter-gather
support, the DMA mask and the perf buffer IDR.

Move the latter into tmc_etr_probe_common() and leave
tmc_etr_setup_caps() with the register based checks only. The buffer
and burst sizes are now set together with the rest of the ETR
configuration, after the reserved region lookup, which does not depend
on them.

This allows an ETR whose registers are not accessible by the kernel to
share the common ETR initialisation.

No functional change intended.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 101 ++++++++++++++---------
 1 file changed, 60 insertions(+), 41 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..ad2c99eae5ae 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -601,7 +601,7 @@ static bool tmc_etr_can_use_sg(struct device *dev)
 		return fwnode_property_present(dev->fwnode, "arm,scatter-gather");
 	} else if (is_acpi_device_node(dev->fwnode)) {
 		/*
-		 * TMC_DEVID_NOSCAT test in tmc_etr_setup_caps(), has already ensured
+		 * TMC_DEVID_NOSCAT test in tmc_etr_probe_common(), has already ensured
 		 * this property is only checked for Coresight SoC 400 TMC configured
 		 * as ETR.
 		 */
@@ -676,12 +676,11 @@ static void tmc_get_reserved_region(struct device *parent)
 	drvdata->crash_mdata.size  = resource_size(&res);
 }
 
-/* Detect and initialise the capabilities of a TMC ETR */
-static int tmc_etr_setup_caps(struct device *parent, u32 devid,
+/* Detect and initialise the unadvertised capabilities of a TMC ETR */
+static int tmc_etr_setup_caps(struct device *parent,
 			      struct csdev_access *access)
 {
-	int rc;
-	u32 tmc_pid, dma_mask = 0;
+	u32 tmc_pid;
 	struct tmc_drvdata *drvdata = dev_get_drvdata(parent);
 	void *dev_caps;
 
@@ -694,34 +693,7 @@ static int tmc_etr_setup_caps(struct device *parent, u32 devid,
 	/* Set the unadvertised capabilities */
 	tmc_etr_init_caps(drvdata, (u32)(unsigned long)dev_caps);
 
-	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(parent))
-		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
-
-	/* Check if the AXI address width is available */
-	if (devid & TMC_DEVID_AXIAW_VALID)
-		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
-				TMC_DEVID_AXIAW_MASK);
-
-	/*
-	 * Unless specified in the device configuration, ETR uses a 40-bit
-	 * AXI master in place of the embedded SRAM of ETB/ETF.
-	 */
-	switch (dma_mask) {
-	case 32:
-	case 40:
-	case 44:
-	case 48:
-	case 52:
-		dev_info(parent, "Detected dma mask %dbits\n", dma_mask);
-		break;
-	default:
-		dma_mask = 40;
-	}
-
-	rc = dma_set_mask_and_coherent(parent, DMA_BIT_MASK(dma_mask));
-	if (rc)
-		dev_err(parent, "Failed to setup DMA mask: %d\n", rc);
-	return rc;
+	return 0;
 }
 
 static u32 tmc_etr_get_default_buffer_size(struct device *dev)
@@ -748,6 +720,56 @@ static u32 tmc_etr_get_max_burst_size(struct device *dev)
 	return burst_size;
 }
 
+/*
+ * Initialise the TMC ETR configuration derived from @devid and the
+ * firmware properties: buffer and AXI burst sizes, scatter-gather
+ * support and DMA mask. The unadvertised capabilities must already be
+ * set with tmc_etr_init_caps().
+ */
+static int tmc_etr_probe_common(struct device *dev,
+				struct tmc_drvdata *drvdata, u32 devid)
+{
+	int rc;
+	u32 dma_mask = 0;
+
+	drvdata->size = tmc_etr_get_default_buffer_size(dev);
+	drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
+
+	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(dev))
+		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
+
+	/* Check if the AXI address width is available */
+	if (devid & TMC_DEVID_AXIAW_VALID)
+		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
+				TMC_DEVID_AXIAW_MASK);
+
+	/*
+	 * Unless specified in the device configuration, ETR uses a 40-bit
+	 * AXI master in place of the embedded SRAM of ETB/ETF.
+	 */
+	switch (dma_mask) {
+	case 32:
+	case 40:
+	case 44:
+	case 48:
+	case 52:
+		dev_info(dev, "Detected dma mask %dbits\n", dma_mask);
+		break;
+	default:
+		dma_mask = 40;
+	}
+
+	rc = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(dma_mask));
+	if (rc) {
+		dev_err(dev, "Failed to setup DMA mask: %d\n", rc);
+		return rc;
+	}
+
+	idr_init(&drvdata->idr);
+	mutex_init(&drvdata->idr_mutex);
+	return 0;
+}
+
 static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 					 const char *name)
 {
@@ -805,12 +827,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	drvdata->pid = -1;
 	drvdata->etr_mode = ETR_MODE_AUTO;
 
-	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
-		drvdata->size = tmc_etr_get_default_buffer_size(dev);
-		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
+	if (drvdata->config_type != TMC_CONFIG_TYPE_ETR)
 		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
-	}
 
 	tmc_get_reserved_region(dev);
 
@@ -829,11 +847,12 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.type = CORESIGHT_DEV_TYPE_SINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM;
 		desc.ops = &tmc_etr_cs_ops;
-		ret = tmc_etr_setup_caps(dev, devid, &desc.access);
+		ret = tmc_etr_setup_caps(dev, &desc.access);
+		if (ret)
+			goto out;
+		ret = tmc_etr_probe_common(dev, drvdata, devid);
 		if (ret)
 			goto out;
-		idr_init(&drvdata->idr);
-		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
 		break;
 	case TMC_CONFIG_TYPE_ETF:

-- 
2.34.1

