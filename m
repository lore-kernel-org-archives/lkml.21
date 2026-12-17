Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518293;
	b=k29G1/hnWcn2g7TGp/hrMUBHsBTApwZneZd20WZ2vh9OpLs4fplpQgie9u3PBt5oj2OM
	 Q+N8I/+vvrN/WpEeTxE9n0iAXwZ+K6vkfPSLFL9x7vNA00aFgS6ekhag5i5UySBp+BWHl
	 NtlAgmVML72hcAxNyBx5YN0amhS1kpsCmKKBOcdTT3bUrm2KQapzHgzo/QiPMHC3rgktk
	 i0H4omeUHITfYGu8U75sSsD31Fwbg8TbaSHrk3ha0sdni6DHntHKTppobXsGqBtaXZtYv
	 kz7cBWRXHrWjqZNWijK7cs9USEogIQXIy4PVcQog2IMx+XRQ9thNzmootplzCYFNdCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=;
	b=YfCPDOm8G3BZe+VjxRbgrjHBch6xZxbX8L9cTYwjLx4oxXVtPiv3CvTvm4CkdACO7H5Q
	 b7y8zG0G7Ih1NTh/HTsopozot0/JINmEnaRkmup4I8V/UY4tgipTk8DVotsKhKI/bBT+j
	 YAfFtLXgC7ZXMBqsLJuAEAhhrn+OoGLU/q5KPwlId89L6Yex6fT8K+MSd0qiNqcclR1XE
	 awgIWzJaT/Nunei+eSpNp/WEt9StLf/WEwedtmGNuLnl7GFS4EYfvQ+C+k4hqxMoHNQgq
	 pQgVh8Uixu82jOwsqAUjub7yDX+kLXjveNlq5GLMeNehx5XlXXu7D4JYWJmLV89GZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lHoa/GjK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cce67gh8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BC4606A686
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BC4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHoa/GjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cce67gh8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXKI3295419
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Pn3+hiKVkSO
	uzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=; b=lHoa/GjKfr4XIf6QBqC9I2mmD+S
	GdSwZQ+YwRfMNqy0k49p9sBDNdSKSh7l4FwbkiNETiO4wBPYZDMtzBU4kUQ9kzu5
	hp24z2PBj6cyD4ck/Z6Ye3lYbVKLhF0brgYossDMq7qZEznhj0VgjIiuLknJiyYX
	mLh7XbBAWjjL/XpFzRyP30GAoFVhtUJ6/RUwabsVnyIDnoMxIqQ3jjR8JVOwbC/o
	UDeWVdYI1SwnfDAigz3pgMYAEBkGzOzw1yOf3srqG/6kcsAzZtradySEW8NeYJFH
	p1fv1N8yC3Der+Q/cnVW3FYrqM9z5IBQi3uwVkwZ/yM8Xp/0/5n93I+LnaA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e4cw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:11 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so702082c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518291; x=1798123091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=;
        b=cce67gh8NPrWHjnixxA67z4JePzj1rLWFBHjIB9XjBuqPlntTr3hSvViGgMajSMWsR
         X3ZfIBJlyf1ZF1fWKKUfQneXxbOtxwMmUxDqnFU1pF9mhvY3//0hqzj+/nZEm1Cqn91D
         67iYaTAixNcAdYPqu2c6tgbHXA/FjjJm99q8urYmQG3LENBZxOGcDAgiDmA1TF2iRnoV
         2jOorWitSmtyD32WyUa3ofVIhJZYUDIFkPqZeKijkVJcLM5UL4MdLGFL+DA0hCuVZZww
         ihHWMIP6yFGeFwiYu9Yc8k8s7D2LG5uQPimd+SNTE4rP7lzKMb/5cFB0DxDpA8rx7T9C
         +SPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518291; x=1798123091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=;
        b=0deP7+C/+M9Ma9WRcm+5bv0tnf673lpGTqLS/NgBzMRd1dZDn2IGQqT9v93oucEY6a
         3vC8Ftd3yv9SEFzt0oaZVZAtctuK1YrHDEuGy7cJMDjI2E69E82oCWT2eSF778CV1D8+
         9lBYXoWfKUoCBioxlR8wBv+lw2DNwuJUoX+Nx+jpdStHKVL8PfHBzjzKRk+6tIhj92Qt
         TlVEys/jEJqEIx80EJiON8EpvesXNI389P4AGTn8EFQ+dHSGPrTnyzPGM2GKGdSaSHym
         YuvdTxdBSpN+iWJi787Ar94t+EtKftupDqppyRxP+OgJfyCl13g2LgyUTFrrqwPYPphx
         w/OQ==
