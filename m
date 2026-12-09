Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806844;
	b=t6EOyZSRI9PnCG9s0UbfErKoLTFcebTGAGMfxpHsgTEfFKelS02CgGZiW4Px4qtOJvIo
	 bnKlB0UAKts3ykis6LRVUsdscLO8HfeRgdGVuNE/C35CjwqySxjGIQEIVYrFRQCYwEwJJ
	 h7rUD9U8XoOzRDLso8MFjJvvQTlDDyt9odOSCtPz49w0pAYb5dHJnTlT1lrS361hGkUjd
	 UYMyzNGxy/mkD3GsHE/ik/2oX+O8QBDHMABMGBKi/duM8WXTX9Uo+7qxKbJEtriG1lGz4
	 y00Ih0pIslTDY3lih6T4gtFgoquYgz/VEdyIRSJMhjouxF6AAj6qQuR3idsqi4lHsQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
	b=h5t8hwy0QWFOLKeFlpvQ5uYBp/ke+kMmHpK2fVWv4RD8iGjKhzSwE5W8YZAzNrAfjpHX
	 xfgqsbAQ3PihHmc6vr3znQ7WIMkDLB4ST2RkZKoVQ0pyWeDhOJ+uqEOqGveKDCob1AXXz
	 CjftOosif0tFWXZm1yGfgSpgZJlVG5jso+l6c7fjzHmI9RFPJqTSF8R5ehJ8pYjXDUkqj
	 jhVn8c+62zvAM0Zt5wRICw91L6keUkk/H84KzexkUeprQSZU18u1RAe5HsfjaZqARplpZ
	 9gjV7mrhiEdFezmYPdJSOCN4Uf7D7Dbv4XThmhEXauZUz6JNa5zLi6EAVdxyhOeef/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz0svx0j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tl7qR4p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48281606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz0svx0j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tl7qR4p/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aIBh1467453
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=; b=nz0svx0jCriMTo5E
	FsWVVHW6eLpuJ8luIEX/fVFxFR9B3D8lLifs2VM/Qt7jlcgUEbpQLAO6bEfp/aV5
	WCXi/O90ayUZi7hHT5dFWO/7GDgKFVI8sfX1+ZzBUpceJDP7N7fJb9Be1d0okcGv
	/+EkVH6GM4DajMgdjaWX0xX8BwWrd0Yt/K469XAxDXDDdhe6WQZ8yPlXX/E9TjFl
	NTOiK5ONZZ4IRg2/I8D8BSx8UJlXWSwILWazVYnnTLWx2iIYPbAVwLzK2hcp++pP
	gITZ55T1JBaT4atNT3gQAxQBb3nlgzClH5bAIlFjs4+W/x/pQUW3rK7GNifYDtQk
	LOBUYA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereraj9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:43 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso8501395ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806843; x=1797411643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=Tl7qR4p/UD7zbTGljsedXUJNLIngA+ZOvjWQ6Yq6XVljW608QLUVgAECHKfz8G2Tdl
         zbQw03A1khZeUJg6LeCK+pvnc2WIgJ7HopdSbnClsoa935bE6Nif3WJMuy9RwSI8R4Fg
         h4TuKJMIeIGNBdBtFtz4byQKS5ZCnCiwZStXrptXAaEi7dR4gTKcqD67X07x3lgdDDGl
         YRstKF/dRi4lDzVF1Higlh4PBPk5zkEWwjww/k3llKsebVK2ildPG3kkVCBF1civIfIi
         qXwAHIhT/65b1vlcBj/afjirkYfRy4caVt9Xwtkh8gh7oympv/1p6T7PaOCJsucXISeE
         1bcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806843; x=1797411643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=1Jx7eiLSt/6o8gI9hs/Yl/IEe1ycENAffskBIKsgIZhLxDA1sHuTzMtlmEbm1uqxCq
         Utipf5WNsD9YSXgNOrNH3LQAhsLtpHBTYjwJMlt89LO5IALefBufO0lR8JDca4XE34OR
         ItJmJMPPTzRHUXWcv6j4tzI7DRxzL74/ozrPASV/MJTKhGt27lpyvAnrFG6eXt4Q16Ag
         rLsnedWhHTIlWtUJ/OEgxRUCNBVmAR5CsERN5ZmA0S1AYmeFKFrgNo4QJ9gflzShe/Y3
         jUJfsqcqL8mahQIrTFeFL6YyxkIp5CwrqwQvlBH4CX5jnhNz4n98xchNcPVEnXnoavVP
         fQJQ==
