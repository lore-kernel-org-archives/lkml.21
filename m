Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294288;
	b=y3y6gmq2sPpCtXC/jkMXxyH8popVElpyc1z/9YDG5q+Yff394pn9OiqHymdOldwvEggf
	 oEb1Ev159cuW0mFujLSb9na8Sab7f9lq2xZAJyt7mpLs5N+exNaz+doDMUJhWQrprG3Yh
	 CD373W/iT6C/UEi8Vl3a6WjOHOs6qW+ed5OoxcexVLsgzKzz8HdV3bsCP/2sVNiJMEOjY
	 CdbCa/Ib36Z4TEIy5jLUsCa1dhum0P2iQNbLiayn/TwZCaxCHZ+gWurIHX4dWFJYUSGlh
	 mo3QXDEm9xErsmY/zJB5tj23K0UEfJUZasUBcmTrmrsaJAZ7UuD/NdlJPtaQqEbQW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XBxDVG2NDeVlfDsfqpqiGDgwc3d0HS9BQ5Vblifypko=;
	b=49jjdB+9E/4hhzKObZALwSAo2FNbWF6F/sjPae3pOsaaJdaMIgvSPLptjlZ52kn6CPtZ
	 Z3PPH8QUw2Z7PQzw0QjuF7qgFPRUV54k1Q2dRB/lM08h59aDFegjgwnYR8/vlQ9QF7rs5
	 iYLUR9jXsxXnronGvLboZFOxhYzsWDyAMkzm6umG3U/x/jHX8OKR+a2vr2xWsq/TR85qX
	 9JhYjaFInHWLhkW0Djj9lR1RsaH8EKW+iMd2KBvAA4quS+BHv74+Mhg4jw2wHIBLMS0Xt
	 SeLxKZDzhAYQX+ItehCUajEiVKVux5Mj6odGldebvQhojqmoOTkF/CkvnhL09k8ekDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fmFWwk/L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5IhsI00;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC194606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC194606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmFWwk/L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5IhsI00
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGA0V1683689
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XBxDVG2NDeVlfDsfqpqiGDgwc3d0HS9BQ5Vblifypko=; b=fmFWwk/LyYf4ezIb
	1/ClyaQZ8wC8iBofPXAkMRDplRv5zTNJ5ZLtwHAWiPtF2f7FQ1OnxCbngqnQx3um
	rgoKbwb3qdnfS+jAbcDWH0e5GSuCkuUJqYO47XWfjQDItVhwlX3D27frLuPx76ba
	VsWn2NjR/5SA1MfDSi0Y6C1n+4gAAAdhaEi4bbnHYnjbYyVpu6y1Wyd96KqOrc/5
	E/aipu1Nb4nU6T+7esZXzmd7K2Or2pyufSdmde3jpSWnssMp7OWUsuzG91/EA0Oz
	IUzDvltQHIlrXrIoOuad9aompiQYUsYxPCm+05aFt2K9wIOKYLsAF5/63u9fAiM7
	p6v+1g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur4dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:38:06 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a59717b0c0so9707298b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294286; x=1796899086; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBxDVG2NDeVlfDsfqpqiGDgwc3d0HS9BQ5Vblifypko=;
        b=E5IhsI00AUc91t3iim+bUQeZ3CHVfdqhavLbpJrdarFyENgvGfzlQx02iwIZN1iB1G
         Zu0yarXE6bg8wdeaMSOAeHm+BMTbpg06dgNvOu2QJ0BIZDP96nwjTdf91tvRVHjI6xIa
         8bACX4nnN2By6Rz8Bdv1wl8+YQqL/qbBrCFdJ2DEO0DdmJmT6R2MdCu2qulS7UNBNiTZ
         6FyYcIobu+uEltp7w19CJCVMBqaCtVqW7822Mpdp0cuDp/Y0KwmL+xuIatT6AC41fsux
         qkzW5jBJ3QSyOxAPIXzjQ7+lfOGfryTBL1Z4jzhtbgv+lqGYrH+HQvIZ6XYVVeeg8uNQ
         O3CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294286; x=1796899086;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBxDVG2NDeVlfDsfqpqiGDgwc3d0HS9BQ5Vblifypko=;
        b=VHba0WnAkWuXORrxyLjMEn3YX3HnAmbNvv6CLe6kpFPO61Vi429oxvJenJOdeLNAOI
         H+WBVdAEU2ZGGXgjHet2kxhnRKH3suJjS0R8wutlfNRPo0RdNtdVEC/uJnTBRYaNC6Cn
         NGOctOUI4I5r0jLFCUPKwm1k80IR1V815bT7JVXi2TD4IsnYBvsL6G6fcvmPeJ6De3Yb
         RaYDkcjt2+R9WfZFRcKvVoKxoTsZtvjyNCYvE7NjCeaJCyyJOTRYvTjU2zd9nFPuAEUP
         5UawmQPQxdNQsuj+/RgqcxrrS7d8Q34iMUfhqBdURWl5ze/QIgnRUMhJd+FfjOa1FN3Q
         h3xA==