X-Forwarded-Encrypted: i=1; AL+hErHysevStiga7meKjKjtzk3+4XeBYixj/PEeXEu+0wGfJ828YMuYZt+nqYZLyvu1NmPXxoPmyebkksmXMNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZTtVc5A0xO/CeHDTllTvTxdkhrhIHpiaMdYe/KEdB/82R4dM
	ZB9yhj7EfXMkR2QG+2O6EAbJm+qaULkpJPSqFlhxQQowpRx/bokPpw4/jU1/N7XJjsJOA8SxioS
	ycQfMsV+WhYCdD4f716AL9ohi3ppohFFQKpcFJohqpMfMG8/lizAqNGsAl1LhoQjLM6E=
X-Gm-Gg: AZFdTZcu7gpvqnjdoKDfb64uNFMe/5uH12LTQZ9YjJNIXSHYxkoemcKqcVCl5eTIvnT
	T9m5oIhdEg3pGzhFMCbqMjU4f3izb9j9Q4sAY6OB2nDP50zZdtxKb9tN5XG0AwBcImEc265cGRH
	mXnI/gbtGPX8LE9mrqD93jwztIFIUGR2L2V+fsqRrwIUTSjFnt5M+BnUhABpZAphpbExalAmiFH
	/KXX+C0/g6iqgJZ8Ll4ay0TH6/6hr/ib3SBjCYqkfRWPr0i5aOHT+8Ir6922I8MtFCZALiEZcOE
	HNYT+8/juRoUhCuxXqk2SnAyCtO7/rylzDdBiE3VihfqZEFHP8R5QrWL3Aidkc+iBCcHOs+F5Z+
	LF1VuZvzJS4YuuUwFJUPB/9Ur2xyrIowwnyiApN+mPxnjCD3csFJqSUoZtfgwcNvjdyPtChWBgd
	97k5Tm5YH1RrPl6JGm0GGFo5oup53j6KnirTc=
X-Received: by 2002:a05:701a:cc61:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1bc086fe1famr2015280c88.17.1797518290378;
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
X-Received: by 2002:a05:701a:cc61:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1bc086fe1famr2015235c88.17.1797518289713;
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 3/5] coresight: cti: add Qualcomm extended CTI identification and quirks
Date: Thu, 17 Dec 2026 06:37:55 -0800
Message-Id: <20261217143757.1367045-4-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23f3d3 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ladfeVqpya4hk_f6tOwA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: pgGoDAN0LXZsmVCYX-VXiiiDWW_Rf6Iu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXxxqeOs6Fmgug
 TBF2JL7yiDC86cQZ6pjXgw+d1KmaySEdTdASNOatGXugqWhydkb7sg/qiQ2VoV1Q+O6EokvNdne
 GUgwPTSNrDEaftX1wyNbADWWIPvjx1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX+Y5T1Nu+MR3L
 8Pr9sHjan9PZqsqu2uzHjniGu1wCb6jukp/jEUoXKIPdZiCeGQ4eHu66LrbgA8xO8zbIF/B1fiJ
 cAsb5lGiXl4Dz63fml8wLCgAPQnS1CZicwx1T8ANQKkmVNfA8+knQ7HyEiVuBNvPUNKB9SDhfMV
 O49PIJRcdWU9+w32D04sm6JBtqE5tNKnqd5e7VUwqOStzrxy6aGWVewRGYoS+l0UdP559Y1pEmG
 JGM2R1OwnUQjZXZdpygU2OCOy1BfN+Z8u6LujPK9DxgigZJyZCsLYiauTDVpyvX3FIuwrNT0uHt
 h0qr9BKD0zR9YQRPiSk3LImJekUpiAgKkX0T5jD1HOFcnyAxZuZijitlSHzRNa27NbtprGs1wz5
 TqYjnq2zMdL3xG5QYtBPRtMAC1s6rYgllTTvDuuNlebf9g7IlHdmzs38nbMEXP9//km19h/rlEp
 Uz1r31cAqgF+7I9boZg==
