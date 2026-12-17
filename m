Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489446;
	b=I1AGHGEA+hu5ILhdYJchjtJeBaDSWr4POgrMvPPRAg2AjZG5Ww/mD72Jp5I4JFdC8GBV
	 jthn+fn0NKtihJlr7jCEAZ0lpTxvjluzc5QeVg3Ji+0TKgSsiO+A777GYPeNuQ3SFkVFm
	 u/eO9OQUWB5pV6+mWfkeL5oZXVb/tiRSKmqtaWtXYmnS7bh/ESGAyWxfdazikmT0xKq5A
	 9QOk1KAq/jefGQXmOeIiUT9jOKHEGf69a3E+39kdGFg8xasZfQlkYNMd1pRgAmY92IvDX
	 TIeQYkSkJACIUQgF8i9BXhfCPB2CciaxcV7HlqYVIbCoCQo/U9yabYMNILU3z4791tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
	b=M0GHcorPMdb10i3GDwfHjVHMbY/E7UgmVmcnRM3zX4yBcR/gAJxojcfjA7sazEFsk/ne
	 XmKweUIJHaISn4ryVtLdvhU5HmsWVZjUiMkPxuSFiwjzIh98y5hnjocIRFGBF9GOVnThG
	 pPax2wlTvNO3+CG7O91Q4gVwMVTXxRGvoWGbDSip9t29tuluqGkXb9TEC+W5+wv3AKMYP
	 lGB/2Oq/N8eGvGL2PhWHcVICP1KoMcWLE3vCwBBQwoP+8CbZJMb0+CXUdSyWOMMHr6IkX
	 ryDkKtMP8tnFDWUSpSUl3P6vKaLKF3lpidI5QQFQ0bdS0kwX5C24egT5kSWfeh5auig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRM2cfIg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jvD21ykc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEA8606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEA8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRM2cfIg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jvD21ykc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bI5j4158266
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=; b=RRM2cfIgxRtbP1aA
	WAqeDT6MrZ9Sh5djNHT432qiggDi/jiabKN4rPtw9jw3TOvqaNvM99GssSwHfZdt
	rICq/hqY/JgAX5FqBU20fsaQO/ftkAa4/sb8RdQwrwgxY9IGJSdRccQHZI+4X35S
	qeegGVzjJDvmqcoSHNzN+YD5XsANz7KEVJCDofOJhaSJfo7C2GYi8XKlo9HJZ580
	LvUYJzgk17jYyc4F2j4xG39XsoPZgPaLt6meNULmu1PFvP3wbfclMVBPqtLcdSN1
	c1TTYKLbhx2daWXM4d2VM9k8UZTK0nLK8aHnMZNFECtt/CqHsiw0J6A6QFFgaak6
	SOiy7w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn29s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5574bcc63so691035ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489445; x=1798094245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=jvD21ykcCs9j5HNz/NftqcFqbRKMv0fXEHPDL6WTlmOGenBXqvl7xFtEqPMJOzBEif
         gRFF/DFPMhS3FYKYQogCLAUMJ2ShecIJEFOvZvfk5OHU2xTAyGOz22DpWmyE4GdYiY0R
         kbz5NSG7JMxEiazuCRMt6NSX1PYcRhRzcY9lL/Zrh9D5gnEAJlqiepixZj/jboon1zyq
         VFNvRcqL+mdU7RDU+/94+CNoEZAxC5elof7p/lXib37yi2Rb41xnrH2ha/1HPhjlk3BO
         6sRX0BM2hiUVEiaza+R5idLHe44Dy8SdA2fdVuqXjLJpl2cKOJmK6rzlb2BDztZ3YU7i
         SM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489445; x=1798094245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=zQ9leuYcwPXIPDyXOpoN/UzKI1+6EyOsl6tLBddtp7xH2Ry6OJ+HMGFow/SSkW0hhK
         eetTd0QVqI1h4C7O2QIMj0ro9hnETUwr3fjsjRvza+KG4PG3SAPlb3EcucpqW759w/gS
         AFWHOsHQlejTIl79JNQ5Y2jXt9+ZcOKefVdllsvOP+YEOG1gQH/l7Adsu3ow9FFHSJcm
         wgqBkGeJqmoEO8e9eK9l94FKWllRgfaLCxwj3roPO0PA2GgY0IQu747Ep5DkTfXUy+Kb
         bgNDexS4l+MrtcsjWd/qVCVriAdTVhpoEbCXgiygizX7UJvBeiKgKm4yO76nKRAR5hcu
         zI7A==
