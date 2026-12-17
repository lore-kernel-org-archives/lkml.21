Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489409;
	b=29DC6voAEn7J1EbuvLB7u1KJBbN9r8+9jVVmV3GKYultTUkGN/eYDi6/40O2NPkMDDL4
	 rxFM6cktbaSGgxLnyR6GFrD8ID604Zkq+ubaPLLXDYZF4hrE84f67FMKw+5VZDvShpvGk
	 7nRr6n/Lg+zP5KaLvHdiex+J2BFomY50L+2dE7kUY31R7aM64ft51vsgBYEBrfeUBxmjw
	 rTsO5mn9VX/FvlAxf9aGY6COqrmywtqopmENP3dvzl6OkEsNi/vmXfclXvXXdt74V8YE8
	 d1s0AZ7Ule0/8BG38LuLkf6T+Zp1VMqYJxUqTPtQAtvQWCHvHdNIsFDZeSgbnhGfNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
	b=pHNLpKXE2UP1kVagSiRwupoX/A9PYFXHzje2dM0COvK1/Jsc1ennQlPdz2ksijNfVYT5
	 jlQgoWBfE6L+n2U24hUtCCDkre8ocGX2BLmDf2CD3ns7IrXjYLiKgi848qTg2i7+MX+Ew
	 hI1KP1bUgxVlgBjCVMpKsWKoHsZk9jTwSrrat7ek8Ku0iqMO11RVS9GRGrmcUCXciFHCo
	 6pPJB2eH5u2DPybow8pQZX9CrWloIsX6WriY7bMJoBBNtz6OMynOki1Hh+JUkrLdkwU0T
	 gvYkebL2KmtWomxVHF0bqK/1GITZzHqqxWISv1AvZVdlgT7H9PwyZW/wlRDQqa8fncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GU3hbmRh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2nNUKGj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3443A606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3443A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GU3hbmRh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2nNUKGj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3Ys1317937
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=GU3hbmRhfbc9iPHS
	WLbYY7dTjXvuerJNkxVC5A77k3TNaL6HuRsKDT50rOGKaFVa75dBK8pywzHWquxt
	Y33/VgOL8MZjv7qcIlhpKLVM+EEMvwuLcatFAbD1B8Ipajb8SSdBdC519U2ZhwN1
	6zzSk8l/wp0jfzilbeW/yywkgmY1NpVsG+UuXuTOQGvyNn0D7BeNuhJ4Pd9uxI8t
	mWvsLZ+IOYUXEUOsZYc0YwDv7dpOcNTvd9Iqkf5rwM6vwqKjeXbM59prVKlV07BY
	rIMy06tCNVXi2F9sa0CfljhnmiFF8A6EJ6zgIV4710kNVr5dZFioAy/mvtF+sBsS
	h9tK5g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cha1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so6317055ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489408; x=1798094208; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=b2nNUKGjux9kFpl1m7v7vKUzBS5nka7xKBZd0pYSxbHcJvTXokdADN00p33Mqg6o80
         1Z60sB8yEE/BymOZBtWUk8K5OTaGNcYKaHPTKDvRY58sQELsSTaDjKQp/VZ2ZZMtJMhV
         zF2VISRjKr1ME7L6pktlCmtePSrOYVLHBGOPCcoxt6+u6sCR8UnQX9sP18qO/PDlB/GP
         3GNoQ0EnqL+/+XPJ+QMkFkW1Sd1doHMM65QXTsh8lGC8b/kcolQOfmYgHh/1KcdRPelX
         Mds4citTjaeyrO+1HRkDXY4ZUWG+TlghHzMqaZ9m0glmCJkyq0tGAeYUsaVcKr7YlRPv
         9Asg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489408; x=1798094208;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=ubsINlSq3UnsIQTpMgETmqj18A3l+nP6w8M5QmVh55Qt3Av6i75N+4AhuFZZSilDnx
         9uSZlMEfcEtgEtW18NDpdMsXhay/yym/EXl9nVzlpa7GX2fQM/XrMYzb21G6gQyMWnx2
         ugqz/HsyvI/krVyDhqRIzC/d15DUpnlSJpxNHSN8tGzjjPgV4lJG1D+S3Zz7xuiM5/58
         9HKxL49MX9Nzs5EicIn2C0A8xRjY8Vs9oWg0/3LWrSVFj75nXiAkn5U1jXTnJ4MI0WQg
         6whB1MsTO5yy0PAWATCTcl2W/W0mGfdXB0ojRj+i6EgF9+byYDeAl9X26xjiGY36C6eH
         +RFg==
