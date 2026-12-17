Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512290;
	b=355m3Pxz2SfH/m2+QeGzNlxsRionIBd3NbAGcGGwYiQ6UAkKLm+c3Z63bQgy78qYaWFz
	 rT27Pvo+Kd2U2iDGGSbMlV1OiZiPIb+mUVsdZTtmbHhzgggHpu7bva030W7BjDF+t2+h9
	 eSCLCziGjdAoNbR7PMzRSffXckB+YmTB1V32w23oSZASJr9PMvpsedFNtZGULWCAGepp3
	 Bh88g7UtGdWtib3vKh16Z2jHy1l2Euxq3yBMIiFyKCVViwfa6eiq1QEFmwkQAxjnYBTc1
	 rKnsOn9sXFUPwStCb5+998TpcIthsUc+dBRVtb6JgSItjFWRN9vz/UAI6S3z2EL2ibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
	b=p+kqM+tgdVaP3Mh2d/CxlYapobOAfGZLha1+s2FuACkwW7k62StNQuMkXzRqlKPtLzej
	 sM0o18Sj/odTLiPS5It1BrrHGrDx7DZOCHZ4iiHBusWWFpS2ExsUfcDuJ5Klj2wSubI7G
	 tRLwx06F3i1NL0L/lEZH2VL3EUKy94bdke8lc679ZJEaI2KfPHKUs2sLp7S4jfRzVl0H1
	 s54KtJ4S7if0UTc3p5hIyu58PdR3dPdvn0qeSzkRZOwGtjQgdruUxZVyvZvtKVTruCMKq
	 uw/ATx2mXVmvyoJyGbzxbIVl6QHpVogwbRhCJPNn3vqAv5oVsnjyGoE8NCRdAoe5pDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IT22n+Nd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlaqO1EL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE1C606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE1C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IT22n+Nd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlaqO1EL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQRuN2912905
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=IT22n+NdGPNXOkeQ
	BSUEzvUCrVmA1BbuSjA2ZE+CJl0W7+0AWbzAJhKlGcfeQhQrlo+yuJVyobcj5r/t
	navjP5cFn5Qc/RL+jIqzerWUfDtSDTZKLLBtBiRaXE/CJbUhQXCIeFyVm5Y2G57p
	gZc/P69HOO0xf2gWKkrur08lm5kRS8mPbzwKlOvtBPQOgtlEjbMQ/1VD6UcyagRr
	sxF/cvmoaTe/Z4e61CQfzEHtl52x1p5Z9wx2QZmIXC1t43aZqeE6l4meRE+gpzE9
	DCilBlYyJtOscCWVmkvAF48U6sZsed/K2arH+Bry7/h8YWoPXdf5X/21inVx3lna
	lI5Z4Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmaqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:09 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so820722a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512289; x=1798117089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=hlaqO1ELMQl085d87GFyertv7UEN/EKgSwb1x5oPIeE4u/qNgR+hQt9a64LUii58Wn
         oVv1xjzdgJzxgZcyg6rbCwYJ+/yF5fmV33BPgTRQQHjpBzcRQ6msUwbYGE5TTHhmTIHH
         QbqYTYOvw4XFaztpaRkJPzwSfvPQmeITCq7F9vUBt0wg4LuNzgfVM25GOPV27JgBANKT
         PtyZLG/5OeIEQdy+V3kq04NSA98sQz8pZ+TcDCTOiVCqmvkGYPiRk1gyman+IqVmPREc
         Omy48sathYAGq+XZDfdft4kx0NHBU/tHb+6KsAGOfd1un2jvaUwwfQySDt+9BY0FdRr0
         SYQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512289; x=1798117089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=e+IFNEj8OKaBNYQhdsI5SScx+l5h39aygOfsC+Lhr/W/PYBu66znAFrVDtBtitYgR9
         qK2XNdpxY/622TNzBLAJOFR2rSIt3Dq0482yZeiuqOrISS4ym6/L1ii34nzLBVpjARr7
         hCpyzFdF3CeXf1vyTH/wzZYuihtVg23PoZ4758FC5mhacKj/qHb1JMww0a/KwEHqQ6t2
         LPlojohoUu7p2J+pcg/BWXRSV7NCRuNE5afaAkFYz+SOz6xTqMepfEWN9C4bgfiugQjB
         K9g8Y2ETJ09wjT7jcA0KUgNfTrZIGwa9vWjcJuxFLA57oQPAiW38u+nU5DhIaJ3pTGXJ
         GHww==
