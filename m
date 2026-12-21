Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833743;
	b=rXCQKKmv7xil+swI38zn37v73Rt4IsSw2WXRKFqWSpIC36r2PsxyiZbPQlGd9Elmgos8
	 AFDHAUcs5USG9LPM5mQZ2V9XN8O+2JmMLi21l+gu92yOfBiBAEKft/a+muR8LrLhT0CVB
	 pRO3ujliDjV2bXToeNZFJr+JhVr9rKLDJNbyWnCC8V8p232w8L5Ht+5kg9BzZEGibPjeG
	 dXKNFAdZlDTxOk1L8zvH7M1xCsCUjBgzkrq+VWpCqFNJYMdAdI1uqnism575bcF94Euu0
	 /JwMx0VZ2kqkrIJnMfIzVOlPzX3ZpisH+Oap2xewNS5VEMqBY4o93I7J0eXwGFZaOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
	b=FAjVKvvqvENZ48p2PKRTE8QbMW239ezXYvN5Jyp1KUe4J/YMUW7hnU36WEqx1/Gqbu5O
	 JpDUSH3AsED2bP2x5zclkjF9ijMJ/MAmDJEWDSDkVxrgjfEGDntiPIA5qc7BBlwek8yiQ
	 LNQIFks/Dk51cIY/k2Y0yF0LVas/vS6MGvvKrPp0lCAUmQI2NN5o9uWjkOTJZGJYwGsvg
	 v9Vfv4e5koe1GUShZPnNfIk9LKOHtunPIHDbNXunz3BxI9u3VeDwxG4pXC+UuwsrpxPev
	 1Jnby23t3yn5DobuyO2eGw0i3zsYRZRF2cX4bc1h7pYP3B7xZhHff+ZuHvU2Ovro0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB51606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB51606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4af8U1414430
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=; b=oFLHViKVzoplXH+q
	q7iz3YGUIAnb46vwUHBkxMit3opJDlgBR7/ZgRUR7AUFVcU4PNous4OpT/A99JSZ
	LkzAJpZeOdCe1LK8XBXKC4glrW8uDcnrELoBJOH4cKDfkNDZXYQxchLIOhbopiVt
	QH+8diEkgoseVX8zxdAnSJSVvP364wVfmu3J+ZBmB/pPF546Qs4eCzNCzNIbOlpm
	kKgbOLf3nG2OWYnx0KgtFVHL6kgFXi2R6UFrLsWBCM31w0UQ9RLh7uSjLYV/5ckP
	GyDE2F1324nKZLZ+goelCTzNNzPzqxsEdi/qsfx3vcNfYm077hIy2ipq2qfYbaLJ
	K7pjEQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544x8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f59742e5d1so13846835ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833742; x=1798438542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=UJ4ZRNcd0LOP4v1YC6fVBzE8UqhsFNpPyTyDcNymsBMDwnVZ2w0kFWAZ3w9Fh0iBah
         xvuhjkACwPBCisqRsA96PZ1I6NVq3zPubgv6aGQYRdppiAPBl12JSZs0cjefzrdCbExW
         dAESvqGIWwoJj0JeNECsXdAKGWEpZ9FoksDA9P2zWb8w2SrWg2WWf8AQ2/HNCZl2dpL0
         NJoNEXYhiyGjFmAbfW2WTFE9IgTkfDsF8xQUGzRcnTkJvUawJ9FsoX5W3WxzI+/2PdGH
         oLDdS1OT+Mui1niTKNp97DvWnFz1NAeveIZDZY2C2SVnJpnlfNULRwUqSnIc2iSRHjsN
         54oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833742; x=1798438542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=0zhDvgOOwmpiYtgXl1q4JgMbqtAA2VU2CY+12j3LQ6jaWPw/m4vg0PNFLuiloe3rhQ
         Hg6cdxhSucKFGhJaLRiBJ2odspH+wAAYNAnwQ8VbFpF0BKA7IVww9WLR6kqYLRTTbKrn
         NRgJ2RFQR42wkHeDCfkBksnwUUan674/o0n8bnCrzEVVBscP1+Ybe2hSFWddzLiCw2sP
         fwKMbq9ePucVrXvKar1nbO7NwQcSkPZquNiEGLuDtxUAPH+X8LnVNYCAbfZbfcycHrxX
         QARuNgfbb8z848P+TsogadcOBX+BNmWJOTbdV3U2NPSwYn8m3SFtlbs4Nk5/d+As/UIx
         3fNA==
