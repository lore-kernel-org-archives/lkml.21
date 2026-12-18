Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599406;
	b=xZMUaj022uobOjw3oJfES4ZqRKBVgFlPHDHBEEL6rS82JuLsCe0u08Xiockr66pxXlis
	 Vq8nKzAp5lXO6vPysqMoyPsrd2Vzky8gHh4H/7sgdmcYIe1boSM40Ly2qr5l1BTCV5aqF
	 CJnA9CeKvaBWRK/4xQdwWPjs7SnbGPmD9ywG7BCxeYSX6OREGUaGyJUjYFv2Eb8pEIVdd
	 5/OtOYy55cGDzNM0PrE7Ll2kTdjBxb6QK5UIaILBWifhsUUC+XBxyRTzQsNwob2XnrNWH
	 PTukp8O+XGOIhTGuonSPUgz8Lyci1h28AUtwrF66QG0GaJRD8cf0rmXQZPF3W2flH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
	b=2nwTSPQ8cZNDeNX12big6fkk5G4n989U0QR6WmOeSIDfT1vTM602SdIoREQ5x0zGhp5M
	 auBLn4YYf1ZPNytvegdJkZGxBS6l8CcVbM6ljLaBpCd34Z1dHSl5vxDhcmsM+9UcOguaR
	 v6sTtRUphtvQC6sOtHFcQx3HEC43n2ThZJO1w7EglDYOb34+43csaSAzmuY4yEDtoKo69
	 q7xwScOHDz5b8PI0FZN+9Y9KJFQwAFLS7ZH1H/E5P8eiY7Km7VOHkCqASR0aclE4XdWVi
	 Ze5PT41MAQQOGyiVnlPOIHDJOivksWx/SUaRpB8goLFyHIUKslDh6SAcOVwcUZEpeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmLJoERb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHELo+at;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E62606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E62606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmLJoERb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHELo+at
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmDq3460797
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=; b=SmLJoERbdX/9UXi3
	8Djbb9gRoToujFjjtLDzsjV0v2zPTppnhzbPYAyPaeMJ0fJOKxEUb8UxY72whSN4
	lYC0fwv6yYeaexDV4n/509ZTNczkxjTtt8EcV+ybRaM6zQ9BgZYEOgj2GZwp6ISz
	KkXruORp7zaOIGX2b3uzZYbkS2jJvYyGVMAqrYDPoagIh/gF20i4yyB4wnlY/fnC
	ro2YQZFCtEqpZSeiXCRq+WSQ4+Ck1xJ+AEdNDeFnHYOe05khBkacnTzR9rWNPRkI
	PV6dynyvYie3x3RXHFVl8q5ucTPNVOQpPh1g/2wIfz3Se+TddNEpLqmGSR9wNaWP
	iC8b6Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9mbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:10:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e93df2e267so1045804b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599404; x=1798204204; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=VHELo+atCgTsGcUcb/wSSqs2Wvarx6ZlO4Bszne/TfKf4lVRWDhajmXR0fE2FjVvEN
         4i63WAlk1Tp+6wrlDtBCBtn0yNKpOa0hsYr0FV38+Zqdkk6S1eLbybejTWtJn71iuk9e
         FedHWmluvjq5D2FK3oGnvu6hPT5H6jVPuN6xQkSTFyTUuZOTzl61jDwfkEm97Rd5bXIk
         qppUacPS8CzACWAhYU1jwJQOL4LPEsxS3t7O4GeNNIvSANOuQmkBDvrDmt6ex0O/9VR+
         oyA3GKYuRmQieAqrlqMMgFYE+STiBd8/dXsSjraOXdILKbkwx3hxpWdINx0ARnfwLpjj
         Fsdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599404; x=1798204204;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=QoWN+ikO3BvLmLUdqkL4sOiJDizAcnBFDbF26Lzh9Gcmw3MMiVy5QJorbUUZC7Ff+6
         Z+bHotD1LTO/1re88K7Y/TiDHzyNyvDX53n9DW8Tsb43bv0TtWfh4ngPOwCFMdK3pvHp
         CkVP2Yty6KGWfWcPyh0LN3WvprbuTxzUSNeF9aVyEdC6ZjHaYPtFtw16UEZxJ3YH0M4M
         hE8GwOFCmit5XNJHbLdg2muMdPql8sukfXW6EgFp/1TOGZMuVMsCKDIuQAXEqWdwOhuG
         uPwTK7mkH4x4I8uD20EajuUulbcmymxXN05ZWSTqURoEQX84bmAU0yYUyD6RyNQVKMCV
         CtEQ==
