Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260040;
	b=NaSpmwn1ZxkPLCK5ZHuyoc3EH0XhNeH2KJ/25S0wiq1ZIXkN03xD1Fa4qNuXD7Y7HWCi
	 5lOJ8qah1vC3vUvpVIa2AdVpPE4hITWNVLmZfHpLIx8hHc/ytOR47DaUXjysg7KscLpup
	 c/NOxbLZZLvUTcd5qFN73M0s53Mle8Y7u5UPlHThhBhqYTabgIUwETZ4EpTPg4kjAt8YP
	 0D+jjYp7LURxnL0LhoYrbJ+xMAOBwKZQUH7EjwV9KiFQ1RlpBcdTFkgkfP1lN+Rp6oAD/
	 c+slV0RONzztCFYEvA//HvtxIT/Eze6CDSx55yGDsQ9K58sdmaUNBxLTtNFzCaqNHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
	b=SNQ/KNwR/Q8HJGSxlUiQ2J6m9S4mFSkKXhYTo33pLn1eJjk/VVaQdcMEWT/fxWCVE1zp
	 9o/KtNd2eyQGlB+JDQy1NecGMAGojtWdtoEOSm1RN+ooBMNNEEPXMH1VjxVcNH9nXmU5Y
	 Ov0pvvIJaOTaJbFs7LvNdrqPYJMXgO5QBqlOSxgKrNrzfIGUb/K84kv8247Mj0ejudoFh
	 Btwu2Xs1wmTxzl4ytSyg8fJ4r8ZqzSC/zJIJHQUD71gJ9+JyegzbZ19rUiTSBYtN5YfT3
	 IqbHGQlu1S6LRDoHiBc1sK+Gi3fBlW5sFwmTN6PxPQV+LFPDGQfd9cMsAtLor3a7j/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X8Ui7l/V";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ot/05wj/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B956606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B956606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X8Ui7l/V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ot/05wj/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjv462297348
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=X8Ui7l/V/w/+H9Mm
	vLVyac/biBCVUrrZZejoQWeqInM5kBjMEN3Bk0o2tQEnANzv0J8FPaoHDgpKvLmA
	DoKQoHuMIOEGcbthUAn+wTZn/pZdNv3qbaTGyQ0zkXu4PrfE7WAD71gqgqJrTEa5
	fw9co/8eO4D+IB9g+7BQ65aBJ+lUhiuagq/9pV/R9+BMzMY2e2T6M+HUil1OfyuQ
	o1dAQD0D1OjRqPFkBMEPyM7W+0oFHR1IDodbkMXRdmLUm4ff7BqqaM7VRNZAINmg
	vd39JfKs56AVAtt4otsN034I8pZ3B3W0rcuNvcy6V6GwlMbIi/mMwTB1rtxq8T6g
	ih9KtA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu97gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so376041a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260038; x=1797864838; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=Ot/05wj/L2q/S3WncyZQT0RHHAkBOAyPGGEBo+h60TiRgoAYBXcH4wNXxm4rEWPV5S
         3/uuhIkZghvAcTH7yQMVMyjb+TCg+x3MsrL08TD/WZEKQI87ccNygaj3WhmlJffxhvd6
         +cY4IJR+mQlPUmV84zgB9/ga15Vm/IANm+IDeHSE9n6J3kHCVJ4axuEuJmm0kUYGN6Br
         mbh21d3oYwM8PBXz8X1mo6MKaB4ZY5ToQ9mQCLlKHnqIJ48FdLyQmj7g5G+Fn0EQDJsq
         qhLqWKuNa3eKJwbN13gSZ86GtnVDVH0ZjIc4LfMbWMck0xRN6B1atHBEnoXUiRs8L+kM
         MulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260038; x=1797864838;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=I8DjBzJIVei83Q6V8+pwlemgWLJ4OTJNRSnQvyWsULtcpKq3s5BBG9cXarFKUXarCO
         bxpOnun+5t8CoaHL2jFlZR7HWGyQEfyDQYZzoow1sM3ZXn7dkOQycurXcJ0g6A1liWXf
         T/YdAb/UyBgG9/o12Uj4/uJrP6N1v8vemaPdGvhNJ6uwdsFIqBTOv9uZbIR9JDAH+ihz
         Pn7nZKYrNcDJiQGd4pCsmRZE52DqybdvR3sdjFWzhQfBtTt+fK7IDauXlwrcPXC7MFpu
         6CQc7FW+VDnNLe1Mu9QG3pnHDs6CkOR/raRnPsez2vd2m7gdjp1KxGHm03LFZo/ty2Y5
         hk+Q==
