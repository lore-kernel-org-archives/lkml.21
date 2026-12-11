Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969312;
	b=cnuTKrS4rrsIAZiRreUiwcG6LAiRgS1xLQOJLjfdyxjM1M4fJ2PVSypjE+vVfM1sZjjg
	 mRRMKJ540R84FnjERXWHgnqQnmNQNp45CPwxJvnGzAE0OrghoAXo1Xyoag388H0hogjAa
	 milTNIZt+Lne5MGsHyRi9Fu1xFJy23L74g8LFkgH3E/P0R9oi4X2bee1YqQCesb0GKBXk
	 gtC9wBxttjo3xMTUtGX6g7DjcSyRsaT+k0S8fYnlqt8TXX1oGR2iBS2uGnPZ2mhy9YnXF
	 u8EkJdwdyuRp123+ImLcY19hByb/SsqD0RKYuHg/qqFLalxEmM+U//BspdI08mOoB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
	b=Azlwd/Ojt9AU68Y+mqsBbN5ebcCYZrh6nBPaVgsLr4+0+egyXANMYTLnGLwwh9qxulFZ
	 JxshUEepl+iS7Y8IMNeznx8XHdZ7BnxAqWdbDCGM0xgvpx3hjK+oAomXCn3zXQb2fpaWe
	 2DlT3mMosqyEUnRKYxVvA4x7mb4ywg225soQ3EHgJHjmx9jbPLnLqKCzclwAMQGowpkBL
	 aNhWjR38/DZHH6FiYMhTS+xCx4j7pq7K1ROZ0L3XuiqjwAJ+0u3lscZMO+YBGTr/0mqB7
	 NwPrI+ULjVFXQuXMTXlYVhqlJCBl7pHts1tH7UF9uN0T9oZGCubv83dAO69ExbAiaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNzPgvPu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0EWgJrw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A6D606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A6D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNzPgvPu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0EWgJrw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uDp62871420
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0
	YcEzbq1o=; b=lNzPgvPuoEB0OdO3nChFCnX7bTMWkG1WG2yAYMzJbkZfsZaC6PN
	3En4W/3DQseVyZuqaHGK4MXmKobCxnuHJAbG6HM4/2EbwO02NbYu/KREr2ZgiOKk
	dKrnuv/xKuP+ymius2NVuJwzpRN/ddZFNSJtVsbKdEiY1LpihT3ksCWokaDIenLW
	BUWkI5KHJqDWrtJI7vY7c79qVUWAL0QJrljhDSOG+iNEsT/q6mHJH1hKaLIv2Pn5
	gWp/qMpKiVEw36+gmKzc8gyKBSEikfDw21InsYhg8yz1jOUGsI9LYSuVGPwsrAZo
	F2rVGaDv/bx25ynF4YXO6cOXzTnU98KZWEg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb965b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso521449a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969310; x=1797574110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=M0EWgJrw5KyC8euZEcTjt96JPOtD4eYdHnaj6D/pE9HsZz7J+flj9MFb12nzFc5M7j
         L4sFiiLo8jmGQ8Eh3i7DB9bq90tO+cgDd/J25o7bGlQiudgtmjmR70J9f8WCgZxIeHr8
         4/nlbh9bsy/iO8Vc5JvlaHw9eZgPDIJe1dgmvyZPmKKLwzrQmuiPLsqKfJ0jENrsEY6S
         uRO9ZF4wu9SToTLPTTTnDXPZxojkbtSK2xYexmDCqV5JMksydJK7CPJVJ/0b1dIHkkEr
         aKV2klDBxBgws1V288GzmkVrvBNT5Hy2EppVY7y3a3Ohck4CGbzmsWOwptDvpxo6HiOk
         Jsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969310; x=1797574110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=gtVjdd5fZUXaFH/SdG8CH1o5DkOWNOqVj7KIQbgCk7dqBl4TnDpnOyaz3vtTUUjhP+
         rXOjikQVw2VldB7UkOJc+yxtNANK+KmPZSrs77qur/jos7odX1qW6ng+EPxeKF0pnqYK
         WstRUlDG+CZlQRSair+Zo+j3mLc/Hiy4MSAltxcb0nAs0Vq99ARsc5pSvUJrQg/ka4fG
         9GDvgsVI5Thsrvvg5IsWhVXk14SiVFKR631KbpVtKqbgBD/4lhMG4zsAeZqR1sWwt8Av
         gbd7oS1fx4SROuFHi8dhT8Vwx/d+fzsKQwt20eP2OoQsyn6CX0jJYbcO5RIm1ZpGpvr9
         CyNw==