X-Forwarded-Encrypted: i=1; AL+hErH4xpLmu+SDINPDfkIH5+PXITCyizSRYklGGwQaJbzXhmkJ1kM5mn35//TvzMkHRIEN2H3BCe2PU9nrSrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyOD4KcbATPF7PKZayI7BrqfMdlkAY9oDD4DP//+vXW8dpLsfL
	q2VV0U7v2SvB0QDRfQkhB5PuzA6qXSp8XufT4Uso+om5WG52VohuOpFSEZ6eQ4WwnJGGQimx6jo
	UhB53wyCxGBJOnON8tYAPGHHo4xT8/ymh8qxo+0X63APB7jZFOS5B8Y9qi26mnD5txXk=
X-Gm-Gg: AZFdTZfJxuasXvWIe+bBJchREkwkxw6nRaJpTKy9zOTgqRE+JXyCNAb9/f+G9H2epO4
	Nd1vN76vPejwZ/vJ0h/AhQS+84k2TEpJyr6tUYA3JG+CLfkIJcCnUAHSNYEbo1A/QxJERvt1lad
	ftUYucPm4S7k1OT0+L3qn0EkeZSvTO3p200n/3DJRJNovSX5cIREkf4xfEqZvdy6yfC/+55bjcJ
	O6/fGNr1wSDDgHG0IvJEddosNmkVKAPy4LlZG15Iz1t424ciVodbaw/EuURnM6nujDV/i9c+3tP
	xqVHunkbfBFBCcbCenij+eRjs1hvu9WmF6mTxVulo8xB31AGs/Hk0lNX5uze94ygASL7Q+kdc6l
	Ffs8X4MhG0pw5otqF6B7jJYiPy61TDsFhjYuTCgDrl/5Ir2JvxL1LkjsQBo4hS+AFxM9KzlWTKq
	9jvjRvAsjalAY=
X-Received: by 2002:a05:6a00:98a:b0:8f0:55a6:3914 with SMTP id d2e1a72fcca58-8f210f08bc1mr4608624b3a.56.1797599404095;
        Fri, 18 Dec 2026 05:10:04 -0800 (PST)
X-Received: by 2002:a05:6a00:98a:b0:8f0:55a6:3914 with SMTP id d2e1a72fcca58-8f210f08bc1mr4608584b3a.56.1797599403545;
        Fri, 18 Dec 2026 05:10:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:40 +0530
