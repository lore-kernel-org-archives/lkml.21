Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635214;
	b=JJ9agB08wHxawbFn3xMIXLqHmxUniKnORb54ozjty78/EJvDxT6NR804LmsTjD8xHVW9
	 2TCpXvlSRz9YzINCtBJXEC8exz81fc1J3NsKSocYahlDGZxGTuz4AEyAQlyU07B0rIhw9
	 uhKTtvQVIZMZ6uBNEwtzQ/JTVc5+dxqoqL1lN/oDbNZs1a+wxqfS+fKdsxhCYAa1RXy5X
	 GaS33BfeGfu8c8L4ZddGJ61vAMjJetta8n/pjeWJ+lvMNG/m8yfH0WIju3/6bhvGVfzai
	 R6jegZ467EkIp/A9+azoA1bVllPwrzk53uoPlfvTPPFT18nBjx3qx/QW2JV47IMfatA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
	b=sRM7G1q7o4kh6yhsfGl9m9r5RDHMUE6bJmxhFi9UIOrR2ojGVGO3DTG7JFHU/+wD3Cha
	 lbGl3q9fdyyLCuh93CQIa3cBnreAE5E93AXSZdfEhpLowgcUamC6zuOCHBu4YJm5J5vyP
	 Bh6g53/M/1OERtfPbHAmotUALMnhoOuZLbUv7sbgIOjvZrFac+jTXrva8zBoNnCIZm6vY
	 GCSV3AKtDVO3u2LKaSIBLDHTcdmSe0hoa+e4BLWhV2jwlLkenj6LzlJXMVhDzN1KUyA7u
	 XRXtKPDUgtX7Gpw1ynloOW7MMvuZTzmdtDHtIqNB+X4vCkVG8XaV2PsPtjjYwSemZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9473606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9473606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR815106695
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=; b=ZGsphQOsMHc6qv0q
	oILnE+M7Vgxco5+oCx0gtEV1KoR/b5Hxf9L0xMssR+6Sy3gSYwIhc61mLPxMKC7i
	SD1I7WtJNMPDD9L5feGfVwfQfI2GdCbPa0tniqt9Q+8xcNunvQD97AQ7dL639tNJ
	sZmSN/pF8s22H3xcwjmBaNf7ANtYkEAm9L7Czgv+SiDU9UoGov4WMP6hTJg8rhcu
	24dkc1AyC7qLAswsji5cVV0kcotZpqR6klMYVQ0YQXnNGoIBBFr1YHCly9S2+DoI
	XoMktLNcaf/UTc6d5qgAPZWXqo+lndYc6dtZ2HXx+PpxazbHbOd2ISmV5yW+xShD
	gsx/9A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjusf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:52 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1840dc0f2so358786241.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635212; x=1798240012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=etHF5qPTWpL0xIIjsDVxnxnPPBEXG6ip+N6PMCECrhoF7AnrSVauhvUMW7SPgH6xZv
         xsMypmpw26u984YfCmaqAzRLx0mFrCiMQmOJkBGZ7yKibPqJudBWJYTh4d9lQYWRQOz/
         M0/KNDM7CmBiksJysC8W7NBxf0xCP3eTFfuiP49Xk01RPA+ImQXbXVoR96h2mk6m0rxR
         TzNfhmoX5OntDhmJFcnF3D3W0HbJW6vC4Mp9K4umVW9FIaXhfvEHXG3hY1wWPYuqe3jo
         ZXVoLIdqfkJzbLV0jVTc/SbaFEpv5onNw9COtLQN1qzTC9psRETTGE9zIsTXNzXr6Ksf
         HE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635212; x=1798240012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=u1Fvq6vSDBxic71GmHSQe1i6QaN8TI4XeEk89HlHPE1PenL/DMxSAwKRuGjX4/8pcd
         i2AAcDqXFn5wV7XtI9QVOE+M7oWdvd4i+BVS/vT8XQkBfB1tRKuTCt56vB+0/Q69mILo
         6+Xx93H+CSmzF0/zRyJWVNn0T2+JFUpQ0B6wBmT2yN7TVzKJ/PEHhhg028efUfPiff/p
         quCffGaJax+i9E+V+wShh26WtmlIJddyUWOYxAqGCCi3lDe1WV7IWA+mG2uoRDNxQ3/E
         nUjlS9VeVwyBQc1gRcnGkRTia3/7ZIXaIS9YhVZP0SdWKmCNrNo0668cgNV4Wx1Kyrg5
         Hudw==