X-Forwarded-Encrypted: i=1; AL+hErHYHIcXEwBsOIyr5IHDLOIO0EEA+8/lBn1MuWcR3+dKLkGgNA0HooBA08ppLFskl3OPJQrLoOSNYnruHH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fPORP0+kNWzKqhaXUpMTLyQNlRRUEBR7hyIG/RW7zKkcjFmUf
	wU3rOMGjlyvg5EHAbObVqzeFTwNAElAyIu40ERFxRIy+goY8r1DYtKr5ln0cqoSCn//AdvV0Tfm
	6XSRtNeHEi/wd82tIXYm+V9LfagEj1xINoZE97zHp5AmBlBKfyxJqjbLAQxS0tnyL4K4=
X-Gm-Gg: AZFdTZcobdRGmBX13nJVKGCPzfmZjEGv1xo+rvn2fOvj9G7SJA3HvrDg8U8vnVTXFb6
	agjnOwWCi7DCUFDYpXTtoh8UITWyOKvUGGLDz4rUECodwwSzU7R7TPYrlcsZjKdtaNPgkAaHxn5
	ARTfzGofLSFc8z9j67JpURml+eJ5aqdD+eWJahsgxx3oh0q0/2iPmASKfoSbWxZq8wndeScPMNJ
	WYRl3x+JCXl1OOzaGmB7sQTalT5YQ6qsWL6LAYKOvuJn3c/gW5xsatCx8vUwb3PolEHrG0SnaWg
	6FAfOHM1YiadgivtxHZstSTlAyrGo0QRk6xtCl/7EkKCIcXHdqAc3nbb4KICPsatEXfpd+5Gn+5
	4BiT4r6u1Q9yUI5ri5WYB2RZpG9QzppnGrqGC5DJG72lQOZoIPGP9lrikL76PU+aySdNFlGRnrO
	Cv
X-Received: by 2002:a05:6a00:4189:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8c87ded5130mr42984148b3a.59.1796294285772;
        Thu, 03 Dec 2026 02:38:05 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8c87ded5130mr42984085b3a.59.1796294285045;
        Thu, 03 Dec 2026 02:38:05 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:38:04 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:20 +0530
Subject: [PATCH v4 10/10] phy: qcom: edp: Add Nord DP PHY support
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
Message-Id: <20261203-nord-drv-dt-v4-10-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=12502;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=9pRADK3OfRllLHGJFZcYSPfipPP8xF70jsSdMRPaTbU=;
 b=DOffAySbU4shAHrkIjf020CJwQw4a/UhjS/YLw0ZEkjRbAJdNrT+HNsqBDvdD1GzfOf7iLHIT
 tCqkL4Xjv3zC/osBcPnv4MvxvWo/KiOBEKX869l7BJLnbeNl66TsIVb
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: Wb-kpsHk5L5Ia6KCqfPdpwZb_ogEl3Gn
X-Proofpoint-ORIG-GUID: Wb-kpsHk5L5Ia6KCqfPdpwZb_ogEl3Gn
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11468e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tLQfL87xQJ0Zpv4pFQUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX3LozfsMSQ8UE
 CrhUSb9WngP3+DMmVXpk+hL7INzPjk+4n/T1tMwHqtdhQocBNk46tO36vpkIxkzULtS9fiTivlr
 h/0dWxtwdYHTkXyhgWdLjy57PhrPYG54T0S1cMKVxu4Yt35lpZx7gxhzCRRUL2xdpGbdfV/oROg
 H7h/YSI6vEtWaP88DRfsftWivGUxVumyAXsUYpFqpy5XVH+eFQ6TWor8KbjewoOOgBLDPX8WGYM
 4Tkr/cSSCZiiZHkhoAZ5jpDR46efifQEjkpBWrOxMT7OcnZ4tuo6fSQc172LlHXqgzoosiaP0f4
 V2YjJT3Fo5e0F3D5RQ6nE7uGVeoP7GfaHMc07AofdcIK65szIqp6SWohiOTRz1bl8MWbvpmNI1k
 7FaSCSeSyz+vlrFs4PENjLTezB8T9myr7nNtIsv3e7CXyVb2yANb2ux7xqi4wVsSPFf/GiFVnb2
 f/JYmv8GwMQfXJ3k2MQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX5go4JP4WM30r
 3qzKcAVf/v6we600aBJeNpx8hcka9b7+TsxkJXgYhHTqw5bL+5wRbP5B7q7Ngry4gLLwOg3eeS3
 El5PXUGiKNbzyCW5zUIDoekQQcBa7dg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add DP PHY support for the Qualcomm Nord SoC. Nord's QSERDES COM block
