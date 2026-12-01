Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158935;
	b=BqupN+cbADhEFlNfnU5MbzDO0TKAWd1u8N1npGEygCxTc4kOYHFYhjCHQswCgDlqMLvN
	 oZpYjh+1EyDBXdosNN8W2zR44IPLMasSOu0UFpytddmLrfN/uR/mCtEiMAYdhXSTzTyi9
	 mHasxEbId7NAJ3J0SDMF7iGrnoramRuTWKZcy07a6U27qKfB4f1fXHbXsJozmH2Dq5CRF
	 o3xFlCiKvooUvWfgzuzww0V6S/b3Wv1hW3mtc2yGHI50vBuK1cPKM92l5eRNQ3GZkrDCT
	 QEPx5XKcBWpx7l6SaiO5dgNd9Tdxl014p1TXfalc4HcBTX3AYRwnvLY5C1oYGuPoZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158935;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=;
	b=JloH5kh8APa3l6EV3c0kDPmI8g54ef3DRBJup8qSJuB+rHWHKpzWWIPTud9ESv+733AP
	 04zWtBjmi4OKq3zTWZ6VzQF/oVaTVTMZmVtYj8y4Oe54W2UPbRjyOh617OdcDoSSbptmK
	 u4yf+ei7G4T7CburlA6/tC0av5id80tO6KBhN1EEqqNAn+09a9WklmDgo+ur7hqf2qMYD
	 NV9bU+aOa912/3kw2PK7ZHaK4KhhHfOoL4dk/ii8JcUJ6scW8vB42NJ6as86q8xTI1+XC
	 FjRXyTjVhKWZeh/FHidTOEFWobXRaXiQkxGCRdC1rPxAIuj59HuX3CBP8BS+4JXluYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMX+BviI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="R/QEIeba";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FD7606A681
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5FD7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMX+BviI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R/QEIeba
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfPDL079541
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 21:02:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KvNSeR0MI1J
	vHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=; b=hMX+BviIuSiX+HcpH0u7tlQYwzt
	42AVOtFs0KGAPeCGCOLppJgOjYpB8QO0yK2T4gygTzwPvuE/I8jgjUx5AWMNZXdX
	Gl/wBYKA3aW0rGZ5GDYVtzlvxiIdBjq1PIfxpFTCtLaYdaIEVUzvaj0u/eWOqjIq
	6RS3YDCLgsm2Ajp7TJMLLqFhPw74r5lR+n2AVUI97NNMIVqKjhMNxwv6zln1hReY
	2iL6isdhGuvFiH+pJjh0+w8PTQ5GEBLJVX/z9SpNVE0MTpYOZO97L0uw68f+n/uj
	e73KDCntmFYdKDRcipb+coWTTCfOyvScegWFJTqot9Ct2Q9eWEHfdZgaB2A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m88854-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:02:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so8409559eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158933; x=1796763733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=;
        b=R/QEIebaytMkGgElmn4CGSBLG11msKilAMv+yhPZHRTt2qt8wbkrufETNAIXDeqZP7
         6I3pO5fnwkqzXl/ReUDc/sBaxlRSW+DNX6DAeM2VQ2clWHWzXNny6fYLTWDU0LTRH5Fi
         zXTZ5hs2WXezoARFISXERmAcFMIqyuvM1MCegHXCRT0KWoH/nS327MzYZyXjHI64zV87
         5fZlSaCJn+G8VMkOUZDNNIg2UuEkWM2BqrvlIWWU2XFkEut+f7as5/5s8mwRVzTBj4Jt
         empbOTg2txpzt2G+qXoHxOZ9N/MbWeVmvCsjlWWAqP0qhkvsTXrkK3cpkmkPn/TQVbIx
         dzkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158933; x=1796763733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=;
        b=JlWyNwvMug6q9OdRtYtm0V9ukswpPCF/AgfpFX8Jg5V8nN3FWCQt3zkJvq5D2ILSVF
         2aUxxKN7GldN/HAio3Vfaom8SZIvZoPrxMlRXSzvZgp+cGFOoGXNXed+LoY3gOb7UgaQ
         sFEasvHTx0CQXUSdO0ZUSA3WuSC6i9mgLdo9zLpwa97wW5/v7QLlP32lpnwm/7b605WW
         UUg1kol7jGOcuzULBwsYf0c01P1xUHhYch+rV5uLu4Zk1sGh8YDoXwa+TxEzwTnpl05D
         utZhG2A0/NE2zwUn6DDEy/+YL9hU6arNBaSCfzWqHEmY7bowiisqgJykpdt9D7axVNY6
         y3DQ==
