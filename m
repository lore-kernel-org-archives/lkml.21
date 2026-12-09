Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806850;
	b=TA8C7HzzTCqm/gN4/Yjah426CIsAg+lnN33lb+IvD5+pkobOXylKlgGUeh3E1aHz8jK7
	 BjM8MDY21PYwBeQzSxMcriKe5WuZ6BOxtvXduw+XgMIT2TUOA9j2gGmosHpvLlT5byCig
	 se2fXzdaLd5E7KSqilmM9paJVZpTIuVx3hrtNERttE1CvicgBzIgCVnPxDg8G7NSMqm4v
	 eO3wle8zzdTobTKQC1YkUd+yAhvVmOPPbsrxohqZDD42UNfZaDkhiPU7ugv1H7de8NeYC
	 +q8P8DC8B7x8LJfqz4lZEn9fjiQYria5VcKUjK65ZKKcln/ekNJaGrtC6XHYh3/E6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=;
	b=36J8Vq35IWGMziYW/96hKa/Y+7XpuIX8tEvX+OEV7FTQ1ARwnAECpd34gRyf8zfJME43
	 XG1xOPMcihNiCD/nndj1Ro+PXzL89CbjrV8aCIjo4j6TjznR4xPXUR/pA6p8tY3yUu/W+
	 NpvBn0o1cCvd/jJIVrsjI9XurgFAGs/6Wi7ZbVhoJgtSB68UHuTs+0bQtAe6HEb3hGH1L
	 lM7VE/APiT1dymUIS59cjfIhD6QJeIa49izAMHuJUx0vx7pKVMvM/MapyiSGRS0AgxHZT
	 3E/wE3CukTZj/2K6NMG9+EWxzlZZZ7LPsVyayGFeNtnZ+WOi/CBRJ1pLPcu2716jyuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ust3tyBf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRHud60e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9D5606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ust3tyBf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRHud60e
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9pp502607
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=; b=Ust3tyBftIG22q6d
	Mlfd6e1/YsrCno9OFyFcLlUkXIy7ZTMLCSR5q+Rs11QlS6BTX2KfhJtBEnTWSD8M
	HRjRThJmwL1dIStMdiaprgHoKnb1AFtEw6c2/P6Eq9Uopz83bqyTxEjYXTvOSzfm
	YSTDSdoVNSIV6zFpq0ECMDSBlqHG6BrU+RYS72AAA3/T5ClS6jf82NMroYbB+TRC
	8sRYADfbz4Z531sKoQX0aKFCCP8tiA2wL9YWEEN5HIdYuydD0ay8EdjDK7trEtTi
	DwAmaNLD2ZdU6115k8xA495YCtUxsHy3TQGEJdyMqw1fTokw5TIY3eE+lFft4TfE
	SOYpgw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmscu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso5392335ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806848; x=1797411648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=;
        b=XRHud60epHjBUSN/gvAVDZ4XKt07Bw3ItNd7L8JQ/Ah8JjlyrXTiYo8GfmhGFYTCeT
         5EdT97hiDtZBWDLJZnNsAvMJDwNz7kQG3lrK0rJFeilgsjULObWVFe0tbq4Mbf2SNMwZ
         o0C9M30XVTLh5xHNCKuY2f7ZyRk2A+SPTPw8JFW3M+nxO7S3Q3GBhw/aIo6LhoGYkOHY
         MgaAyf540YR8LV9l5ZUkNrqaJ+MQbkve9bs3AiMxyOydhj0BxtitMaWpzzQ1LKUS8iQJ
         emjPFFqbdKfxHH35Ei6LwqqOavJ30I8vnVOpsSORKM15G5v5RDRX1Bv45kVcYqDy9q8i
         16MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806848; x=1797411648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzG5V70pbBeO5YQ4wXC3E4U/m7maSnnaVCNe3IwZ6zE=;
        b=rj6RVZHPlt9NrPbMf+ulpcTJqsLVLWgXM9sidoJ2FoLKDl2GUqY35ZJPzOd7iJCKXm
         5udsrL26opxWP3FV+gSwRFBDSM1Z203Qkr5NUg1ZOPMxoHYuLeli751+O9IWlyegaZQl
         /Gwt6B9GKcEy0br44Mbf1Vx/95m5cX2VxLU8mH+5sMmXxBTbcXnn/f8+OVKGzzsN9rPJ
         jHBCgFPgRKTLqKwYZ6nl1mSDEbSQqF1+fSTBGv6rhTFgIcJhdS5p41+JPQe8o416LE9F
         1T5pIO9rDdAKlpbDxjLIqSs66ejOQR6g6Vo9RpcEwWJqQP6tck3R7YVlFCpKTL2/QUpy
         eGcA==
X-Forwarded-Encrypted: i=1; AL+hErFEsGEc4NHQwgr7sfB5VPAHtQx8EqHZdAc4nFg4Uo9bsbCptr0wJ+EAY8gyekaR+19nYVn9og427uC843w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW9D4ZG8mTroWqQZE/KE8mMt6jSNOgeNzIsZg4iGLEIp0dkghM
	s4EujXIcUM1lbQgaWrW4BUg7PlV6ZbykV7JUo6UJy/htrVLK0SZcXzhzNGTu+xIg5O+LjwpZu9B
	KXbZkAPDTvVu+bCCxMMqs6ix09nXa6BjnFAB5C0XcA+ulKeNvi4aSSIDMhNSoK9mIDxs=