X-Forwarded-Encrypted: i=1; AL+hErGAvNlgZ7jKThMXVlqUkrcVX4fEWg+kvWlJdEw86fGM+ENn1V9MWvvHNhSX/8VgJ1JcnxpgdoyU+s3afQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo7wMPVzYX6dB9D9+mC9S4YsiaxvenOCKULP/4q6L89YsOLBQE
	PROpG8p1fVHw+snLX4j/jlXuS7jE9wi9UZnYGZaEbDN9S5Ut7MsV520yYhXci/7GoU6tMoTYPVI
	b5wp8TT4QSTlu3fX2ffhUE0x9+Nuib+7r0cUCJkhlVZNiAm2RXnDtpBir0cYlP/wSiT8=
X-Gm-Gg: AZFdTZc5endeXuGIr8YpqEnpmaj0jyF8F5I/G6cjZNw1N9VYcU/9rONw/6PlaX2i9fB
	fApkMO6Ai4wqc864hS63Rpo96XLqiLGeBII8QVWrDA+JRgUrQJMP2F1Wt2Xc7A5eX/XfnIJiW6T
	X/26ie2QxG81p4QlKA2xurnoo/n6urcTACtZI9Gkjis1qqbToVVy+t+/hWDnYvznKc65+k9vGkC
	PKd5ZiyVVRoA8NsTmxe8H2nuEpNGVFSAhdVawtzLou+RasdtxPqIeTNBbzzSpH3+bfFqzsoF7Gf
	VgvA4xv545B5VkvNMSnX4Sd7MWmIevlLwt5YzieUtm64qYgNpK9g+o754w3DmzDjvO2crVN2k/p
	YMRxD+Uxub4rZitFHgR+aDXCoM9404UNe8SgufSoaJojjjDsqhsvvAY0Bsj7DKp5Ta4ginM2Pql
	252Q9TMm5axgo=
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852575ad.45.1797489444744;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852435ad.45.1797489444227;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:23 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:25 +0530
Subject: [PATCH v8 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v8-9-404b959b4d03@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6542;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=x/ezRJIMPyMKdklkw23u5uKkC8hX8fz+74X9xMym9dE=;
 b=WgYMZ2hck31nBjbr+dpTLYxDnbmRaQ1Jmv2RhfNKaM/mqLW+ITDgFmF3Zr/XPNYjV5K7O5toT
 rtqOQYBfaUyByw9GC9I/u2hoorwXxH7OMzs2QuDU9i8jaGvxwMNJWAp
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: 5xXtlMsL1RJq9bXmE7KIq9Pe6ia6EAdm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4LyHzB3qU8rd
 7ImiKvfEtTl5F/INEgUOXdQD/52laf0XMeA4HPkl/EEwXMnNpieu8aNCVJqOTgl2DhR/i3qO7mv
 xsXyK6hxVbTpMXzWboJGlYgYldEyt8tKuTN9+AQm78hLpNFi9JTs6MgS20spnNaMfH6oxp4Hyb/
 VZkAbPDzP3E1np/1R4yWQWC2ZvkJNivi7C/AyH0WrHqL8umMXE7KzUj+22QLOxawpeO5aJFqlFF
 45sbR55Imc3BlXFJaz+hecUkoieRK/JaRwL4Q53VUBlpfZehRF9ySzc8OJW4ErgTEJRKd++ChvS
 5uT128uqn63G2pCcYYXOMytWVIuI//2QaMbIGs4CUmq1VpFhgdZQy3B1SIEmejJ1O0oKeOQhLjE
 k8qxy7V7TLGk4g1ibraE9Tt1nSdilD/X/gZ5K8RHgF4Guf7PhXIuXrBndhkBmTCLYK7IQpRjpqf
 8jBensO9P1xB1LUc/3A==
X-Proofpoint-GUID: 5xXtlMsL1RJq9bXmE7KIq9Pe6ia6EAdm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwxalvlbskr+n
 Lnf/au41LkwgSu/h+zxyhB5qgTuf4vcfLk6XOvjlF0gLCJuOg8DBZnT9VChitseqjS7tkyvRKQa
 UE83iRkdR15FraLapRQVJUeC7aklINM=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b238325 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=H8RBPz8ouLndZUhEoksA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add per-link-rate auxless setup/silence and LFPS period values instead
of fixed HBR constants, so RBR/HBR2/HBR3 get correct signaling timing.

Add qmp_v8_dp_drv_lvl() to look up LN0/LN1 drive level from the swing
table and validate against the 0xFF sentinel. Without the check, an
out-of-range v_level/p_level combination silently masks 0xFF to 0x1f
and writes a garbage value to hardware.

Add qmp_v8_configure_dp_tx() as the Glymur .configure_dp_tx callback.
It writes a default TX_EMP_POST1_LVL before calling
qmp_combo_configure_dp_swing() for per-lane TX swing and pre-emphasis,
then writes LN0/1_DRV_LVL via qmp_v8_dp_drv_lvl(). Previously
glymur_usb3dpphy_cfg used qmp_v4_configure_dp_tx() directly, so
LN0/1_DRV_LVL were only written once at phy_power_on() with the
initial [0][0] swing values and never updated during link training,
causing link failures at non-zero voltage/pre-emphasis levels.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 81 ++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f7473765f016..2c5c94a1b54c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2697,6 +2697,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp);
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp);
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp);
 
 /* list of clocks required by phy */
 static const char * const qmp_combo_phy_clk_l[] = {
@@ -3472,7 +3473,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
 	.dp_aux_init		= qmp_v8_dp_aux_init,
-	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_tx	= qmp_v8_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
@@ -3926,23 +3927,90 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	qmp_combo_configure_dp_swing(qmp);
 }
 
