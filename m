Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489452;
	b=eGdkas4oW7iUYTPhoc0dUNMT/R3txptzYl7mZccD8NNz1xxlM1lG/yP2NEzHsZ2hmIER
	 ZgxYKvcj4Un9VITAUB6xuIopCEOmNFaSuE0fiFIX49Lkd/P/0C56G0Vk2prqZ/Fnj6qFd
	 oMoBFn27rh2yFm5a7x4Xxw5d8Dbyf3qRpoxunrnXrf3q4DulhZkR4e+khLvVdMn0rc+FI
	 T+dRb0F9aJIdbMlURqvz5O9THHdeiJx1VG6QNst26kOSbbq1+I6P6Saut2h8cf3dOLetV
	 4OuetpctZumi9ioHH+N0KizSzKuJWHr+CNqwse5m5qzOgtmU0cxtnyzzhtE+jgNCAuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
	b=dzbuABY/IUF80SaD6kNgrezp/N0p7NpbAORp6L969FzGcOtzx+HMbV8MPLCOWrraETi8
	 z5De6w36U3LtJqdgVS7silDbOUm/C1ooMpakOPYbeC+Usl2YghGtjWdZ4M4GtSiVc+k0G
	 aGUiDw2ZWh0v3A+4m5b0EFVVF2PizNGHlWp1DwiDVrMmOqUVg8i52SKSLMig/RWKNXjaT
	 J8NCsJlHEMkNmpcBio3Bt1VulvfffSsl/vXULYfiK3wAhRJlR/UTmssEWMmfaVxTWi0OW
	 1hzgz2xh57ZFrpsUeDQC0Yb8oq7NgfuUrSNP2Ai7q8o9Wi1xb+I8BCaAPKIU2pCu6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvyVkTcF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtL6Hhsz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15D7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvyVkTcF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtL6Hhsz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH5VgV01133208
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=; b=lvyVkTcFY/YWsvon
	cWu+hMzI+lQZQq08BSQ9oiYkUhJQ+O5J4/CqHcWzCpFFMLsuS2GiAZNYmv0BJorK
	7w0z/p1ExYSsvVQcPEGb3y3IovInAEhxzPJae3U3iHoT+i6cRrzPoVpuXc9l9kKp
	yNBSEuo1nsTRwo+Zimv6YaBV+co8Ianpqgo1XouGQ+M+XQNijEXDcaQd9el+sGJb
	7pw3PpeC38gG27wEjIZQV/b3LmAt8bXbuSuivAXXg9sj6oTp9vWn6qDrQykDKg6X
	p8yw/itFBLW0vrNz8xTLX00RLnElEBY/4Vbrn7SplCY8IK2j5/XmZs1/JA7MSxFL
	aKBRbQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxr7y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so340960a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489450; x=1798094250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=LtL6Hhszc/71GpPbeQABPi0rOxqSAZCwx+f3mnVL21KQ66afngYist2+HADxu2F85N
         cazCTxJyFBCxRCQ9hlHx3SXO38pvDE39zgIdTIC5KeObQahPWplvxUaa2cOjs0dYPg61
         cKqGNS9ZIjP7zZm+6JZy3YAA6Qtpq54RvhAJfiu3VWV9jtYBcItfXHJQ9prUYj6J3s0u
         MuUFlPjQ5MjiuGf6y0/HtxfuHo3nhqERlTnFKxhmwk2JZbzMc1BDlH9WGkzMqehFKulE
         VPHEK8ZMckWnnSQgNrxHIoKEOgoBHkoUubMlPJn31TPmyYl1kAQc7OqEsOdzcGqHFBbm
         /I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489450; x=1798094250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=cghOnnx/y5bttJrOMNar+eIfGxMO0eFR/v8wjZTxzXI4LpQYmizrF8OY4uCVGZh7/U
         UvDjPGe+EM/ibUYZ5wIMKY4n5FkFLNRAyg034p14kFrWGVb/dXEAq1cZHk3gjVlAJpWr
         fodf0Q1WAUKXQO0/jXNWIMjpMgtyVlc5rrY/8K5cZ+Hx7IaT1J7PMqE9XiBu2Ke7VkmE
         qk0cBVR+CB08f0XziU6y9xinu0VPsGf2i5PDiQ53R9ADrfchZVApIG6cM5dt7Mmsww+R
         AMptce1lzRbGlZREBiNT9nExiBmfuy/S4qmFcW9XVtWDXJGHkynP3pl72w3KH1QUm6Nt
         2zOA==