X-Gm-Gg: AZFdTZdnAmcjnzEQcu80Q4ufOpQJEb7n9J6rn4DTvSIoyKY83+rkbQf+ZWMBdA5OdPz
	ieNBR7iPXhSRtPCgy5LuusKVW/IqlwT0WGnx/C/PYqJv8CjBZ2tzA4hDYAmc90EDYSDvP6/bpS/
	MLd5h23BwB9dodS3gMncG/qbVgfRD/IIbrJaOyTPUrPcAIU4HfWfRjtUW3BgsvNUmhoFDDm02CC
	wEZO97/idbzgZ2A5N9BxV+kAM4R3PG/yraOvDylXLw8eruAG+rx42lHLULsZnl6c7C2gpUnfKAg
	IdFQ8l1ZsKm1JB/MmsFW58tpzUvyVzGQ/YndOzYqhIoLJIgjMBEzZRfuFlpo+AxZRMFMNyqACm3
	0iduVMPwMSJDg25WqGQpkSr38AuLY94c7F9Lx22nsFhpeKTi3QSF083SCDkmqHfUG0q21mztlnn
	H7
X-Received: by 2002:a17:902:ccd0:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f42c579f9dmr22353555ad.28.1796806848112;
        Wed, 09 Dec 2026 01:00:48 -0800 (PST)
X-Received: by 2002:a17:902:ccd0:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f42c579f9dmr22353045ad.28.1796806847578;
        Wed, 09 Dec 2026 01:00:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:47 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:32 +0530
Subject: [PATCH v7 09/11] phy: qualcomm: qmp-combo: Add per-link-rate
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
Message-Id: <20261209-glymur-phy-v3-v7-9-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=4357;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=r6+SczkU0tz0gqTmSUhGe/H+Y7qobs2qTMSYWyanHP8=;
 b=FwEXv2uriZ/tYn9kVgC0dyhGyhQqkeAOOifa776s9i+uFh09MRY/0dIMXUmVuuP8AZ6cETng5
 oFXs9qQlXupBU+Si+0TdIPfoRWtgGs4wMWpUXNaE84N+/z/owCcBsk/
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b1918c0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=tE633ojKFf1lYKHj1RUA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: esmUk18YhQEypsr7GmhJccR5lfZKH_J9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX/qlzFTuZ06iF
 BabBnLjWZ8/B9e8x3yT/bw4RdpZOcRSJ52Yf2LnJ0XgLbgEk3k33ntkcgmYvVyphDfi7spVjdMw
 FhS0MM/g2BeebYl6sxHJNFYI5UDB8vc=
X-Proofpoint-GUID: esmUk18YhQEypsr7GmhJccR5lfZKH_J9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX58DWlz2j3qj2
 g88KuCNk0xiEJdvcONLUQw1ZhPa84FigwBigi2v7Hu76oMGR+0LrJnZYfY8zGb8JNU0DTNiP6cU
 nZWN+4bCghvyEoc6OXp0XT+QPNwr9n33mUT6EA3It4epOaGA7nTSfNrzv9jCTBiL9O76tcwGYdz
 8VJkZAu+Yu8wsjmrpfVZOcRpaVYMBNuCudpsliJ0UWiwQlrrVCkQzh2HhGdmydEMUhaJ/X2dOop
 lJkBBZUHm7V551T03lIbHWRnB9+oKMa48DzUNGU7BhO7heGjWvRnt6xsFdLts3wCqaBwJXuWI9C
 GvI7SrPuT8vZjTyiRbYqS5O/fvXT/Mihzr8w1iIS4m53VeHfQw/NUDVPG7BmRCSqSjXtpGS3+lx
 aI2Wy6f9gFXzQ4S5HdCPF/8QNJpcz6O8bPCU+0gbtu3R13FT/gGfN0jlArylKfQ7dnekrJjrPFP
 oykfOawutp1VkyeoMSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add per-link-rate auxless setup/silence cycle and LFPS period values
instead of using fixed constants:
  RBR (1.62 Gbps): setup=0x03, silence=0x06, lfps_period=0x00
  HBR (2.70 Gbps): setup=0x04, silence=0x08, lfps_period=0x11
  HBR2 (5.40 Gbps): setup=0x09, silence=0x11, lfps_period=0x33
  HBR3 (8.10 Gbps): setup=0x0f, silence=0x1a, lfps_period=0x55

Add per-lane drive level lookup from the ln_drv_lvl tables based on
the maximum voltage swing and pre-emphasis levels across all active
lanes, replacing the hardcoded 0x1f value.

without this change following error can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP
combo mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 +++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index ae671b2981af..2f2d9c1d8550 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3950,21 +3950,47 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	unsigned long pixel_freq;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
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
+		ln_drv_lvl = (*cfg->ln_drv_lvl_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->ln_drv_lvl_hbr3_hbr2)[v_level][p_level];
 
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
@@ -3974,18 +4000,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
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