Subject: [PATCH v7 09/10] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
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
Message-Id: <20261218-nord-drv-dt-v7-9-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=11431;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=frGa1ZhdOKabzSRvmJ2tzxonnc5jEfEsozrgNQb7mhI=;
 b=z5nv0qJ4/+08oopNCgxsD9SxNBDrrLwJyVg4uV3II3csTE5Qlt7jZdf6Dk4PBLBZCU01XvIgQ
 YyEBTxL5s+ZCw7bs6ci/3kfYpJHxAleNWAee9U73ZV76fALKugDU7Ib
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: V7vPuNjWrRrGjfVYkr_QgYLjRqElQBTr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzYGyLHVIaLip
 6TIFK2ghYRHTqySU1xh/ib9El/8RA2IWOLFUgxKh2LZTo7jbLXEgluavON1Yas6YN8X9Sa3/CDH
 eUzZr0IBQM990Fnpn42t2BiajtbzAeQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3RM1B1EuiPqH
 zG5H9cg040lIN/CHeAIACX3/+mEWgjGkmJYYlNcwfEvJr85zHzssOupAvlfNfUMReueOQWpSlhj
 yjYKeuhxDvJ61KJpkpL44UhjOFRAfn+SmZN+8J0XgGFb73txWP88WiYDjQLXj42Niw5ckJM+wqu
 nGAKdtuut1qsPhVQu0uoH/+JMQljVThzzQe1ebtwWRtweyhthLb3sLWy/0nUGu0gMlPkBTH5aYG
 /V3VvaImyk8hY5n46ECOEX9elqpWkXNwcwKGwpREnQ2CVroLGLUHbsxus1OtwttRDtLTZjwg9nh
 hOyTR+i/7UCyzAEXWxchYx9XItwSZB1ydhyvTn+FdHSVOFpwMZnAl8UFM0HBmg/+BVFQytaQv/x
 kO+dinXUNxqxnb5PUYFoOD/czP8vw0PsDPSbkeB2bzQKbWDvql3pyECauJzaxrsltWBOjkGR12b
 VOuSYiUhoJ+7UqF+R6g==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2530ad cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gsmNp1BrZOxqyMHOyuAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: V7vPuNjWrRrGjfVYkr_QgYLjRqElQBTr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add tx_res_config() and set_voltages() callbacks to phy_ver_ops so SoCs
with different register layouts can override TX resistor calibration and
TX drive-level writes independently.

Move the RES_CODE/TX_EMP and initial TX drive-level writes into
qcom_edp_tx_res_config_default(), which is assigned to all existing SoC
operations tables. Likewise, dispatch set_voltages() through the
operations pointer before falling back to the default TXn_TX_DRV_LVL
writes.

Add phy_status_reg, tx2_tx3_lane_ctl and bias1_en_2lane fields to
qcom_edp_phy_cfg so the power-on path takes register offsets and the
two-lane bias value from the per-SoC configuration instead of using
hardcoded constants.

Parameterize the TX band register offset and its normal and HBR3 values.
Keep the TX band writes at their original per-TX positions, before VCO
divider setup and the PHY reset sequence. Populate all existing SoC
configurations with the current offsets and values to preserve their
behavior.

[BK: added per-SoC voltage and DCC hooks, with calibration performed
after PHY readiness and before clock setup]
[QGenie CLI: assisted with TX band parameterization and ordering checks]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 98 +++++++++++++++++++++++++++++++------
 1 file changed, 83 insertions(+), 15 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..dea435265bc5 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -82,6 +82,9 @@ struct phy_ver_ops {
 	int (*com_configure_pll)(const struct qcom_edp *edp);
 	int (*com_configure_ssc)(const struct qcom_edp *edp);
 	int (*com_ldo_config)(const struct qcom_edp *edp);
+	int (*tx_res_config)(const struct qcom_edp *edp);
+	int (*set_voltages)(struct qcom_edp *edp, u8 swing, u8 emph);
+	int (*dcc_calibrate)(const struct qcom_edp *edp);
 };
 
 struct qcom_edp_phy_cfg {
@@ -91,6 +94,12 @@ struct qcom_edp_phy_cfg {
 	const struct qcom_edp_swing_pre_emph_cfg *dp_swing_pre_emph_cfg;
 	const struct qcom_edp_swing_pre_emph_cfg *edp_swing_pre_emph_cfg;
 	const struct phy_ver_ops *ver_ops;
+	u32 phy_status_reg;
+	u8 bias1_en_2lane;
+	u32 tx2_tx3_lane_ctl;
+	u32 tx_band_reg;
+	u8 tx_band;
+	u8 tx_band_hbr3;
 };
 
 struct qcom_edp {
@@ -383,6 +392,9 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->set_voltages)
+		return edp->cfg->ver_ops->set_voltages(edp, swing, emph);
+
 	writel(swing, edp->tx0 + TXn_TX_DRV_LVL);
 	writel(emph, edp->tx0 + TXn_TX_EMP_POST1_LVL);
 
@@ -645,6 +657,20 @@ static int qcom_edp_ldo_config_v4(const struct qcom_edp *edp)
 	return 0;
 }
 
