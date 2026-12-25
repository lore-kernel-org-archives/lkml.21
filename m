Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182564;
	b=RNoAjgR5piJoZsCWFyscaZUzblTv1G+V37mci1UG65YcGIfDln7HPo52OfgVOUMZcMpU
	 n6HNtv2Az2eVW7cmZCs1xWJXkgsWSqCagqmmlPQExVpIKfjDSG/75BMag60QPgdL6uuWQ
	 gK7k1UF8DQoXNZc6yiN0BfL8H5j6afgOyr/obTTIxNYf/uP4NjxkC/ett3PLE7ws6AzsP
	 nlQcIAaHkTCOTwGBGVUjL/fpg5Ayr4mypEeeLY01qOc5V9eTwyryaUakXrmw+XabchjjO
	 h42VpqaykRwg3jzjIjUxrVd4tYNe+mDSJzbGyWAaCunVxagFwtRecWL13zcko0trGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
	b=KY3PYtQuvFHvq9pkk06/rGnkIhaNITFKlP4bPLdwLtetQvCEKIN7AWs6JwkGYYcagy2g
	 fZ8fXGpRtMIWVKlz7npu4ojKjPLAlEZSgAxXJQjSC1Ip7k9Pkv1a48KnVwhZHAYqVk2j8
	 GW95lng4AItwXAY3PNC8/2Vf7+qsssezCxLx4kupKAdk4cSWU7/6kaep3++d19rVmGlF+
	 ebRhu1os9VMxMycjHwQcWrsljRWUDjHUcdrVJpE4pcMAMjaT44aHPSpytJli6JRlKFfCh
	 n8TVkFgshIKrzAiVnVj6LcXnbc5CQ8J7e9tQjYP01sRXDP40KxSXhUWO5b0h8JPVnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/cdfCFC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4547B606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4547B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/cdfCFC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6ISI43732275
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B16Ia2kBlcC
	lxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=; b=etWVh8x4K1Esgy4QP4moeyDyLgW
	7Ro3DHJYtO+bmgJ64QmXWL43rDuUxWy9u6M1gaHLsc77wReFex6eCD/ENGiG5i5r
	LuDBg6HYtueUvwSVLszOmmCIu0tqZFJxbKKXou+IbKioT/zXTASO2+KkmI+aTPyK
	/Ole05scCLSAPMdoMN7pt/ONTw5IGOthyeULX+DDg8SFU3MY4dmVBC8WPIswGrd5
	M4d6nx5ZdxnvU3fWvIo3hOTFKvlYTs+38nT6S8CxBFHZaDBeKgvqgsJsg6qslBrq
	mB/xGG6Ur8w0Hn9dmyhh/4Uv1EJRFAQMwSVW06IS2kqFFT5PWCg9A1KSivg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v839c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10885710eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182562; x=1798787362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=d/cdfCFCILMK/EcNLiewzwy1Lj+YombxI0NuKfJWKT9uloQXA20edwT7VwNM57g95p
         oy+bX7KEKt+MGHUXV2EvmxRjdI4YFfGHfCjADq9Z7DLjT8OsxqCnLAP9apWKstn+HjV5
         at/2cv3LA6GaLi/pFfoSEjGNVn1mIhDkKKNacOHDqnx1i692MU9Q2eDS990WoIUGbANf
         4tQQMhyhRJqV72nruGvwF9iqjUEMF92Fc1S1Jx1zv0q12hFSnI3gBIJ96NKkStI0/z5h
         WNaa0W5G3OZAdprRZVXPTijLkzWojQCtfndlCUFkE6pu/Z8AwiyvykAAgxSu86AIghnN
         kICA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182562; x=1798787362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=na0WKIC3EfeuKxdN3t4wPp+wDzcmFHVamDtixOTOspQajP/GIhVwcxcOlCb7GhiX4B
         U+/rw0w8bCq4OjHIK09utJHNWhA2QF9IcwWngf/owrTQt03wexy7AjX5r4/DGIwh+Nt8
         Be0s8Lo0GGgaH29jDqPt47pwURyPyYjP9UJVYomgaNuLrQvV0ANlaeS+wJHvE2cg76vX
         lkj1mF4KF58642ZyccKVB8D1JCIxcy70ncwpQ/u8X8MeKGutppAlK4vkId/D4F5ixBDL
         WKRytzW83yk33jYYPn1QIY4HJwN6ce9cAAnk/0NnVbjbOHVxrmAlUH2fDsJSKf2EtuXx
         mz6A==
X-Forwarded-Encrypted: i=1; AL+hErFxnHYnTPVJg3KsspGrJiEEbC5mB2Ca21ShTr4L7OJriQVJuU8N1ta5MzbWwWnn5BiWJhr/lAfoQ33QM9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDJ+VIpqv3GNSVNlKELACIBBUGSJvUwaSB13ajRgqZRf7HWIlh
	pb6MN/x1dqUfHTIAY4Fw0dsETA06KsVOcXPIZQlQhJxQ7L/ewr0eQBfLqczU0ECoJ9AwWz+A8pz
	ObRAYqrRbzaT0kdOWgroybu410ZHFtVjwwehnajUmUTpBoq1Ddt89eJk+PzwBYfvUcQ0=