X-Forwarded-Encrypted: i=1; AL+hErGHzrY8t+I9eBajahKwRit0QRGn/OFeYaLKDu83vafqbeb2mR4tSsEJ0qKL7Iu4oBjNiQfSyrShCSDIoXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+EhxJhtNVU50QOuC5BDKX9ezFd9PagFvPh48PcVVxhp4fdbFy
	WCOgkgEckKfXdl3gQ2jRSA72pTHhqZz1a5NHcq8uIxg+3RIbuhVxJMWvgJ+MgL0T4mXsOX00XMb
	lZSMt/kCQMIp2hDKlEb93K90SB2Od0C2Qza7anI/L3zStjSBKaKLqOhVHGQV8plao5uw=
X-Gm-Gg: AZFdTZfsAYtrTIoTJVZk3faXfx+EmJzn4dOX0CIy+azRbwEH8TeueapMWuW0VcnBfcj
	VKdexDbOxdaPNpAjb9d7njkjiSxaWOlRg9sRN5jwZD2YfxlH0jan3aU8O19LIdROXfrABSCJyLi
	h/6hatFlyCpt9MKDBfp1d1B8hwcUgp/kf0dVWBj6NuvIqqnqby1CC3pFh3KUUn5VEjRXi6Uwwkh
	5xcvzSKs2QESUreS5gBYGCZ4qXHy/+tJibuHMXtEQIcBiJpaVmukTvkXS+oMOLD6M0QpBN6VMwJ
	QgPrJaVitdoWhfVTHShJMzcwPWzL1L4r/arG700N/Km3Zyf8I+HeZvVN2bRCdMhZUxNZLrM/9xD
	iN/vF6/nMWMdU9R4Uz5ZNTXqbqHXICNGb6i5D5IMCqLT72DkcsMtmZ4DXrJokff6a2GVE393/lF
	9lzDY+1o9U8ss=
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8412135ad.67.1797489449826;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8411905ad.67.1797489449367;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:26 +0530
Subject: [PATCH v8 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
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
Message-Id: <20261217-glymur-phy-v3-v8-10-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5411;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=OLOu6WbLMq1SM8deLcasQopOKOrk7UUd9i9uwAhWKCc=;
 b=hks0AW5/o0b4A7fgnERJLS1X9AHqaN66vcyRe957S9el0g8ryqB7j5CWa2Oy6q5rQ3h6Z6Pdz
 w9lwG/ApIWdAvDcs9ZlbLUMGi1qwrbtUFt4rQlHy0+2JUi9iFishoiV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23832a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: BEaKKFyJywe4k6v6B-_LClA_Iaag0X5A
X-Proofpoint-GUID: BEaKKFyJywe4k6v6B-_LClA_Iaag0X5A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4BBjUBChpJjI
 YEWTuNnOp/Slvx9oVdoXHkVOy1lZUVIggLOLmRke8sOFXJ0VpmT85jLODlc+B839w4apLsx0IFU
 J9UuovUrKVYNvkgWt6pjuzRYyllte/05+gaTn5j3KKEiEyphQAvERjmFERSeEozvYqWnq43cDTv
 KQcHBsvUYZnGF1Tk18b9jMU8aVk5m6ih/RChXMVDCGF6KHHBE1+mRO0vJsxGKi4oYxHZFJFt9EL
 GjZ5UQgQ1vYL+Fzj/4+Hcq5i5Y6bNkczQd0G4MZAnBHzYd6ZimL7CreJbpMt4EBsmu0QgJN+JWL
 M09Yk4wVa6e+aR60CSqxUACDillJD2NMPV2ZBBJACo4H5NXCguDc+xy9wvHnd759wZ7P9qt5twl
 95v9XCb9wmYkmTieCh/fm6/nAHrU8yav62SI2nd9NWofGFl4wCqMjPOD5RMgzTn9lxc1EIxrNdg
 rvkw8bsQCrKTo0Hv+6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX9Hhn6hgG0ILQ
 iYeWnjvfj8Vm+py8pXtH90oryWuFMdjek06W7DQSZco39Fy+7DrQiBwZdh++DbMjwI1IPW1bvGx
 fDJuP6e2h2BC580WjBs4f8YtAHX2sck=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power down the data lanes
- Correct BIAS_EN_CLKBUFLR_EN value from 0x1c to 0x17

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
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 50 ++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 2c5c94a1b54c..91b2242b1590 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3889,12 +3889,15 @@ static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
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
@@ -4151,39 +4154,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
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