X-Forwarded-Encrypted: i=1; AL+hErE1gQzq/cQiNks0b5dNxWoqNXt/Rj23E4+/TArtP8aNf+AV82XVVyV+6u2cRKHnS0vbNsLzUZLTAARa7k4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwH+Kdu1v0VUaXTAKnk/y7bfxq4jrsUpA/HdMUexfKr034RcNQ
	cbbdZNPwWIZiZxXOGB1j+sKtWBxtK5bdHhVPYoYXIwYi1JlPqXxvlo4LA8phDWjk1aMhgI2QEXm
	sfV7M7YQS7Sc0WKTSzkE7kFIQcQ5pOgr7yp/EZDYhfIJP6YKh32UQ8HCEZ6EabdLrXyU=
X-Gm-Gg: AZFdTZe0wUPRlbnfOWwYN4NkF/7rkM6gQD39DShkmYVvqA7haWKq9rC8sE7GT+CksA8
	jGGgRxBwzHNOrgXBXAN/bwE8+MOBYjF1p1QpzzlY6dueJsEdjEokw04LEfAiO7FVZcNqYmixQlE
	X9NILnAhTYxr2hgvH+e8MxbPHvnKiygcwV0PuE+vEqfbNB+SdDRF6iosCrGBdP9Lub+4uvpjl8v
	5iKg/5VHpvlzrokRJurLiWH7HE59nuyZhqvMf2DPVAykkKkdxR4DIKFUCiWDVHoiiF9QPjg3PxO
	AmhezdAA3FFaWvbO8OT6pdbvDiuskrwcw4FX7F6+JVZZpD4v569SqJHQLLmqRLzqa+2FOfpnl9l
	kiGROAt8IhOIhPIthDbSUVeERPH7yWCbByNUkaGTDSEObVg0ekFdDGeod8hdZKCMxUn08U7Od5k
	zG
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068585ad.38.1796806842716;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068145ad.38.1796806842216;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:31 +0530
Subject: [PATCH v7 08/11] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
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
Message-Id: <20261209-glymur-phy-v3-v7-8-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1790;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=NQhpiacik4Nc/2mvPPY+jXWoP+uz0mYVuTKLUZXwM9g=;
 b=aOjCYnXQaLIBaoxCpk9C+Aq5oAQYTlzA+x7pZ3RQdd3hjV/yxGQ7v7Mq1xblDBF5umNynTAX/
 +JXkA4lOIxHAY64P3aowjyzjyoCeboiSgxSYmR/LnLmhRc7T3CbP62h
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX9VBLYTqrxXxT
 geYn3/YbjjclQX7S4rZc2uQ7Aplm0xpKLoh0uTE+t8TbVkWl1l/deBiphxukEJ2vWBVJ5lLibTH
 Dnus8LE9In+uGqww2ntYFH6aVelTdwUhYoY9mFrC37olAYne1N+40JEr/XfrlOusGMtxl840i7g
 ix4TL2gjrceW4fSxN1JzBgdzK7OleDxO+JhB1ez2jI3XH2em0sEkBNEyfr1RVV80lvTejqGyUOa
 14/5tMd3hWznmm6LDRYtcbe/yyd/i1rAUL6AXyx8cbVLtOIoFCz9qtjlERIWzLzdx1chaheq1Rd
 Btd83ZQ33NpleQPesY+Wjn7FD4PHve3kxBEPQ6IELkmha6h3RC6vWB0krcuu3vGK5uV3pJxGBDa
 1iPsDIjvJiYlKewOtXuFnj3+8JVpv+ShsYWkklc+vtIe12Ci9YUn4hMgrNfhkacWfVlSlgaedHf
 kUQ+JljVHihHLj+KWVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+nA69S1gjost
 X0bBdAR/dOwiZNWf8jYLj/Ay85WVuLfcXRJ3Gq5+4MeYYaXEZdHW6KE+ZXyMoXVZA0Zux/L8szg
 bHc638y+ii38LwJf2fSneY8NDadRc18=
X-Proofpoint-ORIG-GUID: 802Wd1AIBtiFgqpg9x5wQziPVR2DKBcq
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1918bb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: 802Wd1AIBtiFgqpg9x5wQziPVR2DKBcq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

QPHY_DP_PHY_VCO_DIV register does not participate in the
divider of vco_divided_clk, it can be left as it is- No impact

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8d6d1f6a1440..ae671b2981af 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3950,32 +3950,26 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
-		phy_vco_div = 0x4;
 		pixel_freq = 1620000000UL / 2;
 		break;
 	case 2700:
-		phy_vco_div = 0x2;
 		pixel_freq = 2700000000UL / 2;
 		break;
 	case 5400:
-		phy_vco_div = 0x4;
 		pixel_freq = 5400000000UL / 4;
 		break;
 	case 8100:
-		phy_vco_div = 0x3;
 		pixel_freq = 8100000000UL / 6;
 		break;
 	default:
 		/* Other link rates aren't supported */
 		return -EINVAL;
 	}
-	writel(phy_vco_div, qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_VCO_DIV]);
 
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);

-- 
2.34.1