X-Forwarded-Encrypted: i=1; AL+hErF8Pj8YRsIih7fccU8RSRjf8yctbbk7uM4+YxYWS4jtFNvJ72JjHmRdnmyaNJ3W1frv6DGInpxHhJBHnzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkVyHvC1/oLJvgmUjAq1L1qDqKY16GM9mR+BwSzROIuW+cSz+G
	ex3Q2Vnh7bZWdeH9fYPU4aFZZxKJATcB6RNbd2hMdnXaoMAllgSggMm/5eQX617YfjGI3KONWrD
	qjdXErEl6GmwJxHxFvIi8modvjFl5c5xaManUWN9GqrhFh5IslNOtC+IvQjt08b5T1KI=
X-Gm-Gg: AZFdTZeg9phGmXzIZna11CvmXEdgJjCc9GvyT7xP7liRmsSRilMHVI8Ehw045jc1b9H
	ZZqA5HFTXHZdpf9NXU71Sy3E1KLc2HcCNfj9qtDEOa7zpgSsRIDOv2MmhGQdMlR5aoSUG/dzXAf
	++8MVRQ8NQTq/Tp1Fvlt3OAXOTguHm6cC4OhqcuXGuLzwxty5+Gdug0G9y8UdND3M1+7fRia4/5
	e4fyHTs7HcGWj27bwZtOPWEZgfqanUoVYk8LCDRGgUZkH56NiGhXxpqA0cBh6hqdi8qUXqLUlZL
	Lt1Qf6brIOE4CQc1ACeoP+Lis63TOHQGA70GN3rzv/2aCdMcWAWcKG6zkrwqw/v75O9Frv0/zAw
	frPNM8+t1l9Q0OYkChcfEXweVsoz2MXiqbhnLIDpC6Q3NeEDCTRExuq54TXdtJsNj9S4CpCKDqM
	aXkll+1+PO
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211415ad.39.1797833741757;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211135ad.39.1797833741306;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:03 +0530
Subject: [PATCH v4 05/14] arm64: dts: qcom: qcs8300: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-5-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4iCwjV3AHI1+
 aRl2MJsRGsR9tVJL3UqzWDTXq8kIZxyJBN7Juxt2XFyeu/JjOLfZ8FgAsfMsnCmrzFOzcDtdn7p
 aK4etWDRXNEWo8Hy/Bg0z/57740rdbYgxgPR/pnVQwodGXBpJxlnB+5FoaSCYMtdoA0tBCcKR/E
 zWMagyvS9MT5zDu239yfqP3m3ZrMqC8Pqx71oqi4lIGHwueFUZkXFEFMWFg4wPSF/tRdeVuC4kw
 ha58btDOY/jxezxoL6nbDaM1XhckhkULkSKGA86rhY8IWOcuvyh8BIjMAyg1eooOb5OE55GD4Ot
 RM2AKqPBwkgjkVhFhSLH3yzrSQ3xsshv+IlEpM2nCyJMDTg3yQ8sfozDOcgdq0Q6xkveNsIFtEJ
 GokGmF4qyhaFGYijlzXJaKb2kuSAikOgIPPRqq2SOgXF1l+U5bOeaznOji51ryVtgMXMxl4wXSs
 Sc1+932NeVUPwO+UaoQ==
X-Proofpoint-ORIG-GUID: dlpMbXdgjwdRNC5DOuBFeBnbNgSaD9zc
X-Proofpoint-GUID: dlpMbXdgjwdRNC5DOuBFeBnbNgSaD9zc
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c40e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ue04sXPMQslyJZwQyKAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX4s7IIxqgqGgM
 Gs1XkqyAFz9gWhag4zXv/Hb5jkH96Jz3Jca5YUy4REHcfeduroZecjA3B/2Gz+Ntxau95YEnZXK
 UZobBar2A13FJaZUyCljTED7snD5e6k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS8300.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio32.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..1c903b145a841a283f64f632912ec572257e9627 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4947,6 +4947,20 @@ sdhc_ice: crypto@87c8000 {
 			power-domains = <&rpmhpd RPMHPD_CX>;
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs8300-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_1_hsphy: phy@8904000 {
 			compatible = "qcom,qcs8300-usb-hs-phy",
 				     "qcom,usb-snps-hs-7nm-phy";
@@ -6513,6 +6527,13 @@ dp_hot_plug_det: dp-hot-plug-det-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio32";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hs0_mi2s_active: hs0-mi2s-active-state {
 				pins = "gpio106", "gpio107", "gpio108", "gpio109";
 				function = "hs0_mi2s";

-- 
2.34.1