X-Proofpoint-ORIG-GUID: pgGoDAN0LXZsmVCYX-VXiiiDWW_Rf6Iu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Qualcomm implements an extended variant of the ARM CoreSight CTI with a
different register layout and vendor-specific behavior. While the
programming model remains largely compatible, the register offsets differ
from the standard ARM CTI and require explicit handling.

Detect Qualcomm CTIs via the DEVARCH register and record this in the CTI
driver data. Introduce a small mapping layer to translate standard CTI
register offsets to Qualcomm-specific offsets, allowing the rest of the
driver to use a common register access path.

Additionally, handle a Qualcomm-specific quirk where the hardware does
not implement the CoreSight Claim tag protocol. Instead of clearing the
CLAIMSET register at probe time, bypass the claim/disclaim operations
entirely for Qualcomm CTIs by wrapping coresight_claim_device(),
coresight_disclaim_device_unlocked() and coresight_clear_self_claim_tag()
in thin helpers that early-return when is_qcom_cti is set.

No functional change is intended for standard ARM CTI devices.

Co-developed-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-core.c  | 62 ++++++++++++++---
 drivers/hwtracing/coresight/coresight-cti.h   | 69 +++++++++++++++++++
 2 files changed, 123 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-cti-core.c b/drivers/hwtracing/coresight/coresight-cti-core.c
index d0e5545aad7f..69d52db21995 100644
--- a/drivers/hwtracing/coresight/coresight-cti-core.c
+++ b/drivers/hwtracing/coresight/coresight-cti-core.c
@@ -73,6 +73,35 @@ void cti_write_all_hw_regs(struct cti_drvdata *drvdata)
 	CS_LOCK(drvdata->base);
 }
 