X-Forwarded-Encrypted: i=1; AL+hErGlgSdfrNJ+KhUaBPEIQ63KNoryri98cozvX0M8iLR5dM5qCnHWURIB6Tcfzz9JlQds+DzTkPuok+U4NS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFKuhM0b9h6N4xs52GY8nSSWBbAI1QdPzqDsOoOYyfgdWNx0si
	f6Aki5PriWzRoq9RX7bAX04Sz7SA7UJcwgtWp+BtyPuNkXVwan0+WdThtg+rAIPwUtwmP8dFlgJ
	m62T4VEypw2rxutKIncU0hgkULdrM6KvwnxBHwUkqL4nTBKa4NcBymvFeZznUbtjq504=
X-Gm-Gg: AZFdTZcG7NKW3RrmO3oFIi6Qxr0i6R3jC/FWuKXV7qTbwIpLViQkhpJh9eK6CVaqKA6
	zaa9ZWQqgcBdWAOmvt8BK9p+GTJOkaY96KfEDEhKWE0LO0fywsWqdfbYRhssjz0nqP1HF4UvYjc
	0lF28NZdE5HxQbO1VhfXxVpjFFHdTCoBXgM39/ZbcxHU1WRNIo8lmkzWkhGShR6WS+IJxGjDmyR
	ATngptf5+lmi3B9Lc4/bko1Ft7hdQm4zZlvGJ7Xv3qLI80NDrlLbsG6Fkzge11RmeGLVatIcqmR
	rssGOTGSX7R0XUJXQYu+oQnbsCB1or8IIajYTKJzd2n9UsMxUA0B3Iem3hfkk+zg3iJYZlFKyUV
	n9ujxzvCcPnlf1c4H0H/J5IVlfewKAR3BJjXTnanYzLKHMcPrlvdtwCAFKDD0lnhx5Te2JVMUJk
	L6esU=
X-Received: by 2002:a17:90b:4c85:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b8e06c1b80mr5325359a91.40.1797260038058;
        Mon, 14 Dec 2026 06:53:58 -0800 (PST)
X-Received: by 2002:a17:90b:4c85:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b8e06c1b80mr5325322a91.40.1797260037551;
        Mon, 14 Dec 2026 06:53:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:57 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:11 +0530
Subject: [PATCH net-next v5 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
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
Message-Id: <20261214-shikra_ethernet-v5-4-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=udPed/e1OEADTAGoZc7HUTri8bG7J9xY29xzFXTHNqUKzhWok/Mo4gA0BUtRVDdbBjWh+Ngf1
 3eDIH1wtpdvDP8nNkYW6JGdLcPYJ/T98z4xGgV2j0PtW1Kje8xq+g1B
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwbkRCCEBTWrP
 xqAIJdbUI8c4gz2UJ3kGdQTFq0QSXwdnLFzZNUG8CvYvvoR0CAJ8N30RefnySiElWSOSMQ325xM
 cq8usXwS5xJ2l5npPeu+XIvKH+XQx1/9xTQH17fYELexc4xtXMnnK1LAyeBZcwNgtsOyv+3rOND
 +Wg0b+/EMhAL1l38I+rU/L2Gbuj2d1QctAYap7nyXJDM//Li6cXSEYzYmT2Rhx5l7XSdjXKHaiG
 TN6RbLQkvcpmiYULSqcCH/WpnPBG2q5SXSd1munKGtgopH7zIwSCVoAcOSkxnW8Hx1zh2kQY2Yl
 /RMeYA2TmBoMBNgkiioFxjcSvfwRGA3ysvaHdSJFLJZkAkN0Ak/CerhNaNvZjqyZKOdGaZV8Eq+
 KAVAZzankxuI2jkoZOA/ZL4Qv8CpWG5YmOVq1k4yDLjxsgadVRbiZdbZw87PISWdzSFjLZ84JM+
 YOPsAobf8UAsA4mp2EA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200307 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: s4ei8qCfhVSGoVUNNno54VW7QkhvWpxO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzsGBDBce57tq
 de8FhqE5FLvms688Gs+FT4J+M2Wf7z2JoLP+2XfUUfZh1GLMwo/FNfXcXhqkTcOl/bFqJ8Bjn0j
 RfN/7iwAOFlbGT/vrZVN8llFlkvptDk=
X-Proofpoint-GUID: s4ei8qCfhVSGoVUNNno54VW7QkhvWpxO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1