shares the same register layout as the v6 QSERDES COM, so reuse the
existing QSERDES_V6_COM_* definitions from phy-qcom-qmp-qserdes-com-v6.h
instead of introducing a Nord-specific header.

Add SSC and PLL programming using v6 COM register macros, relocated COM
status polling (DP_PHY_STATUS_NORD, QSERDES_V6_COM_C_READY_STATUS),
voltage-swing and pre-emphasis tables, TX resistor and TX band
configuration, AUX/VCO tables, and the qcom,nord-dp-phy compatible.

Make com_ldo_config optional in the ver_ops dispatch so Nord (which does
not need LDO programming) can leave it NULL without breaking the common
power-on and set-voltages paths.

[BK: integrated Nord-specific DCC handling and link-rate-specific
AUX_CFG2/TX band values]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 310 +++++++++++++++++++++++++++++++++++-
 1 file changed, 304 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 11d9d55b1e73..44b2858b2db3 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -385,9 +385,11 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	if (swing == 0xff || emph == 0xff)
 		return -EINVAL;
 
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
+	if (edp->cfg->ver_ops->com_ldo_config) {
+		ret = edp->cfg->ver_ops->com_ldo_config(edp);
+		if (ret)
+			return ret;
+	}
 
 	if (edp->cfg->ver_ops->set_voltages)
 		return edp->cfg->ver_ops->set_voltages(edp, swing, emph);
@@ -1142,9 +1144,11 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
+	if (edp->cfg->ver_ops->com_ldo_config) {
+		ret = edp->cfg->ver_ops->com_ldo_config(edp);
+		if (ret)
+			return ret;
+	}
 
 	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
 	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
@@ -1521,6 +1525,299 @@ static int qcom_edp_phy_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(phy_provider);
 }
 