+/*
+ * Qualcomm CTIs do not implement the CoreSight Claim tag protocol, so
+ * bypass coresight_clear_self_claim_tag() for them.
+ */
+static void cti_clear_self_claim_tag(struct cti_drvdata *drvdata,
+				     struct csdev_access *csa)
+{
+	if (drvdata->is_qcom_cti)
+		return;
+
+	coresight_clear_self_claim_tag(csa);
+}
+
+static int cti_claim_device(struct cti_drvdata *drvdata)
+{
+	if (drvdata->is_qcom_cti)
+		return 0;
+
+	return coresight_claim_device(drvdata->csdev);
+}
+
+static void cti_unclaim_device_unlocked(struct cti_drvdata *drvdata)
+{
+	if (drvdata->is_qcom_cti)
+		return;
+
+	coresight_disclaim_device_unlocked(drvdata->csdev);
+}
+
 /* write regs to hardware and enable */
 static int cti_enable_hw(struct cti_drvdata *drvdata)
 {
@@ -86,7 +115,7 @@ static int cti_enable_hw(struct cti_drvdata *drvdata)
 		goto cti_state_unchanged;
 
 	/* claim the device */
-	rc = coresight_claim_device(drvdata->csdev);
+	rc = cti_claim_device(drvdata);
 	if (rc)
 		return rc;
 
@@ -101,7 +130,6 @@ static int cti_enable_hw(struct cti_drvdata *drvdata)
 static int cti_disable_hw(struct cti_drvdata *drvdata)
 {
 	struct cti_config *config = &drvdata->config;
-	struct coresight_device *csdev = drvdata->csdev;
 
 	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
 
@@ -118,7 +146,7 @@ static int cti_disable_hw(struct cti_drvdata *drvdata)
 	/* disable CTI */
 	writel_relaxed(0, drvdata->base + CTICONTROL);
 
-	coresight_disclaim_device_unlocked(csdev);
+	cti_unclaim_device_unlocked(drvdata);
 	CS_LOCK(drvdata->base);
 	return 0;
 }
@@ -144,24 +172,36 @@ void cti_write_intack(struct device *dev, u32 ackval)
 /* DEVID[19:16] - number of CTM channels */
 #define CTI_DEVID_CTMCHANNELS(devid_val) ((int) BMVAL(devid_val, 16, 19))
 
+/* DEVARCH[31:21] - ARCHITECT */
+#define CTI_DEVARCH_ARCHITECT(devarch_val) ((int)BMVAL(devarch_val, 21, 31))
+
 static int cti_set_default_config(struct device *dev,
 				  struct cti_drvdata *drvdata)
 {
 	struct cti_config *config = &drvdata->config;
 	u32 devid;
+	int nr_trig_limit;
 
 	devid = readl_relaxed(drvdata->base + CORESIGHT_DEVID);
 	config->nr_trig_max = CTI_DEVID_MAXTRIGS(devid);
 
+	/*
+	 * QCOM extended CTIs implement more triggers than the architectural
+	 * limit - standard ARM CTIs keep the 32 trigger maximum so that no
+	 * unused trigger state is allocated for them.
+	 */
+	nr_trig_limit = drvdata->is_qcom_cti ? QCOM_CTIINOUTEN_MAX :
+					       CTIINOUTEN_MAX;
+
 	/*
 	 * no current hardware should exceed this, but protect the driver
 	 * in case of fault / out of spec hw
 	 */
-	if (config->nr_trig_max > CTIINOUTEN_MAX) {
+	if (config->nr_trig_max > nr_trig_limit) {
 		dev_warn_once(dev,
 			"Limiting HW MaxTrig value(%d) to driver max(%d)\n",
-			config->nr_trig_max, CTIINOUTEN_MAX);
-		config->nr_trig_max = CTIINOUTEN_MAX;
+			config->nr_trig_max, nr_trig_limit);
+		config->nr_trig_max = nr_trig_limit;
 	}
 
 	config->trig_in_use = devm_bitmap_zalloc(dev, config->nr_trig_max,
@@ -684,6 +724,7 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 	struct coresight_desc cti_desc = { 0 };
 	struct coresight_platform_data *pdata = NULL;
 	struct resource *res = &adev->res;
+	u32 devarch;
 
 	/* driver data*/
 	drvdata = devm_kzalloc_obj(dev, *drvdata);
@@ -708,6 +749,10 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 
 	raw_spin_lock_init(&drvdata->spinlock);
 
+	devarch = readl_relaxed(drvdata->base + CORESIGHT_DEVARCH);
+	if (CTI_DEVARCH_ARCHITECT(devarch) == QCOM_ARCHITECT)
+		drvdata->is_qcom_cti = true;
+
 	/* initialise CTI driver config values */
 	ret = cti_set_default_config(dev, drvdata);
 	if (ret)
@@ -753,7 +798,7 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 	cti_desc.groups = drvdata->ctidev.con_groups;
 	cti_desc.dev = dev;
 
-	coresight_clear_self_claim_tag(&cti_desc.access);
+	cti_clear_self_claim_tag(drvdata, &cti_desc.access);
 	drvdata->csdev = coresight_register(&cti_desc);
 	if (IS_ERR(drvdata->csdev))
 		return PTR_ERR(drvdata->csdev);
@@ -767,7 +812,8 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 
 	/* all done - dec pm refcount */
 	pm_runtime_put(&adev->dev);
-	dev_info(&drvdata->csdev->dev, "CTI initialized\n");
+	dev_info(&drvdata->csdev->dev,
+		 "%sCTI initialized\n", drvdata->is_qcom_cti ? "QCOM " : "");
 	return 0;
 }
 
diff --git a/drivers/hwtracing/coresight/coresight-cti.h b/drivers/hwtracing/coresight/coresight-cti.h
index 634bdce5cdfd..889ba44ea65f 100644
--- a/drivers/hwtracing/coresight/coresight-cti.h
+++ b/drivers/hwtracing/coresight/coresight-cti.h
@@ -59,6 +59,39 @@ struct fwnode_handle;
  */
 #define CTIINOUTEN_MAX		32
 
+/* QCOM CTI extension */
+#define QCOM_ARCHITECT		0x477
+
+/*
+ * QCOM extended CTI supports up to 128 trigger signals per direction.
+ * Only applied to devices identified as QCOM CTIs, so that standard
+ * ARM CTIs keep the architectural 32 trigger limit and do not allocate
+ * unused trigger state / register banks.
+ */
+#define QCOM_CTIINOUTEN_MAX	128
+
+#define QCOM_CTIINTACK		0x020
+#define QCOM_CTIAPPSET		0x004
+#define QCOM_CTIAPPCLEAR	0x008
+#define QCOM_CTIAPPPULSE	0x00C
+#define QCOM_CTIINEN		0x400
+#define QCOM_CTIOUTEN		0x800
+#define QCOM_CTITRIGINSTATUS	0x040
+#define QCOM_CTITRIGOUTSTATUS	0x060
+#define QCOM_CTICHINSTATUS	0x080
+#define QCOM_CTICHOUTSTATUS	0x084
+#define QCOM_CTIGATE		0x088
+#define QCOM_ASICCTL		0x08C
+/* Integration test registers */
+#define QCOM_ITCHINACK		0xE70
+#define QCOM_ITTRIGINACK	0xE80
+#define QCOM_ITCHOUT		0xE74
+#define QCOM_ITTRIGOUT		0xEA0
+#define QCOM_ITCHOUTACK		0xE78
+#define QCOM_ITTRIGOUTACK	0xEC0
+#define QCOM_ITCHIN		0xE7C
+#define QCOM_ITTRIGIN		0xEE0
+
 /**
  * Group of related trigger signals
  *
@@ -168,6 +201,9 @@ struct cti_config {
  * @spinlock:	Control data access to one at a time.
  * @config:	Configuration data for this CTI device.
  * @node:	List entry of this device in the list of CTI devices.
+ * @is_qcom_cti: True if this CTI is a Qualcomm vendor-specific
+ *		 variant that requires register offset translation
+ *		 via cti_qcom_reg_off().
  */
 struct cti_drvdata {
 	void __iomem *base;
@@ -176,6 +212,7 @@ struct cti_drvdata {
 	raw_spinlock_t spinlock;
 	struct cti_config config;
 	struct list_head node;
+	bool is_qcom_cti;
 };
 
 /*
@@ -229,9 +266,41 @@ struct coresight_platform_data *
 coresight_cti_get_platform_data(struct device *dev);
 const char *cti_plat_get_node_name(struct fwnode_handle *fwnode);
 
+static inline u32 cti_qcom_reg_off(u32 offset)
+{
+	switch (offset) {
+	case CTIINTACK:		return QCOM_CTIINTACK;
+	case CTIAPPSET:		return QCOM_CTIAPPSET;
+	case CTIAPPCLEAR:	return QCOM_CTIAPPCLEAR;
+	case CTIAPPPULSE:	return QCOM_CTIAPPPULSE;
+	case CTIINEN:		return QCOM_CTIINEN;
+	case CTIOUTEN:		return QCOM_CTIOUTEN;
+	case CTITRIGINSTATUS:	return QCOM_CTITRIGINSTATUS;
+	case CTITRIGOUTSTATUS:	return QCOM_CTITRIGOUTSTATUS;
+	case CTICHINSTATUS:	return QCOM_CTICHINSTATUS;
+	case CTICHOUTSTATUS:	return QCOM_CTICHOUTSTATUS;
+	case CTIGATE:		return QCOM_CTIGATE;
+	case ASICCTL:		return QCOM_ASICCTL;
+	case ITCHINACK:		return QCOM_ITCHINACK;
+	case ITTRIGINACK:	return QCOM_ITTRIGINACK;
+	case ITCHOUT:		return QCOM_ITCHOUT;
+	case ITTRIGOUT:		return QCOM_ITTRIGOUT;
+	case ITCHOUTACK:	return QCOM_ITCHOUTACK;
+	case ITTRIGOUTACK:	return QCOM_ITTRIGOUTACK;
+	case ITCHIN:		return QCOM_ITCHIN;
+	case ITTRIGIN:		return QCOM_ITTRIGIN;
+
+	default:
+		return offset;
+	}
+}
+
 static inline void __iomem *__reg_addr(struct cti_drvdata *drvdata,
 				       u32 off, u32 index)
 {
+	if (unlikely(drvdata->is_qcom_cti))
+		off = cti_qcom_reg_off(off);
+
 	return drvdata->base + off + index * sizeof(u32);
 }
 
-- 
2.43.0

