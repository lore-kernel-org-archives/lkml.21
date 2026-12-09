Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806855;
	b=rThKmr6HnfVvWtgO83p7wz7llF/NmsqS5+CkbicMonyQFQYGEREIxrUf117uuZnz+U7m
	 gh5dP9kfKBlKJ4VwpXPBDlOnzGlcPHs0Di98YxyhDT6JfOae3JWhwvNFOwHcKLhP0Elp7
	 VgHSgrxhCD9APd+4vUG89Ut5Us7zhiiwrDc7VI3UaoywWkfXvtUKJXUOTNAIJbtRPqQTs
	 isLHTId9jm7V+BpcVIZtTnmbJZwd53zxyiNUNTwg79BGwwpWGI+3/1aW72RgWEVICPn5x
	 Vndn4fcHssApL+1coX45Vxfomj49D9qUTS7sEQbVnjdeSiMCd8fHu/62XVj2yiI9Kgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=;
	b=noa4K7Dg/Ra6UpDzvsYIBOFYqVJxKwTBkn5PrYiRnMWI+6VuWErtaWiCVJPi1L135JHu
	 zK2yL+QD8vk/R7HH15tdlAdj+Mw0VrKjBg0pe7Uswlx3GH917cwK3SY+Iblj2zvvwyu2L
	 sTnVaUpEFx/lCAWNoMiHyn0B0JbaRoSap8kxu+l1N0fvae6Zbi+MIl6HTr1QNpenpbcQb
	 l/CjlIxZViVzdLPTuYnGaGGqZ3Ylz1827rAusr5fjz+8tamrsgLbZB9ayoAAg3ENN7i61
	 XOQNVHdziDP4hIEy1S8IBt+h+doqWPaDC74X4lbdy3nh2edDJa6+UQkbMLzlcIrsaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glXHsoJ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cyCjZf0b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA73A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA73A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glXHsoJ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cyCjZf0b
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6aY030985
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=; b=glXHsoJ319RC/Pzh
	r/XlNyOTV1amyW7JEsRQCnBCtkXcTuuLOubBdaftNypojyuCGFceAMQUM/SvG/fF
	Meuc0g2r8MDgEQfbyIqnAc8VIg+2SbjR+1hdPb1lpAi7ZJS2/qrxilvctgakbO2x
	PgaBDzLM64zhtF7/39St3bxuZqbzojta7fMysUzzuNQD9dkZxoNK2/Qy4qwu7EKE
	9Vx2ywl0pvnhTVpr9NgcgqGImk9rwZeCFuQJwHGsPaUuppPzzZIIZ8nf9T3O4GkA
	9Xsq18HQceSFlpIHEk87Pxvad9MRZ0LwYbvS+gWXrIZy3lTluFuKGFyuHj5xlWoE
	/e4/nA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2ta3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:54 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so7958975ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806853; x=1797411653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=;
        b=cyCjZf0bxJVsxVhzs/5n0XXspJAi6G4F9m04r6zrc91QkT1cb5ywWyQHHcJxWRzpcF
         zCXzVQpLF4HoP1O6OMk2zvcQgjRE3lJS/aOEFfnEFJXZNtevZ5A4rgygvMGyPIUyiTRI
         z8201qGXiWGpAn9/U7vL2tvF43xaR0wMTgYhA/IShYW1dKyzJoGcnnNdzsohnzndEpjn
         Cgl6HI7vuqDw9SlseyKULStw4+BXsbkwvvBvLnIuhFfXZI1m+8pe8bRuvzWrpubSGSKO
         IEENJEX2nwEblN1xcB3eqgh9Z9YeHDHuaG0VhbKXNoNm5laWSaOVyeb0x2qDgIXtQTTA
         cJiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806853; x=1797411653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=;
        b=tPgtZkpmCwbhgWvd+RPPoENSdlyVop5wf9G66yuEeIp4wh4shwqF0hhmSpf2GyQJbz
         95azoKfITmUmtLCX6PLlhUrjpmBhL9oEWuK+fLgRZDbO8+rKfzpXRohxaiDA2p/IfoQK
         JvlfcWmmYYumB9xFJzv8coHF5pHP2PMXt5qnzVg+w7rZxnmVo+bx3P5AY2Wa6GwSSo9u
         dzN6N9M+rzJSADQ1/FUaZsqChEgKNG8FOxbvz84LW+xRCn6kxDdkOrC3SPpAP8gGIRT9
         AGM8XHF/2A0hK/NEUnbbnhdLAWOXlQrFynOppBPMjDp+6mnWkCcQQf0LFI8cwyn5KeBA
         J0DQ==