X-Forwarded-Encrypted: i=1; AL+hErGsg8xhhJM7w6sPpkBAqB6/Y+FLimvzSxvJCpt5hlKZLADTn2LIZdsjeMt79Ys8XmMEcX0n/H6KhA4k+Hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYVGJL45Vrgzr6wmr+hPhjdCnjsTHS8pqwA1GKOfmSlw4iQ5yH
	lIbUdTCbzsBnGH5yNPjDRcBD43Ger9VOBPdhgeK7Ay8KccyoDsizW8h/foeGIQXS4oBnzMvVwJ+
	XMz8rkVRALebCikom2CfOh9BrI/cbilvexyx9npOJpTEYVg/BAVVmExTu2/W9pTvLooM=
X-Gm-Gg: AZFdTZcRPLxc6cbfgiadmrQOPeQmKskDz97ixN+715mSpAksCw3bvTxxLQx3bxS0BKM
	g1l6kA5IuIvGX6JsbWiIHg0LfPvNv5Q0kHbAYDqLxQgDn86b/SSMhZDQV2+VTOkvawv6apDr7YD
	9MZwoXQdjGAOIBpwyWJcV4UTQzEGjeLXSfbGk/UERqn6EicGS48rgtXBwDBQje2xacJTIqy+BZS
	gPoGtT3jCBOcOjT+obByblrxdsvDP4uE45/2l7xCM6FaM/xGf3W/Cnu7+G5f7ofPT6wabO5MjV7
	r90BzIu2xxQX5VYe8K+RTOtO69ykiacZK71UNeJU7zdPZOrbrjlUcalaIaN+rHlfDt1wegBDOQC
	KkL+BWui783vETyJ6y5dRRw6KKl9mbQyIFYHRA/9TXP2CGwDzC04nT6zkvnZb2pVUUnCcOeBwBE
	AYdMYQtkRMXnB9HQngSnv48TJwfD5jP2o9bs1uIe2Tmy7qrDxV+5y+Z+smz0C75lPSd82nMSAD
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66816137.14.1797635212047;
        Fri, 18 Dec 2026 15:06:52 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66783137.14.1797635211574;
        Fri, 18 Dec 2026 15:06:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:02 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
Message-Id: <20261219-cpr3-gfx-v16-18-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwnVlZ7gUGQzcOzF14NVy33apc56bPgSkLEt
 HOUbJ1eaAqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JwAKCRCLPIo+Aiko
 1aOEB/0SLyr0M+mVObJJ5H8B3k1jwCVXLmLBIkydgyldoRf+iIrx8gkSa0TpDcWphB17jA5zNfh
 BiMz0c2KQH6Ob51jd5wsFX7R/JqyFLN+/9sIgvVBZiBsSV4nQaMxzA3UhMBKFRDC7v4tohCR3CS
 pek3MfcvZWl5THxl0xwz+h0wzANOmfozv4ZTwg3cOwHZc8ycCMHTyIEfQxUfUs8v0D7lnp3Fcbo
 NyQGkfSPqK3QMGwGA/rqlRJ7qzV0ZywtTxgOeyE+Y184kUjgMlF2hJ1OXWeMHLUZPQh3c2yjokp
 FSK/X0B/lWb9xnBMyHZ+pQ3K/wSagclkLp/tlFbdnTmJtyMc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: orSw4JY5X4OtSJP8amkCLTJtRE-RmhAK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX79Zp/cAiZYyJ
 Cs6uumGWr0lGVN7ayQdgkHilRb+cOv8hMAZJxgoeWEQtsgXZsYZFRdk5q1Wz1wT6BIAeHiW0Axt
 TM7/ihWhg5ZewcHhniJPIuGvxq3TZhsGyEMYP88a1owPlJ7E28OUpbOxI/ZKoasWRH9HlVcnyWV
 V7RTphO+hoeDPDrjF/+uT62L7FVLJG4bBWfRSNSw128kTDvxoQqhqhIJTiFPcqGDrHreYWMRJJX
 6X8GNSnG/kfQsYW1wfmyqcdq8SRbHxlZ9qCP2d77uOJn8lQRWTNMRwp0OVsfAsyvV/GtBpiFthT
 9DMeF88TaCRrgTLWK99KX1VTp19p5n04wX85L1ta+fchrdDT28Fy6zKge1vF6C263wSieBq2nCM
 d08kHUUZFjHX+pm6uH1Mafm5uWNvO3sLvG6M5FUyv0x/xN/PXDbILVU+2HAbBKqviNf4TvMxjfX
 sycF5H1BaMyIu8pOG3A==
X-Proofpoint-ORIG-GUID: orSw4JY5X4OtSJP8amkCLTJtRE-RmhAK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX52A4LlBzPJ5Z
 i16UgxeNeZmYjroMfzYadNc1YIr/j2DHWH+yNxpjA8LmMEvmK5B1m17XPLbeKl1rgKBhg0ZsuxD
 fTIinThqcw/NLiFbUems3MNDFnPb5po=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc8c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=JQlAjZcjFW7O2yE0KxwA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3

