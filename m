Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533256;
	b=inUblNzm+nsBBCf9hjyVDns5M7IOywceZf/M2emrxnAf7F0w0NQmkGB3zguVuNUTNPBK
	 KAXP20Q6WEKesy73YVl3U57uF1v3kYIU7RVMjMw4bexI+JSnrlH9PX9FrQevr33gfgutm
	 7e78hQYg2UeoknMjGGe0WwiTq83Cr3F2t3Wn/84jn8HJg/ix+t0O8hkZfeUyoWgiQBOZh
	 9jA8jGoWsRvTkBSd3DoXDzSZ+T5Wn5prW0unba0g/6unolTRFHqtkUnvuU0tRvygQ2P2O
	 BMJpYxA+t+NvIyp2WQCh72MfEwRqUU/tO3viYLKQdwJ+yjaYI0b2G7bqNlVrYTVms3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
	b=FE4JYvVO3zIBgODqWdlwdp2SzanpcC0dMJD8koeyttZC7bfZp10Pe76GBx2tudXg62gX
	 mH6oo/SgFzitaPIfLK5NY4dRzIKlmxzQuoEhCVLkfLiDR25YAm+iBCnAGxToPTU5FEtGy
	 gctn5Vz28MWQ0rERfTfGYizrxZZ90zcrG3cwMIH5ZmTn+BF1Z0ZIOjCpXjn5FOweduJ0g
	 VBEP72ON0RBfmZ1bMY5o9rwtdb70Ow4DHV1lmbMJq/24Crg2BSnn3qTslXPsBO/8LIrj4
	 4hLKBPkOot9rQQqg9MKkOLEwzyuvq7SG15rTfKiVUa9x2F/dECgxnv0IQUjUcXgcZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7462E606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7462E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtXtB6i7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sgy9XD5s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMEMQ1264198
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0+7wVrBGj4R
	imAiQh09q9elJf6rH639eITLRawd7bpA=; b=ZtXtB6i7J5HZlswurrVhFIv5nca
	Bw9YY5BkXzw04X4CQrtej7KTF3NCYmvfcCY1XV7DnstBfzR9f/3Ib+E0ICqGqK8e
	7vgaxkmGjSatx8U4DDLDDlTy4JB4iHW/HuUH1NejOG5DXeKRXNbbDy+/ee7S+vnM
	1hWsGt0ScKeGU1MkKCkHTqyKDHGl8kyEwWyPoG7TRZKQ1ZtIsTW/ELGmic6bBv3Z
	zxFUZF19s/tF/pgWpBMUNpaw053axkhTqpYo9xM0EJpUwGjqoc3avOnxtboY6Je/
	P8gLUHyGPyblKOwgiIfcSUAsV7DSmTxN+2JtIzC062rQs/ZiS5aJ+psNzmA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310cba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so18193895ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533254; x=1798138054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=Sgy9XD5spqgGq+aVs0lvzNfwFYmEWNXOQzdGzWMJSPR+JHQU4IHxHvKYEEOkvOBrFw
         tZ27N1JM3DNJohlbVc/RtCyxDDliL0uBzD+lS7FejAfsyEkl7G8HA8oVVqhN9CigFWwO
         r22YitPEC1Aqwb9f0GC79KEglcvNy4KOkIvw4Df+CaacupGKhy5hFqEi3t0CdQQoGH/k
         rgGhzncWNw4dPenHxAGgW/tqlkh+aSf7X9NtEWofNfauJjio31A0Ob1WdsFm21WDlIqP
         CNWbb8S9bLfgW+o1kq+mlgUgm/zo1DDQ6qBjaRv3m1ABNEKb6XUbyS7YXmYJWTdcTlbq
         JGGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533254; x=1798138054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0+7wVrBGj4RimAiQh09q9elJf6rH639eITLRawd7bpA=;
        b=mZpxwBrXoylw4f7F1X0oGzJamF9KTWoXvFJac4laGxKikLgI9ko5RIS3rkU7tjVPws
         b+yar/u3OPnCN2lw7tbEFeF0B8+v/IvQw+JLzc294BEKdJ8Fw8Ew5x1YfpuyR1Xpl1qx
         461n78onlhhMYRB2cPGWHy+wsUI99DqMFMPEma5D36WtTPtPFjMFxRrJgIOsueUiG2f5
         F/xMtsjPD+/8TLbyoutHg5Zg5NUYPKJz2/Cw6t1h+G6dpSBEBuxk5DAOgv1i77VxvrnX
         59OirbvmzZlYg+3zO3/HPEAkeUoMgqVz7sHTPDX0KEHtAvVrkfMSfFJ/yDSQCwEVn/k/
         AeDA==
X-Forwarded-Encrypted: i=1; AL+hErHmKeJJk05xSfwvW8cxADx57uD3R9LwOXxyU1golNBDK3eC5rQgipI+QC1u0be+JVmkMN29lZui4EvGPfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdFxf4u0JsLPPWrmudB//3+kezMs2R8n++IRCMSJEWgmf3uplC
	quC0vnAfIH1u1GNNvwjcaeZu/e7gyun2GfQ7ynUiO9ach86GGa/Cp9puPOmaUv/2fwDcjc3BsXg
	qYpLtjJWoa6hBvlsIcTdPB7kuNbTgQvSyyRJBNjs8B/vvO9ptogQBdtvA9llyh+fwczQ=