+static int qcom_edp_tx_res_config_default(const struct qcom_edp *edp)
+{
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
+	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+
+	return 0;
+}
+
 static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_power_on		= qcom_edp_phy_power_on_v4,
 	.com_resetsm_cntrl	= qcom_edp_phy_com_resetsm_cntrl_v4,
@@ -653,6 +679,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v3,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
@@ -663,6 +690,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v4,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
@@ -672,6 +700,11 @@ static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
@@ -680,6 +713,11 @@ static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v3,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
@@ -688,6 +726,11 @@ static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v2,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v2,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
@@ -696,6 +739,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
@@ -705,6 +753,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on_v6(const struct qcom_edp *edp)
@@ -898,6 +951,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v6 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v6,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v6,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
@@ -906,6 +960,11 @@ static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v6,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_com_configure_ssc_v8(const struct qcom_edp *edp)
@@ -1031,7 +1090,6 @@ static int qcom_edp_com_configure_pll_v8(const struct qcom_edp *edp)
 	return 0;
 }
 
-
 static int qcom_edp_phy_com_resetsm_cntrl_v8(const struct qcom_edp *edp)
 {
 	u32 val;
@@ -1079,6 +1137,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v8,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v8,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg glymur_phy_cfg = {
@@ -1087,6 +1146,11 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v8,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on(struct phy *phy)
@@ -1097,6 +1161,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	int ret;
 	u32 val;
 	u8 cfg1;
+	u8 tx_band;
 
 	ret = edp->cfg->ver_ops->com_power_on(edp);
 	if (ret)
@@ -1119,23 +1184,26 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	if (ret)
 		return ret;
 
+	tx_band = edp->dp_opts.link_rate == 8100 ?
+		edp->cfg->tx_band_hbr3 : edp->cfg->tx_band;
+
 	/* TX Lane configuration */
 	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
+	writel(0x05, edp->edp + edp->cfg->tx2_tx3_lane_ctl);
 
 	/* TX-0 register configuration */
 	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx0 + TXn_TX_BAND);
+	writel(tx_band, edp->tx0 + edp->cfg->tx_band_reg);
 
 	/* TX-1 register configuration */
 	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx1 + TXn_TX_BAND);
+	writel(tx_band, edp->tx1 + edp->cfg->tx_band_reg);
 
 	ret = qcom_edp_set_vco_div(edp, &pixel_freq);
 	if (ret)
@@ -1159,15 +1227,9 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
 	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
-
-	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
-	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
-	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
-	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+	ret = edp->cfg->ver_ops->tx_res_config(edp);
+	if (ret)
+		return ret;
 
 	if (edp->dp_opts.lanes == 1) {
 		bias0_en = 0x01;
@@ -1177,7 +1239,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 		cfg1 = 0x1;
 	} else if (edp->dp_opts.lanes == 2) {
 		bias0_en = 0x03;
-		bias1_en = 0x00;
+		bias1_en = edp->cfg->bias1_en_2lane;
 		drvr0_en = 0x04;
 		drvr1_en = 0x07;
 		cfg1 = 0x3;
@@ -1200,11 +1262,17 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 
 	writel(0x19, edp->edp + DP_PHY_CFG);
 
-	ret = readl_poll_timeout(edp->edp + DP_PHY_STATUS,
+	ret = readl_poll_timeout(edp->edp + edp->cfg->phy_status_reg,
 				 val, val & BIT(1), 500, 10000);
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->dcc_calibrate) {
+		ret = edp->cfg->ver_ops->dcc_calibrate(edp);
+		if (ret)
+			return ret;
+	}
+
 	clk_set_rate(edp->dp_link_hw.clk, edp->dp_opts.link_rate * 100000);
 	clk_set_rate(edp->dp_pixel_hw.clk, pixel_freq);
 

-- 
2.34.1

