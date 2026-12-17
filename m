Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512301;
	b=unfdFkPkXKY9mwo1Gyk/CWryZEVYaiHAcgZVXrRC9Qd4m+vsrN8DPEPSsZkbGhRvcEiB
	 GsP/+7c0yH9qZM2t2u1DdXETk1RPu1ymZhAgnv2GSZj0TaK2UwdY+NXZ7nlnQ/MaedBW7
	 ei3pvIN4AEHsePpGDtQqAnDCyLAti1wO5ceGvYqKVrz141A2G/QhLM3hoDVZEm4p42wlq
	 ao2M/BcvSOxzXTHXQ3guk10yiQgmmoPVBSaw2AXkdTPgmEYry6DNVE+/RUDFND3sqGXk5
	 RK29RM2YOa3dxC2JGr7mWVzmS7icYjahmjo++IQTqJiDV2BeR8n6UkOomunatYx04Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=;
	b=18orC6QpZxUO8V/HXAQTz5vnaxP0n+NiOUzdB2n4aKxFuTd4kCZwNOZY5V59c++HzURX
	 F0eX2KR8QQeh+wLhkTiS+xpqa0fJE+FLt94uxHN5/xxKDRDRPENrvF7QdJjpzhadac4Qj
	 hLDNvvvzy4pG/o0IHMZRO4MihcEYf9SQ2RTelBHX4+Skp7VkG8OlxIp90Ob0rbrqgOqy1
	 6BIu0QlYeqZ/y5iVfztOFY/pTQ6cicxhWPkvERhWQvOnA5b83+Uk78KfqeixpOctjGqgv
	 hWNTISkgFeCVSOUSuJLTk5ZtgF1eF5jI3v/CbEa56O+EDn+jbdmoUY/nkBSig4eTnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCStDjjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZcx492P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A3E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCStDjjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZcx492P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQc0g453721
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=; b=fCStDjjfJHXSfkPT
	t0j3tnUf8vrCjz+UJCtaqA2/MkWDdJoSuKD/+y1aaoCjFSXrXZWkdxOqJAK57liT
	VvjpxBadxmPA3OAcU5MNRXf5bKtwiAP12DI1g44XcyKNh6ogrZZDoN1zbuUsk8j5
	lWHshjluqyWOK25/R+d/y/x+pE9OouXE6jvMkBkMoXjmHAj1cjm5vt4hOyjiS1XN
	/E2viUpYmbC6uC9ZJ6fDAC6Fk/H4KP6Xkepb4F0Ka8ZXFiIVcrcACF7UCLDdfrhs
	m3L+Q3BjeqKQKoaPCMdSpIpHyvpGbB0b5Ib1xfNyNn4bXeslSJBwDy8dmARSntRf
	UXH2Dw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2s797-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:58:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so573271a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512299; x=1798117099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=;
        b=SZcx492PSOy4a3USt82i8gNK+tX6JHeqTczhuCU0cOGHldGzF+LYe01YWKqo7UKnfJ
         RjFad5iAN1kAtlNQstjwDY1AZ+1xIljeb1Taqk0O6p3XZgjb6rN+W+Hy/erwAFM1+wc+
         fhPGvcSGWtYehTCbhqLM8rT17mk+9DmlcaHUZYh/2Q8m+vC+Iei2wov8TCaWiuZ8Lxzw
         QpKEF7slguaKqLBE+wXXYBpeTtvONcFmymBWYpSmQtVE+TTivSYm1Sk3WGvyLaE8iGXl
         6eOWkBcVK/J1J02z85vRyPvh02k67xilGj8WYJ/9x/fzeURkOvfbbWC7nhpWpeTrOLVZ
         Cbnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512299; x=1798117099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu+00ToDjJ2p7VayiuIOvzvkNIwqp7ebLbuNWYAfw6Q=;
        b=pPnxc6Z1l+hT0d0lp2vaGLo/0lLeSoeEeXXD3D4OqOwKglWmY71Owsef8Bk7jecJg2
         S7DYCpVcLfYs3jCLp9Iibdh0QoHa37wS986blXlYRdczvuXgBFKz6nQBfTlkpVsLyMNg
         DOBZnvREAdXnBlAoJstwfh79mZagNiZ9KVkEayo4XkQ/d0QyxjeAzR8p66GJkYMx3yz5
         VOtd5hGOM7etYgHPx0mUhe3LG4eevY9YWMADv3r2JQjVJXO3N+jEOCwHUgaCoXAZF6Y8
         ixndEck+zljuBDm9dVLZQWbYPNVEJl3xz04ZEq0Lqd4xFF72X6dmJVlv5xLWE2D2zBCP
         /dsg==