X-Forwarded-Encrypted: i=1; AL+hErFaYHNAJdlppal1p1pgcKYXOCUmueAuAByq6f5/JPjUhoYsJEN3YGXegM4eFjnJLlpKcSHOoDPR01NNCwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtQGlbrcm6U9aLpmbHRxcYo0tCkfmZUWFIholRNjqRjE2LI/VI
	XXWY3cfYZU2qLkdvmPdWVYNpOS+BksyMx6SlxJklLlCkQTFRP2H4fy1RInv0T7M6UNhw7Ms3CNm
	OoIUOKN6CtutKGVaC0AH81xWxtAtokiXTnHaaT00nDl7TRjECNi+RvCw4UNu/6fSQxNw=
X-Gm-Gg: AZFdTZcc+H/FWuX6W9KMcGIWJbzIyqsk9nMHZD9AeGFJ27VzXeWIn+zbuu4cPMpsGe1
	uBxkAyE3T5apFjmEeBC8mUQFWajnzrIy/g48B3UGSXAZyVZUBvj0KbbKpkw1am+BbqrkG/AFjf+
	a02jVNYzdPPlWWWI3v3HvID419MfDKjhyI48xAKIDWRmfPTt4DzQ3VDmpkHc/2yVJxJ66VnHDrY
	az70SEGXoPX74yobyO/spp2WjrHCNrVb0FgRIFC3OL6QYazDX4kXCSU/g53QnLDCSabscPs0AEK
	SYajifj0OTPVBduJZgyCPCP9H3cR4r2Gq/f3iZNLJsq1cLNYDrmdgdhdWktdAfn8hC9ZdfPdeE5
	3KuYaqiDyLK2kKi9S4uiPZ05gbJbO9VEXiZLAh1Vd/0yUa7wOnXdPbg4WRg0KdWRX40skdF7REw
	HB
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr19486675ad.28.1796806853341;
        Wed, 09 Dec 2026 01:00:53 -0800 (PST)
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr19486315ad.28.1796806852902;
        Wed, 09 Dec 2026 01:00:52 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:52 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:33 +0530
Subject: [PATCH v7 10/11] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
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
Message-Id: <20261209-glymur-phy-v3-v7-10-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=6029;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=UU+AodKlfv1Fh/TeHzpw/JIJlEHHUK7vi0KA93L9nuI=;
 b=uPl4Pk4rbeQ8aKO2CV5zVxm804SUTF+r6JE4tFToZpmJ+X72g+vq9FIOw49FzNDNpIXo8dGzY
 cwf8vgFDvRWDEXpUOTKjPjOKFDT2wHLqBEujBSuI43T0CZ+NW/nbW0e
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: MwuhDVMhgRUQxZ5OATXhoaXkJzwZ_kfT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+vrmE7/FUQho
 E/ws4PbZWm0fPbA2mWmZOwyPlACxdCKsnbySXggl0wvo1DjC+nK2b/bT8AkS/47E722pnzmkKIg
 TLnG9rVBpcHSz+deagPD0uXJB0/H+qTcjWsR+gfOL6abIBgTMH4SGlwVxAEaVNqaoyN8q7uso4q
 HyxQp/nssDJeR+BkYYK16QL/abi/xEJGdOUHC+uJPgqO+fPkxFcV2QzpGDOO76t6cKyVITEy1cj
 wB4utz1GEo+cr7KCHmcRPKRl2Q6131Wybu3ZY1X+gMquN1q2+MMDmDDmFZUkmJwmYwlXKVkDN62
 9SUyTYYiRNWPMwjIdmZu+xL2s6D2GaVscOTfkh544krfrA8CCFiCoji5BYlpHaPAJD+0xWVxNJM
 xFKQK5yp0/BDJRPmlcYpi5eC7lJHIhk+VPdkkB/OU5tobJFP8nsAfqfeeuuFeikgb+cpZKxO1bp
 O5zJEpOOvum/nnRrGlQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1918c6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: MwuhDVMhgRUQxZ5OATXhoaXkJzwZ_kfT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXyQp1egMt7mpS
 N9AjAAxOvTiEMilaYLTDqUaXr6W7XZeCW91HmBNBBBluvcJkv8UU/qkX00LQ2GKD7fwKlvqcvyq
 BGOpuNH4+D2ixZdIXrfzIuh9o/IvDQ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power down the data lanes