X-Gm-Gg: AZFdTZcL6/Y8b7+a06jsb3Xy6qX00Od7GoZlR7LpS61h46VXcdPpJ+ptkriaEyMnZwy
	rv+taYCcpABlbyTlkbWdYqUI5HCGp2MEX6UJY/lV6dmm133ZYqbBtrx7up78AMzInDIwwnQLRik
	H2BzJ/EPRZE6rfonJfVzaysC/nTFewoEa+Dy9LMip+Cg+D4ISqVXL3tcrcIVSC8qi/vIh7o29xI
	JBJPE8TQTNdjVAreqXFdCjYjHbPOmxiTQbASGWwnZRzYLAEgGWuQGukuIQZFVZkH3sTGobGseAc
	PqgGvXoXkm8quVBdZf5O9ErWZHEdgGS0wcq+aZapBnHSuvrOQwvUo6Rf8pES71eHzfvozO6HH4q
	RVgeMhw8YaH1P1n1uFObbB4hL63StMEeCrt3I+rlNSZkcOZUTzmhT3PZuluaiyhf8KItSGn+QGQ
	g2eFhzZGuOgXDW
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14357355ad.6.1797533254309;
        Thu, 17 Dec 2026 10:47:34 -0800 (PST)
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr14356975ad.6.1797533253805;
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:33 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 05/36] media: qcom: av1e: Get the interconnect paths
Date: Fri, 18 Dec 2026 00:15:53 +0530
Message-ID: <20261217184700.2460913-6-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5BttblpW9ypV
 wjjUFLcOfK7VJxvitz18FLdnHCVPADK0Ln3EfHj/LhAABSQAqHgTPJd0k0OyfYa1qmHYJAkZSvM
 Lu8KAB8eX0KWtbch6wAyWW07eKFrd0s=
X-Proofpoint-GUID: iGlFDXwHkiFIEFAsq92NniGjw0RxI-pT
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242e47 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=uK6bkYECGZ2e_7I4Au4A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1TGmY2XHAHYS
 mowief+agEUGcxjrOj1+OXAd3rCZY/5ST12+y6xT73g2tEoDutrF9s9nfmMUbqMQ96ejJuzk7gZ
 AA5gOZMpmTA79BL31527WneeHNZMMK/czcPH8arcbPA2KBfQlA4mTWyLkqF2MZ8FbV3go+BETmh
 baEI3dJYlI7iST2l1R2mRJJC+fcDfKK2jKlH38apSMbec1VZzvdJP70E30EwAMSkozGSUeYJi/k
 eUMSaruU7MKUcqAWeYGeS9bwkDVnxSwdAtr4V9onqDfOO2/YpxYqePMrXTb8i3/TtFpFiNf8vDO
 1Z91Ogd5nCnG/lybUpZZVauNo9SsE3PdHMmPa0kQHZCbhbdrUyf5wtm5jWxW1iwDyAuuSmCtDw2
 2fIpLVhMB/8HxnUFn+y9dlKvA+OkYVK+T2tVrYRSn5H1iUu5DU2cXZWUF85shieIGp1SmoSCOWN
 VlPP6/FgqpfdEzKikXQ==
X-Proofpoint-ORIG-GUID: iGlFDXwHkiFIEFAsq92NniGjw0RxI-pT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

AV1E has two interconnect paths: cpu-cfg for the register accesses and
video-mem for the DMA traffic of the encoder. Get both by name at
probe.

With this the clocks, resets, power domains and interconnects of the
binding are all taken at probe. No bandwidth is voted yet, that comes
with the power on.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  | 10 ++++++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 18 ++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 598b8d25be2d..3b26cdbeb9a5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -10,6 +10,7 @@
 
 struct dev_pm_domain_list;
 struct device;
+struct icc_bulk_data;
 
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
@@ -17,6 +18,13 @@ struct device;
 /* Block resets, named in av1e_reset_names[] */
 #define AV1E_NUM_RESETS				5
 
+/* core->icc_tbl[] index */
+enum av1e_icc_path {
+	AV1E_ICC_CPU_CFG,
+	AV1E_ICC_VIDEO_MEM,
+	AV1E_NUM_ICC,
+};
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -24,6 +32,7 @@ struct device;
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @icc_tbl: interconnect paths, indexed by enum av1e_icc_path
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
  * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
@@ -33,6 +42,7 @@ struct av1e_core {
 	void __iomem *reg_base;
 	void __iomem *ubwc_base;
 	void __iomem *ps_base;
+	struct icc_bulk_data *icc_tbl;
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
 	struct reset_control_bulk_data *resets;
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 7c8277f6ec6d..5e414890ad72 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/interconnect.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -13,6 +14,19 @@
 
 #include "av1e_core.h"
 
+static int av1e_init_icc(struct av1e_core *core)
+{
+	core->icc_tbl = devm_kcalloc(core->dev, AV1E_NUM_ICC, sizeof(*core->icc_tbl),
+				     GFP_KERNEL);
+	if (!core->icc_tbl)
+		return -ENOMEM;
+
+	core->icc_tbl[AV1E_ICC_CPU_CFG].name = "cpu-cfg";
+	core->icc_tbl[AV1E_ICC_VIDEO_MEM].name = "video-mem";
+
+	return devm_of_icc_bulk_get(core->dev, AV1E_NUM_ICC, core->icc_tbl);
+}
+
 /* Names from qcom,glymur-av1e.yaml, enabled in this order */
 static const char * const av1e_clk_names[AV1E_NUM_CLKS] = {
 	"axi",
@@ -158,6 +172,10 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_icc(core);
+	if (ret)
+		return ret;
+
 	ret = av1e_init_power_domains(core);
 	if (ret)
 		return ret;
-- 
2.43.0