X-Forwarded-Encrypted: i=1; AL+hErHnoqi8GVfwC/SXusrNeerLHzfrgJ02XwyJDASGGTSz9p2AFWdva093+HlFw5rZ/XSTYFt7dtfaxfsjWBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh9oIYddOY2bPol4uNhGck9cHCYPyBIarb+ozU/wFPm2D4F+Ka
	IHUqBkxhlFDedLI6p9f+fP8bZQdXEWrytP7GZEcLB4iKY/cmiX3kajTVei7IgxQl5BS36rMm+Mk
	plRQVTiztcfrl0Tk/JURmFR0VD2ERqov39FdXOvxx5uT5N3B+j1IftBtT4iuvC96esvw=
X-Gm-Gg: AZFdTZcuQvcvGy4zYOTxC4HMIRdCsrPFMR1pjeOdczhkB7Utu69xx9qDKraoYD/rWlY
	IXA8WkcoWG7dQcb3e9zpm7uEVVnINkNKN8DXcxKo+Khi5/NhOt9O0RQvyzbAsoOoI+ErAV0zI5o
	7HpZnYLDAQ1zbZBG6h2j4VM9p/sVoT5JxOCWucaCE/iPr/VJC+Jp9QOq64gn7Z6sg7LwwzAQihO
	6Y/xzn7nwbGKMGbHAWOymlqRgFuBMEojxbMZ64M7TcYGWWno7EhoCqFN9F+mlkvMcJ/jetoPv3s
	qQvtKUs9FbD+0GzzKGmwi9AMVYAzNOR9Wu3x7SojluKz/GxRufXFBmLRnYm/jOHsx5AJrLm0dxa
	PXR0HElZsoioF9KwTQuLoFpy3f0aDEkDDLiO3SvF35u++6o1INfdRaT722ozmT5HgGB5Brb29in
	sXB1nA4pnAtOA=
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551424637.15.1797512288597;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551405637.15.1797512288119;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:11 +0530
Subject: [PATCH v9 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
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
Message-Id: <20261217-glymur-phy-v3-v9-8-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=R52Phgjz/hTbQey43EBdAS7O92+Q6+5KANCksOL30v7+wCIJhav3ttK6LtiNHQlulNzApdEyc
 GJ5l5vjM+OzBkX+TxxY6WZPLsVNbgqLQSv+1tqozeEIJqODwMZ14904
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 7KQSYb3DtrkjThTTkkl5p4UezAabZ_qp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXyrtXK/Kvwbzb
 U4WukScTIk7ljJYlPCD16PbRoLK9bVbbCqqQHtzgeN39hMHa85lClGObElTu8IEtSIN6xr1xXz2
 jfTzyf4zey5L4R4hCWHJ/yMAd/nq8zU=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23dc61 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX6e2+EQ00GWen
 BdtR5DRXza3meNRxMFdc9SzDPvGkztuEvZDDvC97+8rHHrI9z8dzz/oWg6mCJ9amCCMQX7hHM2I
 Am8R7v/W1HZwzplg0BfLQv3gwAR//0UwJ4XyWpJI+QgiIEbhVmuRGGeCJ8KgempRnZz7lIwdMah
 QRw/92ewBxFfYSCMgM7vmLOJjucpbNwO3deEbfEU+ucamB8tM/xScIE55BQVQfC2uBy+nq9Yk7v
 AYSGtB84t2+5T8OmDOBOCMex5R7X+6FbU7STZ7XzO79wEXhjcjfxDfaqTPV2cgd/x8D7eqnQIaM
 UHAbmse49GFMTpxSvIn0lV3d7+WMWCj8xwXGYyFjKyNi08+tPDLbNRLJJMgy2fQP7AUgiXzQ9++
 fITQU1iVji4wPV/4f4r6eCO+U+vrr8rBNpMKTpCfnM+vZ3eSOZu7TNuhy2aFYDJ2ujCt1mj2tT3
 DQgi65fkrLLPTO0wiTQ==
X-Proofpoint-ORIG-GUID: 7KQSYb3DtrkjThTTkkl5p4UezAabZ_qp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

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
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 5604aba71144..f7473765f016 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3929,32 +3929,25 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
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