X-Gm-Gg: AZFdTZeDOSoypHLIaCBShNZuVR7kMkFjsoKhxpreHeYGl8Dp4flDZNIUNseDXv88Zer
	z4FIhC3cGypUVQwPqnGXhRVvwue9jFek8hs2yH5CL5KLleA9Bn34Ea/iX26i44zfZQbreqS6YZm
	BU9k3pbFUSji1o7VXo3vycJ997FfxZQcjcMT0fdSSC9psamXg3CiqqtkPizz6QxP1DnRDhO10qe
	8V7t6nZ5aQtvKfE/uneN0+JSoMqKAwITNssLoZ20GnsBRV6astdsf+wy0FFe8ZBtL6iOFo5CIu9
	xxXiAebxbnxNZeilgB28rDSEIcJDpE9VgJY9f0qqVC40KBEXmuuuXbVvq4oGmX9P2hycZWVwj4K
	fRiB+kDle8ZeYBw5NDSc2WTctXTuIxxZXaxmEpua666qWctlMJ/2H4JjskjGooVCAUrRflDKyYN
	dBWaXSAVeFpizXFXGgSQiH2zRQECsivTADQFmgwGX/IfI=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331539eec.16.1798182562305;
        Thu, 24 Dec 2026 23:09:22 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331503eec.16.1798182561821;
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 2/3] arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
Date: Fri, 25 Dec 2026 15:09:00 +0800
Message-ID: <20261225070901.1302584-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfXzVZhGfK4cL+7
 5rnWbL1htHoozKpk11cHolZsYixUhVz2W3LXDVK5fDWt3IR9yj+Bn5oeuqT7LWjdpCPQ5974MUo
 0EddXMLdUlWcRcWyIbAob6i29SiKaVc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX4TFdSgs56H0z
 zDlwu/6DjR2chU/2iPdMbPXxBWiJwk5uqWbnxrgcaq1p3EZFO2UhlbD/BPmJUlV8on8RLPTHTU9
 TxBW1Uk+sYO1Gs8Dm0ePhcy4r5eViE9wGSNmd11pVCsTvz2dRUMI2SZoJbtJstGfnpHmEywp2KT
 rG73WaCYoCs2NqjQZawp5HV3nMrtA3ZeemrxueP1wbQAOjEEry+D+Yj4wY10l5JPUZnYYlPD5Jk
 PLOi/QNPgfMOaejm7Ksr+EEN1MeSOxjs5kGMGunEQ+MBWJ9rdp7gWUiyz3gxdRH3kaoNB8wSYHT
 gPkxl63AFnuDMIroutKmLgl+82Ar3BRbQ2BjDlFnArYVGFRyqpBAbOsDvzoM2ALs5WBFqXjWdop
 wNn/wzpOkbVLfk/ez0bAx1HP2Cf6e8IV+hUBphElZr5rSswoBhjJQuGsxduJHQKJjjtHudWZPMP
 Ef8y8uRe/ldA1GfVjGw==
X-Proofpoint-GUID: at--PsF85cQGsCikhwWMO9bQvlVMk1ks
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e16a3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=9Fb0hRtMdPRZFodd3uAA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: at--PsF85cQGsCikhwWMO9bQvlVMk1ks
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Enable both MDSS instances, the four DP controllers and the eDP0-3 PHYs
on the Nord Ride Embedded board and describe the eDP0-3 connectors,
their 4 data lanes and supported link frequencies.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..623db1dde2ae 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -56,6 +56,54 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 		};
 	};
 
+	dp0_connector: connector-dp0 {
+		compatible = "dp-connector";
+		label = "eDP0";
+		type = "full-size";
+
+		port {
+			dp0_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp0_out>;
+			};
+		};
+	};
+
+	dp1_connector: connector-dp1 {
+		compatible = "dp-connector";
+		label = "eDP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp1_out>;
+			};
+		};
+	};
+
+	dp2_connector: connector-dp2 {
+		compatible = "dp-connector";
+		label = "eDP2";
+		type = "full-size";
+
+		port {
+			dp2_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp0_out>;
+			};
+		};
+	};
+
+	dp3_connector: connector-dp3 {
+		compatible = "dp-connector";
+		label = "eDP3";
+		type = "full-size";
+
+		port {
+			dp3_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp1_out>;
+			};
+		};
+	};
+
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_wcn_3p3";
@@ -622,6 +670,82 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp0_connector_in>;
+};
+
+&mdss0_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss0_dp1 {
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&mdss0_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1 {
+	status = "okay";
+};
+
+&mdss1_dp0 {
+	status = "okay";
+};
+
+&mdss1_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp2_connector_in>;
+};
+
+&mdss1_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1_dp1 {
+	status = "okay";
+};
+
+&mdss1_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp3_connector_in>;
+};
+
+&mdss1_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;
-- 
2.43.0