X-Forwarded-Encrypted: i=1; AL+hErFdsZFGG4M0p/AoduLKq1QHVlBImAozVji35jnEY2pqltMgzaLWnnqH6Lib0lxyYIxTsQd+5UBU27GeJtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TXHUWPjj6l/y4xIjDM+motGjVfiRmuIQ2fYInsmXMjEYy1cUc
	qT6YVEsdIZcqgalO9CIbWaU3CJbxwsHv862O89GI7bifxjG1COnK3OXDjVr0/KwSxqw+ymPOrwt
	JTIO48jKv5v7D3ylaBnTNMU/rSop8VA81TnDFK2YJRqWn5UYLzbkYRZ2BKujwLgSQheU=
X-Gm-Gg: AZFdTZdoBCeRCB1hFPnBdBJj/LMElYFdrmkY6Pc/pY5ZHRrCBKp649uVf9n9+870HLh
	/LC7kdkP5GffdU3qZCVGRBCnZE4B4ZTDFxq6QMU8yWqqBREG9S3Zt9WbYcHp+JAwyG0rmF/6AEc
	n8wt5aUULD/UPsYvmk7vXQ7yp0jOBs8MprULu9Z1zaVpIdpMQ3rBJriv8OVwj105PYJEVUd94B1
	TTWiJ6DkRl82eDfnP4XeG5zJRDZzSzJI3+h0IphKGrQSiI+KiTn5y628M6vOhQlFYVcARVh8zus
	EzySi3ZUy9K4fSDQAcuL3P+yHrRxveEGyUtqdGTtLPLqASTcyKGVhGi+yDXqnEDt4oa78kirExx
	nZT9X/OtBaqrAhJnR8b16eak8Nst6lX/QAqYBw3Q8wwE1MzhxDTZcgi5HW7biv0uzByR9yjCp22
	whnJgQn6Y2wAMyv0DyDTWIRDbEemCT
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr41263731eec.29.1796158932672;
        Tue, 01 Dec 2026 13:02:12 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr41263702eec.29.1796158931929;
        Tue, 01 Dec 2026 13:02:11 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:11 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
Date: Tue,  1 Dec 2026 13:02:04 -0800
Message-Id: <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX5/vZqhxANaIv
 8Ve9EdKLCJ0ammQ6VZI3dXwp3qWG2QtSdp0xMVpVTaKU+4fYgsBwVae9J/EsFQQjRdgD0AWGcWl
 N5hL8X4Jq55X5LciD5i24HITQmKEgtQ=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f35d5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=vzFR7srYsbGdVrX1znAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: m1VaGdSKN7BiOmGxUaGyXfFkbENO9cIc
X-Proofpoint-GUID: m1VaGdSKN7BiOmGxUaGyXfFkbENO9cIc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX4M9c+ZOFbAod
 DNiZXLtkK8eJdrS+o2g1Imfvb/Lrh8NfV31Ete1mLwd9bpiJmeCSjH1uLjmmql33GmyvUGLDql3
 e0+qUDzhecpWzMksRHKXxXtQ7zWpwTAwnqbRf/hbGx9nI7nC0nbmaaMkgsBuU+ruPnvbIY/eg7e
 r+eid5byxojgOTMNl8dU40JhDL3GGpm1Hn1dVdsWLO9q7B63pgAAJbQZeqvdKeM/DVRv5RUg3Ez
 NOdOwkMk5ZX3l9C2hsK840G4jwz+eGniZ9p62K3zdRY/b9wzBgS8J80ui3Bnzi0EwwiFCVzrdsc
 IUO1jqs0SjNQsEfbRBsnei4CZkZt+LxTGO6djepvZH372YJ/dPGVKlyU/NqqImS7/t3BtypQEdn
 4SHoSf5V6twF6Ewpw57vsnWl2hLUyn/cCU6YssJRRhMzvx53BOJa3dkrUAbEZSN6LUpWVnSgnUK
 C1jQM0yTvZdN3N9CI+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010083

Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
table: a CSIPHY with only a single, unscaled power-domain has no
performance state to vote on, so running its "core" clock through
the OPP framework buys nothing over a plain clk_set_rate(). Add a
no_opp flag to struct mipi_csi2phy_soc_cfg and skip
devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
the OPP/performance-state handling in
phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
clk_round_rate()/clk_set_rate() on the timer clock only.