+static int qmp_v8_dp_drv_lvl(struct qmp_combo *qmp, u8 *lvl)
+{
+	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int v_level = 0, p_level = 0;
+	u8 ln_drv_lvl;
+	int i;
+
+	for (i = 0; i < dp_opts->lanes; i++) {
+		v_level = max(v_level, dp_opts->voltage[i]);
+		p_level = max(p_level, dp_opts->pre[i]);
+	}
+
+	if (dp_opts->link_rate <= 2700)
+		ln_drv_lvl = (*cfg->swing_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
+
+	if (ln_drv_lvl == 0xFF)
+		return -EINVAL;
+
+	*lvl = ln_drv_lvl & DP_PHY_TXn_TX_DRV_LVL_MASK;
+	return 0;
+}
+
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u8 ln_drv_lvl;
+
+	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
+		return;
+
+	/* Program default values before writing proper values */
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+
+	qmp_combo_configure_dp_swing(qmp);
+
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+}
+
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
+	u8 ln_drv_lvl;
+	int ret;
+
+	ret = qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl);
+	if (ret)
+		return ret;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
 		pixel_freq = 1620000000UL / 2;
+		auxless_setup = 0x03;
+		auxless_silence = 0x06;
+		lfps_period = 0x00;
 		break;
 	case 2700:
 		pixel_freq = 2700000000UL / 2;
+		auxless_setup = 0x04;
+		auxless_silence = 0x08;
+		lfps_period = 0x11;
 		break;
 	case 5400:
 		pixel_freq = 5400000000UL / 4;
+		auxless_setup = 0x09;
+		auxless_silence = 0x11;
+		lfps_period = 0x33;
 		break;
 	case 8100:
 		pixel_freq = 8100000000UL / 6;
+		auxless_setup = 0x0f;
+		auxless_silence = 0x1a;
+		lfps_period = 0x55;
 		break;
 	default:
 		/* Other link rates aren't supported */
@@ -3952,18 +4020,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
-	writel(0x04, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
-	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
+	writel(auxless_setup, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
+	writel(auxless_silence, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
 	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_CYC);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
+	writel(lfps_period, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX2_TX3_LANE_CTL);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x01, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_CFG1);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
 
 	clk_set_rate(qmp->dp_link_hw.clk, dp_opts->link_rate * 100000);
 	clk_set_rate(qmp->dp_pixel_hw.clk, pixel_freq);

-- 
2.34.1