- Correct BIAS_EN_CLKBUFLR_EN value from 0x1c to 0x17

Update qmp_v4_configure_dp_tx():
- Correct default TX_EMP_POST1_LVL value from 0x20 to 0x2b

Update qmp_v8_configure_dp_phy():
- Correct 2-lane and 4-lane driver enable values to 0x30 (was 0x10/0x34)
- Add CLKBUF_ENABLE 0x8f and 0x87 programming for TX and TX2 lanes
  before driver enable writes
- Add TSYNC_OVRD sequence (0x03 -> 0x23 -> 0x22 -> 0x3e) and
  LALB_RESET_TSYNC_EN_CTRL (0x0a) programming for proper TSYNC handling
- Fix QPHY_DP_PHY_STATUS poll to check BIT(0) instead of BIT(1)
- Remove post-lock TX_DRV_LVL/TX_EMP writes; add one COM_CMN_STATUS
  poll on BIT(0) to properly verify PLL lock completion

without this fixes following can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

[   34.109482] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link training #2 on phy 1 failed. ret=-110
[   34.111460] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link training of LTTPR(s) failed. ret=-110
[   34.118118] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-104)
[   34.118156] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000 when not busy

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 54 ++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 2f2d9c1d8550..c3ea5f55e944 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3909,12 +3909,15 @@ static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
-	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_PSR_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
-	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
-	       qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
+	writel(0x3f, qmp->dp_serdes + QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1);
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+			DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+			DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+			qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
 	/* Turn on BIAS current for PHY/PLL */
-	writel(0x1c, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
+	writel(0x17, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
 
 	writel(0x00, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG0);
 	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
@@ -3941,8 +3944,8 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	writel(0x27, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 	writel(0x27, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x20, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x20, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
 
 	qmp_combo_configure_dp_swing(qmp);
 }
@@ -4131,39 +4134,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	} else if (dp_opts->lanes == 2) {
 		bias0_en = reverse ? 0x3f : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3f;
-		drvr0_en = 0x10;
-		drvr1_en = 0x10;
+		drvr0_en = reverse ? 0x30 : 0x10;
+		drvr1_en = reverse ? 0x10 : 0x30;
 	} else {
 		bias0_en = 0x3f;
 		bias1_en = 0x3f;
-		drvr0_en = 0x34;
-		drvr1_en = 0x34;
+		drvr0_en = 0x30;
+		drvr1_en = 0x30;
 	}
 
+	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
 	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 
+	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
+	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+
+	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
 	writel(0x08, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(100);
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(500);
 
-	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
+	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
 			status,
-			((status & BIT(1)) > 0),
+			((status & BIT(0)) > 0),
 			500,
-			10000))
-		return -ETIMEDOUT;
+			10000);
+	if (ret)
+		return ret;
 
-	writel(0x00, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(0x00, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
 
-	return 0;
+	return ret;
 }
 
 static int qmp_combo_dp_configure(struct phy *phy, union phy_configure_opts *opts)

-- 
2.34.1