x1e80100 doesn't set no_opp, so this is a no-op for it. The "core"/
"timer" clock-name strings themselves stay hardcoded literals: every
SoC this driver supports uses the same two names, so there's nothing
to make configurable there.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    | 72 ++++++++++---------
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h     |  3 +
 2 files changed, 42 insertions(+), 33 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 269232499fca..8bebc943a771 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -32,40 +32,43 @@ phy_qcom_mipi_csi2_set_clock_rates(struct mipi_csi2phy_device *csi2phy,
 	unsigned long opp_rate = link_freq / 4;
 	struct dev_pm_opp *opp;
 	long timer_rate;
-	int i, pstate;
+	int i = 0, pstate;
 	int ret;
 
-	opp = dev_pm_opp_find_freq_ceil(dev, &opp_rate);
-	if (IS_ERR(opp)) {
-		dev_err(csi2phy->dev, "Couldn't find ceiling for %lld Hz\n",
-			link_freq);
-		return PTR_ERR(opp);
-	}
+	if (!csi2phy->soc_cfg->no_opp) {
+		opp = dev_pm_opp_find_freq_ceil(dev, &opp_rate);
+		if (IS_ERR(opp)) {
+			dev_err(csi2phy->dev, "Couldn't find ceiling for %lld Hz\n",
+				link_freq);
+			return PTR_ERR(opp);
+		}
 
-	pstate = 0;
-	for (i = 0; csi2phy->pd_list && i < csi2phy->pd_list->num_pds; i++) {
-		unsigned int perf;
+		pstate = 0;
+		for (i = 0; csi2phy->pd_list && i < csi2phy->pd_list->num_pds; i++) {
+			unsigned int perf;
 
-		if (!csi2phy->soc_cfg->genpds[i].scaled)
-			continue;
+			if (!csi2phy->soc_cfg->genpds[i].scaled)
+				continue;
 
-		perf = dev_pm_opp_get_required_pstate(opp, pstate);
-		pstate += 1;
+			perf = dev_pm_opp_get_required_pstate(opp, pstate);
+			pstate += 1;
 
-		ret = dev_pm_genpd_set_performance_state(csi2phy->pd_list->pd_devs[i], perf);
-		if (ret) {
-			dev_err(csi2phy->dev, "Couldn't set perf state %u\n",
-				perf);
-			dev_pm_opp_put(opp);
-			goto unset_pstate;
+			ret = dev_pm_genpd_set_performance_state(csi2phy->pd_list->pd_devs[i],
+								 perf);
+			if (ret) {
+				dev_err(csi2phy->dev, "Couldn't set perf state %u\n",
+					perf);
+				dev_pm_opp_put(opp);
+				goto unset_pstate;
+			}
 		}
-	}
-	dev_pm_opp_put(opp);
+		dev_pm_opp_put(opp);
 
-	ret = dev_pm_opp_set_rate(dev, opp_rate);
-	if (ret) {
-		dev_err(csi2phy->dev, "dev_pm_opp_set_rate() fail\n");
-		goto unset_opp_rate;
+		ret = dev_pm_opp_set_rate(dev, opp_rate);
+		if (ret) {
+			dev_err(csi2phy->dev, "dev_pm_opp_set_rate() fail\n");
+			goto unset_opp_rate;
+		}
 	}
 
 	timer_rate = clk_round_rate(csi2phy->timer_clk, link_freq / 4);
@@ -83,7 +86,8 @@ phy_qcom_mipi_csi2_set_clock_rates(struct mipi_csi2phy_device *csi2phy,
 	return 0;
 
 unset_opp_rate:
-	dev_pm_opp_set_rate(dev, 0);
+	if (!csi2phy->soc_cfg->no_opp)
+		dev_pm_opp_set_rate(dev, 0);
 
 unset_pstate:
 	while (i--) {
@@ -405,13 +409,15 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 	if (!csi2phy->timer_clk)
 		return dev_err_probe(dev, -ENODEV, "no timer clock\n");
 
-	ret = devm_pm_opp_set_clkname(dev, "core");
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to set opp clkname\n");
+	if (!csi2phy->soc_cfg->no_opp) {
+		ret = devm_pm_opp_set_clkname(dev, "core");
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set opp clkname\n");
 
-	ret = devm_pm_opp_of_add_table(dev);
-	if (ret)
-		return dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		ret = devm_pm_opp_of_add_table(dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+	}
 
 	num_supplies = csi2phy->soc_cfg->num_supplies;
 	csi2phy->supplies = devm_kzalloc(dev, sizeof(*csi2phy->supplies) * num_supplies,
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
index 7e55ae007370..6cf9e5b956f7 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
@@ -68,6 +68,9 @@ struct mipi_csi2phy_soc_cfg {
 	const char ** const clk_names;
 	const unsigned int num_clk;
 
+	/* No OPP table for this SoC's CSIPHY: skip OPP-based clock/pstate scaling. */
+	const bool no_opp;
+
 	const struct mipi_csi2_genpd *genpds;
 	const unsigned int num_genpds;
 };
-- 
2.34.1