X-Forwarded-Encrypted: i=1; AL+hErF0nYszxWF1C6KFeAIUy6A7PwwiCgW8+Zhae9pgABRqTYm6k7vz5GMLpbzwir5NN/jA/Z6P5LVhIcxeJbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGan9m+D22yd41PEwGsVAznJuq2X/uJ8jBnJ1L5tNM1E3TRpmhI
	EsG4vFDYz211YTwAfVtsggQQZ37jya0SaWCPLm7X/czA/iCFHi32b4JwH2+zkMnVIWaju6LeTBT
	lv4zSX+5z1Kosjk87ndd+WgTkd/uXE6kwbxSSiSa2zuqBjJorSV09Kd/WhqVsfXwDgQ0=
X-Gm-Gg: AZFdTZdsUt/bvghpF5JGhRNkW/snBQ4Amxel435DmA/mlfO2avv2xRRjun6XfYZ+z6O
	HLBqjMcKNar3185YLVlppMXYf/K9kFwzRQ05oZSCnbCYGi+5+otW6BHD4yygkbehOvtyTVVuE7y
	sG8Oj5d87xVBVF8pm9+mzsTgCVL+JIMvgDAbvoEraF35WwK/DXI158X3hkoBi8hULDwnK9mL/Lt
	JhpaOmuYd8Tiq7LxjYqblOa/e55IiesOaHDGdIoTjp6OR+LjW6+2bZz42Aqc2YmV6f5p7HJCzFU
	BT+kois2Ywx6wC893wMQWZc77d+10fPRUPnVnOyvozCQCbXK/7mXPRGGdfEDFutJFkCtnOaE/J1
	XBDSrID4QqZLIkLyKY4XfvOVqCGZUJ7sUT1HSZdgZDjhMiAT4k3HJNa59XHxdiY62qEu0NYWbk8
	r3uEcVXYyUW/c=
X-Received: by 2002:a05:6a21:e081:b0:40a:59b6:1e5a with SMTP id adf61e73a8af0-429e8ab20ebmr1771170637.31.1797512298766;
        Thu, 17 Dec 2026 04:58:18 -0800 (PST)
X-Received: by 2002:a05:6a21:e081:b0:40a:59b6:1e5a with SMTP id adf61e73a8af0-429e8ab20ebmr1771143637.31.1797512298252;
        Thu, 17 Dec 2026 04:58:18 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:17 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:13 +0530
Subject: [PATCH v9 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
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
Message-Id: <20261217-glymur-phy-v3-v9-10-d3562462dfc1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5409;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=mASH1gaeqboxb48FSbUubzaqzCyXjCkpG0e5SRJRSkI=;
 b=E74uVh4uTU2j/uvLvg6JqOm4wakvoEEXrNOO5GPeOTct8AuZ9SKCqT/u6cNmwhV40R1IHAaPu
 BpCciIu3UHWCG7nDSTvmJYvyk5Bw1VgnikQbxOmsQNVIJU0bTR4Cvvf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: bAX_74HFiULqJh62ieFqcGalqYZve-1e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXzWfHIDFVOf/e
 fUAEaGk/rFwzW4xfvnTuzHPfM+N2WhfLh7QZt5WG2zYkcVLR2LOKhzrG0IupF13f6QHB70wfXNz
 i7fjgtd2sZymqhdCUR2+spu6TtJ3X5s=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23dc6c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX3smX8CNU0qiF
 h4Nwa27WSg85N6oVbu33FXDMofD3TfZqKV3Vt6ttMNvAelsiocrT46TZw1AE8XI1k7uA+fClaqE
 4ANU/6Q6MqXZN5Hu0kSxizF82ZpfLVZmtsU4xArDTUzwblxY15m9Cs9DiSLEL9byigYYnKvmqoY
 dBUTQvhn7Kn40uhB80cMmdknnFuWQk/FPvk/PN+X5MJx4tpWrV3q9EuOlf30lum3DNxtuFNSIKi
 ax+IOwkVcJSQnkqcxqn51bOclFXnZHco1JOV42GWXcyRD5Fx8Tl1xrgYgHWufWeZJMB9G0q8jrX
 UEmUtnEf0gPwdrh5vWffTEuKh5hiA27imI0CGr+gdD8xNWRavUt1EAaJBhWeqxTjDlHNGmrk0QP
 koyDEQMIDMfzqSCguxdEFlifqW8efQwy0P9VHmOSf1Xh5OwdMHSAMdUSI5M6zOXOkYCs9feeqJf
 e016JtT8+Qx6t8Ji/fA==
X-Proofpoint-GUID: bAX_74HFiULqJh62ieFqcGalqYZve-1e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power up the data lanes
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
index f00ef2db2370..e609815019dc 100644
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
@@ -4145,39 +4148,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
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