X-Forwarded-Encrypted: i=1; AL+hErGQJjR7JUsGs3g6gbaK3RFqpF1kn8X47MjRSTs1ZaC3GkHLW6Y8dU/JL5zlrVnKvjDFBwj+2BqryDz87H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYeYbXur2OzBrp1GrmRhRzO5oJBYDXUseJ+epbSPv/utSRbL1
	HG76T5321czbUIt50pYoGRKCGWedzCsg+p+OQi1VggLqPtUdDYVphsZ8b+QePjVyAfEPXKNSRZh
	e3ARHUt76WMzpXRXdEfP5+PZ+vm05X6GmnP8M5GKVHYVMKdK/2c61RsULOdUV4DB2dVU=
X-Gm-Gg: AZFdTZeOV9d/KW3p4LYCnn4Kf4uVH6qdDLSo7UBoZ+3rsZpJTkaJiQgS/auOy3HJIIM
	1HwarltR9PjCQra7mFnIilsRRFvU+4eLwRbeOaZkJaZbJr5WJgEVG0vl0vfo94uoblUKSbv/udd
	vFY4uORrIn3BBOT1ksQVwlGrLpi1D2DG00hhEv16UTniJNp6bRBzldtpCLdK0Fs9CaPQ2wIEc5x
	06DbgoqPSdovBzHDXoc2okvLtkRsFTfNx8vmWneMjCdwMRlaRlgXPYra+m/1hBxqdIgeN3+8yJl
	wBZQhzt95M7nwiZ4GWiOe64nuZ9zOGgpWMOWUjHKc2AhWJMF2fMjjiC+xqDyN/XD7QJIkooqMZu
	Yzv2U1ys9SgkKCQ7nLmHiTXPhflM4qV9yOh7UHWAJ6C4eFJfJblqG3/01LqELPc9iPrgYf6PXaG
	H03fydoZANvOE=
X-Received: by 2002:a17:903:2ca:b0:2ef:f4c2:d65f with SMTP id d9443c01a7336-2f548cabd15mr9340115ad.33.1797489407682;
        Wed, 16 Dec 2026 22:36:47 -0800 (PST)
X-Received: by 2002:a17:903:2ca:b0:2ef:f4c2:d65f with SMTP id d9443c01a7336-2f548cabd15mr9339935ad.33.1797489407201;
        Wed, 16 Dec 2026 22:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:18 +0530
Subject: [PATCH v8 02/10] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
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
Message-Id: <20261217-glymur-phy-v3-v8-2-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=X9Fq4xO2eI2NK/Aj+zjcpCRjxBMfog4LHlS7I/XCb2qHW6e0nBDCf93VSA6Jwe24/nixxXO+Y
 rlWYaLAPFxGDCcKgeyVUBmX7kIExh1ybxVuYqEPOtmdfyRA77geaYgv
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX6lllnOWZbf4z
 AqbbUFqF1huhuYsSKu+3UfMs7vxOytd8QiXR7ABxT5x0akJCeeJMP+lxpWPR8aZiD1FSHkkm8OS
 rd6otbpEvql3OfmnUuDzKxFOe00WAaw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX8s/A/AA3FufK
 UI0L46n4tDqkh3vcvLtbYSxIXx6WY+4hJJae/i3MjK0BbuSzc+At4atwyelM63mVuIG/Oyrz597
 zRZNY/mF5+tugVWu6cagX7qTRTYe/jW2TYQ8jrbC2YGfM4bngElWZ2DNE6hGyUTDtVDMR8Dol0x
 TES08zjxWXe8j/4xLE70Jt6f4MydPvPmmTgmvHsTP3Sk1Ex99EJ79D+yTOaIqSIXmSpAuxnJofp
 W3RlC4YAeTkKy6TeHMR/MwXMM6jX64/L9+jBgsTpd7Q7l3p0Bs+mhMzoJcMUEhRL2hS1s/18U7T
 2T1NmwuXakZfn/8am/Jhwy9/Y/BvGac3Juj/1TdHARAzCqWrcHcpPINIPB0DE/T4hAb2g/xcxVz
 k2PCb+UZ8y3mof2KzT72ww/afK5QAww5tiDpPiHanK2gDOR2UaQeLRamtnkvH9ZkcSsgW7KYvzt
 C7TvivvuVgi8UK0PuZg==
X-Proofpoint-ORIG-GUID: XuK1189RdTzM8V0sm34VYXw9KrOFssgn
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b238300 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: XuK1189RdTzM8V0sm34VYXw9KrOFssgn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1