+static const u8 nord_dp_pre_emp_hbr_rbr[4][4] = {
+	{ 0x00, 0x0e, 0x15, 0x1a },
+	{ 0x00, 0x0e, 0x15, 0xff },
+	{ 0x00, 0x0e, 0xff, 0xff },
+	{ 0x02, 0xff, 0xff, 0xff },
+};
+
+static const struct qcom_edp_swing_pre_emph_cfg nord_dp_swing_pre_emph_cfg = {
+	.swing_hbr_rbr		= &dp_swing_hbr_rbr,
+	.swing_hbr3_hbr2	= &dp_swing_hbr2_hbr3,
+	.pre_emphasis_hbr_rbr	= &nord_dp_pre_emp_hbr_rbr,
+	.pre_emphasis_hbr3_hbr2	= &dp_pre_emp_hbr2_hbr3,
+};
+
+/* Nord DP PHY register offsets (relocated from v8 base) */
+#define DP_PHY_TX2_TX3_LANE_CTL_NORD		0x00c0
+#define DP_PHY_STATUS_NORD			0x0110
+#define DP_PHY_TX_LN0_DRV_LVL_NORD		0x00e4
+#define DP_PHY_TX_LN1_DRV_LVL_NORD		0x00e8
+#define TXn_TX_BAND_NORD			0x0024
+#define TXn_DCC0_CTRL_NORD			0x00c8
+#define TXn_DCC1_CTRL_NORD			0x00d0
+#define TXn_DCC_DONE_NORD			0x00e0
+
+static int qcom_edp_com_configure_ssc_nord(const struct qcom_edp *edp)
+{
+	const struct phy_configure_opts_dp *dp_opts = &edp->dp_opts;
+	u32 step1;
+	u32 step2;
+
+	switch (dp_opts->link_rate) {
+	case 1620:
+		step1 = 0x83;
+		step2 = 0x02;
+		break;
+
+	case 2700:
+	case 5400:
+		step1 = 0x18;
+		step2 = 0x02;
+		break;
+
+	case 8100:
+		step1 = 0x5b;
+		step2 = 0x02;
+		break;
+
+	default:
+		return -EINVAL;
+	}
+
+	writel(0x01, edp->pll + QSERDES_V6_COM_SSC_EN_CENTER);
+	writel(0x00, edp->pll + QSERDES_V6_COM_SSC_ADJ_PER1);
+	writel(0x6b, edp->pll + QSERDES_V6_COM_SSC_PER1);
+	writel(0x02, edp->pll + QSERDES_V6_COM_SSC_PER2);
+	writel(step1, edp->pll + QSERDES_V6_COM_SSC_STEP_SIZE1_MODE0);
+	writel(step2, edp->pll + QSERDES_V6_COM_SSC_STEP_SIZE2_MODE0);
+
+	return 0;
+}
+
+static int qcom_edp_com_configure_pll_nord(const struct qcom_edp *edp)
+{
+	const struct phy_configure_opts_dp *dp_opts = &edp->dp_opts;
+	u32 div_frac_start2_mode0;
+	u32 div_frac_start3_mode0;
+	u32 dec_start_mode0;
+	u32 lock_cmp1_mode0;
+	u32 lock_cmp2_mode0;
+	u32 lock_cmp_en;
+	u32 hsclk_sel;
+	u32 code1_mode0;
+	u32 code2_mode0;
+	u32 core_clk_div_mode0 = 0x14;
+
+	switch (dp_opts->link_rate) {
+	case 1620:
+		hsclk_sel = 0x0c;
+		dec_start_mode0 = 0x54;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x06;
+		lock_cmp1_mode0 = 0x37;
+		lock_cmp2_mode0 = 0x04;
+		lock_cmp_en = 0x04;
+		code1_mode0 = 0x8d;
+		code2_mode0 = 0x27;
+		break;
+
+	case 2700:
+		hsclk_sel = 0x04;
+		dec_start_mode0 = 0x46;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x05;
+		lock_cmp1_mode0 = 0x07;
+		lock_cmp2_mode0 = 0x07;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0xf6;
+		code2_mode0 = 0x20;
+		break;
+
+	case 5400:
+		hsclk_sel = 0x01;
+		dec_start_mode0 = 0x46;
+		div_frac_start2_mode0 = 0x00;
+		div_frac_start3_mode0 = 0x05;
+		lock_cmp1_mode0 = 0x0f;
+		lock_cmp2_mode0 = 0x0e;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0xf6;
+		code2_mode0 = 0x20;
+		break;
+
+	case 8100:
+		hsclk_sel = 0x03;
+		dec_start_mode0 = 0x4f;
+		div_frac_start2_mode0 = 0xa0;
+		div_frac_start3_mode0 = 0x01;
+		lock_cmp1_mode0 = 0x17;
+		lock_cmp2_mode0 = 0x15;
+		lock_cmp_en = 0x08;
+		code1_mode0 = 0x14;
+		code2_mode0 = 0x25;
+		core_clk_div_mode0 = 0x0a;
+		break;
+
+	default:
+		return -EINVAL;
+	}
+
+	writel(0x01, edp->pll + QSERDES_V6_COM_SVS_MODE_CLK_SEL);
+	writel(0x0b, edp->pll + QSERDES_V6_COM_SYSCLK_EN_SEL);
+	writel(0x02, edp->pll + QSERDES_V6_COM_SYS_CLK_CTRL);
+	writel(0x0c, edp->pll + QSERDES_V6_COM_CLK_ENABLE1);
+	writel(0x06, edp->pll + QSERDES_V6_COM_SYSCLK_BUF_ENABLE);
+	writel(0x30, edp->pll + QSERDES_V6_COM_CLK_SELECT);
+	writel(hsclk_sel, edp->pll + QSERDES_V6_COM_HSCLK_SEL_1);
+	writel(0x07, edp->pll + QSERDES_V6_COM_PLL_IVCO);
+	writel(lock_cmp_en, edp->pll + QSERDES_V6_COM_LOCK_CMP_EN);
+	writel(0x36, edp->pll + QSERDES_V6_COM_PLL_CCTRL_MODE0);
+	writel(0x16, edp->pll + QSERDES_V6_COM_PLL_RCTRL_MODE0);
+	writel(0x06, edp->pll + QSERDES_V6_COM_CP_CTRL_MODE0);
+	writel(dec_start_mode0, edp->pll + QSERDES_V6_COM_DEC_START_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_DIV_FRAC_START1_MODE0);
+	writel(div_frac_start2_mode0, edp->pll + QSERDES_V6_COM_DIV_FRAC_START2_MODE0);
+	writel(div_frac_start3_mode0, edp->pll + QSERDES_V6_COM_DIV_FRAC_START3_MODE0);
+	writel(0x12, edp->pll + QSERDES_V6_COM_CMN_CONFIG_1);
+	writel(0x3f, edp->pll + QSERDES_V6_COM_INTEGLOOP_GAIN0_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_INTEGLOOP_GAIN1_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_VCO_TUNE_MAP);
+	writel(lock_cmp1_mode0, edp->pll + QSERDES_V6_COM_LOCK_CMP1_MODE0);
+	writel(lock_cmp2_mode0, edp->pll + QSERDES_V6_COM_LOCK_CMP2_MODE0);
+	writel(0x0a, edp->pll + QSERDES_V6_COM_BG_TIMER);
+	writel(core_clk_div_mode0, edp->pll + QSERDES_V6_COM_PLL_CORE_CLK_DIV_MODE0);
+	writel(0x00, edp->pll + QSERDES_V6_COM_VCO_TUNE_CTRL);
+	writel(0x1f, edp->pll + QSERDES_V6_COM_PLL_BIAS_EN_CLK_BUFLR_EN);
+	writel(0x0f, edp->pll + QSERDES_V6_COM_CORE_CLK_EN);
+	writel(0xa0, edp->pll + QSERDES_V6_COM_VCO_TUNE1_MODE0);
+	writel(0x01, edp->pll + QSERDES_V6_COM_VCO_TUNE2_MODE0);
+	writel(code1_mode0, edp->pll + QSERDES_V6_COM_BIN_VCOCAL_CMP_CODE1_MODE0);
+	writel(code2_mode0, edp->pll + QSERDES_V6_COM_BIN_VCOCAL_CMP_CODE2_MODE0);
+
+	return 0;
+}
+
+static const u8 edp_phy_aux_cfg_nord[DP_AUX_CFG_SIZE] = {
+	0x00, 0x13, 0xa4, 0x00, 0x0a, 0x26, 0x0a, 0x03, 0x37, 0x03, 0x02, 0x02, 0x04,
+};
+
+static const u8 edp_phy_vco_div_cfg_nord[4] = {
+	0x00, 0x00, 0x02, 0x01,
+};
+
+static int qcom_edp_tx_res_config_nord(const struct qcom_edp *edp)
+{
+	u32 aux_cfg2;
+	u32 tx_band;
+
+	if (edp->dp_opts.link_rate == 8100) {
+		aux_cfg2 = 0xa0;
+		tx_band = 0x07;
+	} else {
+		aux_cfg2 = 0xa4;
+		tx_band = 0x05;
+	}
+
+	writel(aux_cfg2, edp->edp + DP_PHY_AUX_CFG(2));
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x06, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x06, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x06, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(tx_band, edp->tx0 + TXn_TX_BAND_NORD);
+	writel(tx_band, edp->tx1 + TXn_TX_BAND_NORD);
+	writel(0x12, edp->edp + DP_PHY_TX_LN0_DRV_LVL_NORD);
+	writel(0x12, edp->edp + DP_PHY_TX_LN1_DRV_LVL_NORD);
+
+	return 0;
+}
+
+static void qcom_edp_dcc_disable_nord(const struct qcom_edp *edp)
+{
+	writel(0x06, edp->tx0 + TXn_DCC0_CTRL_NORD);
+	writel(0x06, edp->tx0 + TXn_DCC1_CTRL_NORD);
+	writel(0x06, edp->tx1 + TXn_DCC0_CTRL_NORD);
+	writel(0x06, edp->tx1 + TXn_DCC1_CTRL_NORD);
+}
+
+static int qcom_edp_dcc_calibrate_nord(const struct qcom_edp *edp)
+{
+	u32 tx0_done = 0;
+	u32 tx1_done = 0;
+	int tx0_ret;
+	int tx1_ret;
+
+	writel(0x07, edp->tx0 + TXn_DCC0_CTRL_NORD);
+	writel(0x07, edp->tx0 + TXn_DCC1_CTRL_NORD);
+	writel(0x07, edp->tx1 + TXn_DCC0_CTRL_NORD);
+	writel(0x07, edp->tx1 + TXn_DCC1_CTRL_NORD);
+
+	usleep_range(200, 250);
+
+	tx0_ret = readl_poll_timeout(edp->tx0 + TXn_DCC_DONE_NORD, tx0_done,
+				     (tx0_done & 0x03) == 0x03, 50, 10000);
+	tx1_ret = readl_poll_timeout(edp->tx1 + TXn_DCC_DONE_NORD, tx1_done,
+				     (tx1_done & 0x03) == 0x03, 50, 10000);
+
+	qcom_edp_dcc_disable_nord(edp);
+
+	return tx0_ret ?: tx1_ret;
+}
+
+static int qcom_edp_phy_power_on_nord(const struct qcom_edp *edp)
+{
+	u32 val;
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+	       DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+	       edp->edp + DP_PHY_PD_CTL);
+	writel(0xfc, edp->edp + DP_PHY_MODE);
+
+	qcom_edp_dcc_disable_nord(edp);
+
+	return readl_poll_timeout(edp->pll + QSERDES_V6_COM_CMN_STATUS,
+				  val, val & BIT(7), 5, 200);
+}
+
+static int qcom_edp_phy_com_resetsm_cntrl_nord(const struct qcom_edp *edp)
+{
+	u32 val;
+
+	writel(0x20, edp->pll + QSERDES_V6_COM_RESETSM_CNTRL);
+
+	return readl_poll_timeout(edp->pll + QSERDES_V6_COM_C_READY_STATUS,
+				  val, val & BIT(0), 500, 10000);
+}
+
+static int qcom_edp_set_voltages_nord(struct qcom_edp *edp, u8 swing, u8 emph)
+{
+	writel(swing, edp->edp + DP_PHY_TX_LN0_DRV_LVL_NORD);
+	writel(emph, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+
+	writel(swing, edp->edp + DP_PHY_TX_LN1_DRV_LVL_NORD);
+	writel(emph, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+
+	return 0;
+}
+
+static const struct phy_ver_ops qcom_edp_phy_ops_nord = {
+	.com_power_on		= qcom_edp_phy_power_on_nord,
+	.com_resetsm_cntrl	= qcom_edp_phy_com_resetsm_cntrl_nord,
+	.com_bias_en_clkbuflr	= qcom_edp_com_bias_en_clkbuflr_v8,
+	.com_clk_fwd_cfg	= qcom_edp_com_clk_fwd_cfg_v4,
+	.com_configure_pll	= qcom_edp_com_configure_pll_nord,
+	.com_configure_ssc	= qcom_edp_com_configure_ssc_nord,
+	.tx_res_config		= qcom_edp_tx_res_config_nord,
+	.set_voltages		= qcom_edp_set_voltages_nord,
+	.dcc_calibrate		= qcom_edp_dcc_calibrate_nord,
+};
+
+static const struct qcom_edp_phy_cfg nord_edp_phy_cfg = {
+	.is_edp			= false,
+	.aux_cfg		= edp_phy_aux_cfg_nord,
+	.vco_div_cfg		= edp_phy_vco_div_cfg_nord,
+	.dp_swing_pre_emph_cfg	= &nord_dp_swing_pre_emph_cfg,
+	.edp_swing_pre_emph_cfg	= &edp_phy_swing_pre_emph_cfg,
+	.ver_ops		= &qcom_edp_phy_ops_nord,
+	.phy_status_reg		= DP_PHY_STATUS_NORD,
+	.bias1_en_2lane		= 0x03,
+	.tx2_tx3_lane_ctl	= DP_PHY_TX2_TX3_LANE_CTL_NORD,
+};
+
 static const struct of_device_id qcom_edp_phy_match_table[] = {
 	{ .compatible = "qcom,glymur-dp-phy", .data = &glymur_phy_cfg, },
 	{ .compatible = "qcom,sa8775p-edp-phy", .data = &sa8775p_dp_phy_cfg, },
@@ -1529,6 +1826,7 @@ static const struct of_device_id qcom_edp_phy_match_table[] = {
 	{ .compatible = "qcom,sc8280xp-dp-phy", .data = &sc8280xp_dp_phy_cfg, },
 	{ .compatible = "qcom,sc8280xp-edp-phy", .data = &sc8280xp_edp_phy_cfg, },
 	{ .compatible = "qcom,x1e80100-dp-phy", .data = &x1e80100_phy_cfg, },
+	{ .compatible = "qcom,nord-dp-phy", .data = &nord_edp_phy_cfg, },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_edp_phy_match_table);

-- 
2.34.1