X-Forwarded-Encrypted: i=1; AL+hErGFmfvZGBLDhBFIudDSJ8uk6Fv4ZANjxYUPBAVJPdAVj6nhyZQkC+0x0a+CRXXycI7kyMidLQ5rVeCFGpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2zRottxDMYCMvLJDcADn++DQU+VPBpGyclkFr3MreefbKKVR
	+6okO10ZQAkaMAZOrMcCRaGZOQmwSNsJC9wxGFnK0BVsX+pRVVh/xnirYMZ50raEgWsEUuEKP1C
	yUDeHE7sZpDNzeShOpX9mj/Hb37zKRBuW/wxxmDfhbMKIIj5siDVsL+9pOyaDdJ9h6LI=
X-Gm-Gg: AZFdTZeuH0N8u/UPdFwyURkzXIUG4dcFXxQeICqXdq82HhKToFJWNesFRNWfHyaMG7m
	B4Pa7THTzvZbzsWFkUAOqXrntFuNNoYT64NmQ1958X3g+1B2huYg5i1QxIjqPcpsAnFzh3aIVLz
	zCdzkajoSPDD2WkLxz3RTYICjPicMnHQeH580vhOlVP5BUH2+YXk3wsE0uVfuEHR/I/M7y3PNPQ
	j5KjHDCCw/kfoKlEGetVr/qWj0rYZpeWvxf19NJQXvzSyoKzNysaNaoFPdO+d/+TMiwNUa5maaB
	xYPPA016efoEnKH/INeLIgdqAzQHG+/+ynAE9M1n+rWwz5gDAwWEyJdnoio2/+GTwN6KW8MBLYV
	NpBZJRtrXPhMb7LBeW0NKuP6H/4XzTIpD9ZSUug2QQAbRf2j6hxq2snQNnS9r6TRy02Rpb1oa7C
	YGRZs=
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281606a91.0.1796969310191;
        Thu, 10 Dec 2026 22:08:30 -0800 (PST)
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281582a91.0.1796969309710;
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm1626117a91.3.2026.12.10.22.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS power state
Date: Fri, 11 Dec 2026 11:38:24 +0530
Message-ID: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: iT_F7sa9NBFiOyzfL_dnSXgXKmeNUfO3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX+npT9q3yF+lw
 yelA7lRZRYLZMWlndKyejRlJtxgANsblR7p2j6VnP06ZqExQlZTzmjDvmIlf/TMCmDR03WtZ05/
 lP5DLGh/BMWVKuGcY5koHhE54LgtgOAULiIBYhXoVw/uhfbS+92a6EVhiBug7QvUf4+sJ1EaBnP
 Eb6rZtehWmG4f1fwF8kIAsfcfZwkWh5i0u/qg6tygfCXeP1A/Uo1NRIFJG/dOqN73duaRODbCsI
 huOSEEN8hNzVo05MAQ+ylajE8mM18jgkyns5PEJwQNIvJphhjwZhwHi3ljsqnhsK0Zsu66+6hmo
 gVEeZB8pGt+9YW3UaCIEzR5LIJPUjTPP+69eC3U1Az4t1XkyuY6fom3fJiMTdcqbY0fjdbUk4VS
 0QRqFE1xBp17TA5XrfY+xEvVc8Og3tYCAHjp72GDDdtnwTyPqcUlqZM2ooceDgAmW6FWfoEPcoX
 eQst6VXJNCDL9ZKMIvw==
X-Proofpoint-GUID: iT_F7sa9NBFiOyzfL_dnSXgXKmeNUfO3
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b935e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Y6yTTiLKD-yg5Fc4XskA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXzAKRHCVa/73n
 b9opbeqJvQJG0liUVB+gSXeAj8BM4pxoQ8eKzZ+ppHVxnPgCWhIMbL0Gb3GCoBvvzSaonbpcC68
 gwcBdOyFr+UKBD0UCTWcxRE/nmBaFyU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024

Two registers in the glymur USB3/DP combo PHY init tables are left at
their power-on-reset (POR) values, which differ from the characterized
targets. Program both so the PHY runs at its validated operating point.

QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
trim. POR is 0x20; the characterized trim is 0x0a. At POR the
charge-pump/VCO bias runs well above target, shifting Kvco and
charge-pump balance off the characterized point and degrading PLL lock
margin and jitter across PVT corners.

QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
instead of the always-on analog supplies. Without them the PHY forgoes
the lane-LDO power optimization and loses the margin downstream blocks
expect in those sub-states.

Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 813a0955c591..cc30036e33e5 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -386,6 +386,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO_MODE1, 0x0f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_IETRIM, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x04),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_CFG, 0x04),
@@ -430,6 +431,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_tbl[] = {
 static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_usb_tbl[] = {
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_LFPS_DET_HIGH_COUNT_VAL, 0xf8),
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_RXEQTRAINING_DFE_TIME_S2, 0x07),
+	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_POWER_STATE_CONFIG2, 0x3d),
 };
 
 static const struct qmp_phy_init_tbl glymur_usb43dp_lalb_tbl[] = {
-- 
2.43.0

