Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724070;
	b=OfSQww8bXERwP34zcB8QxUx6bvOu9zLgiBT+tqZTj0/yPQ9VS6GZQ+OMMWx5teRAKxNR
	 8NABK+HGHGeq80ghkMkwaoD9L7/NiUSM5TxepiUDiHct3XoBTf76Ft/8nzgyR8p+3QHX+
	 S4oq11SoT8S7V2kb/Ca9o6ZzIgyMH5rW5kmjE8DbgZf9QPzLTPkojfsRqJKFhMYzP7XJ4
	 tidvCDhwWPZPFk/Ii7XTn/Ekggv6gr0rdkgWLSC1rtjHPKoH6CT5NgHt/sLstClc/uuCl
	 NrujrhUzkgtOPBzSiEopCCrz5o7Jvh4O/XMSx10Eh0W56CTE7Z+03RceUoEhd9Jr4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
	b=MPWElavVbPgPIWKvBVjhwtRFGPg1kloWrGAydgO+StRkhUuEZYVVsKfNG3hsjiLH5+8D
	 aenWfX/7oLym0nExLYb/z2zWW2GJ6af7TONQ+FXRgX135NiZy63HT8m0EbOfc/dqTxahD
	 fQNeyNokS2/ahOBqwPyalgUSC8MmjZawOiw+CudE1KDv/OzovhXiknin2oi4iybovypJg
	 KAgAmq7c4KJEtDNlJgRmj2Hv9kwtCIkUP51A0UnWC2DU2kHcs+m1f5vrL5xsFj/xwiVQU
	 on+UG7NmmrDfDcm7KXYDxBAiYCQPWsZsg8atnGdkXx6K9EfN189u6a23sqtxkwmL2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0409606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0409606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887GWQ2872397
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UBEfNrGx7pEwuMe6b0GVDd
	YIL0GVd0vPKawI4pFbT6A=; b=I4awZaCbmSYma3dgLZF+52DZDhlBXQdIDT73w6
	DDg9DYoMx0Vkyb7kOsD/yctTvla1kK6z5Gg/RJDaHPYowrxhGZ4cSXI3dZh4eQl+
	aGN1xcYysYtakoakQpZW/oJEb0/34O9IoJP0D62fGnO9Vl8c/9ND3cYFy3Dl4rkU
	WRsMdiJCxkhS2UvTZcaMmVtjwcu2NhAyIcZgR3VJ9KHbcId1FKDmxDMcSTSN42jp
	+YmBzdPxgd+IXwveFSDZtcgChwaMtRd+JiPjeWfPm1pOPag43X1UkCt8Xmkm1XJe
	Mdl2tOlvOHHC3KppEjRzEu6YDbLAXBa2fULUsEQq2Q/M9kKA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8dyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:01:08 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5437a1d6688so904621b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724068; x=1797328868; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=i2EGevDtWegfYWAGxofB7aa7jDVIjq8l9u1xmZfv5NPSkJVNSKt6eQZOktToQaRWU8
         9U7H5KBgX4mtOO20LIFhWCXPhUCK8OnA4hGA6O/E+QgGmzL6fnMlPZYBKSxtNJzEeczI
         iKOFlxQ8oMRPLWK9JaKyUJjULFCjaIhYMISkIC5TnlWpr2GjAnqTqeBXkssT/BIMRxQd
         k3c0JCZSGqcvEM0O4vg7V8/1P5gfqLrnXsTCOW8qs20rYdvQQsdx8ix9iHJPkZnJUlUm
         KmQvq+E9SGfYqGf/LpP3oEoAi5buOlImgsIslx1JOLersrzSiX4YOxfC+cdZso2N1AqH
         PVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724068; x=1797328868;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=jBqjNKr6jjbLWR/2c1DKjrtsRbfCin57QuKh/30fWo+1Vjp40VQ8DhpMSYBHTPIHr3
         Qku0t+fUbgvfcThxnsJoVosL+uUnf4nhbTELsNGS0S0tjKVo8W/FOiy92L3MsIaBPmdf
         4JpZS8HwoX5r9BZqejIkV1M2aQvXfJV8/2RFm7pYcauX9QG0y4AwVDOydAR+ngzjXqId
         QSWbujga3o0zCPsl+lCRry4fEGZCvf9Z/AifliPyb4jIfINo83FxqaFLjwXnpcX3EtG+
         dkwks/YaBCDRJLmMd2TBQH6wravQnd676+gKMeg0x2/6l3JzFO+DnbczJ8ZSvJpSydS3
         9cow==
X-Forwarded-Encrypted: i=1; AL+hErFoAWBkdX2byyo3Fln7gffvFtfO3WH38PfctD1z6r90Azy7yyELo4LI6sdYYyMvvaKpdiaAkIsj/XWmMcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+CKDck4t0QNqenDPlQkpLtJbpPFL8wHdqdGQ4NemNH6oQxI4V
	vXKSFohCzZ07lmUGF6p3CT0FyiCgmIs/yE5b5EAnxQZjiKL+NkV7zqXGgvQC0rzp+rwfqDb86rO
	BRizZA18GuRjNzUbZEz6S3zc3ecUqrdTOLwVEKjfiUWzBEiVGK70TWSei8qZEa0WP/3w=
X-Gm-Gg: AZFdTZcJkIOqAgF1KrxQybBeZkNBiGy3yS6Z2R8hh7BSmoGmU+bCLEsVlEXLcnpIn39
	bK0sHSGwopyFULOJi19KuHVPCBCDnd4fsvjufK+hvvuYTWQzxL50s2jO/JiN6f3Y/BDPXDCnsx4
	x/RROF7lQ9WaGK2bHi94seiATGry7eqMdwh99ZyHw6JYmJaLRiOlVfmwjr1VkjKBzXUr3ynyVPf
	Pu7gOkjrvffmx76ulaNv/2Wetdz1eioz/fpcNOcfHQ5JJ3+A7gRv4RCPVPkDod+kh/j0ClO2bb0
	z0nkdgqTji5kNKZebUgk+v3oSBYqo/p9M0IfCl+mlCzmB0qW396Kdp+NLHPAKMexzUZa1i22EAO
	VncYTl7L4ewZxtHSh61PVy3vy1Me/IgC6m65sYprS0JH3aqenx7AmWvXsYYDjZN6J3cq2I+dyVR
	8173RJ/9CAjDcaXgxArdI=
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141371fac.1.1796724068233;
        Tue, 08 Dec 2026 02:01:08 -0800 (PST)
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141343fac.1.1796724067716;
        Tue, 08 Dec 2026 02:01:07 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bff9c977sm10093873fac.9.2026.12.08.02.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:01:06 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 02:01:01 -0800
Subject: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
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
Message-Id: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFzVF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3fScyvjkvOLi+JQSXeM0g+Qkk8Qkc3PDJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBmBpsbbwAAAA==
X-Change-ID: 20261208-gly_cnss_dt-3f0cb4ab771b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: f9fzDDQ2aEt25Ngz8Cli6EG0cAuSoem4
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17d564 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NMMSokoxfB9Mjfr2vlYA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX6skJ8TE/RGmp
 bO51OT7rMIMfDUymnozgNIQ/5Do6589JUmPGdBLVbAm8NYtqZKU47xhPcaOrv1kklap2lxLkQpL
 mtZ+sb5YT4/zljSXNt0rAf7Pu93qqg0=
X-Proofpoint-GUID: f9fzDDQ2aEt25Ngz8Cli6EG0cAuSoem4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX1/tzx9F2C/qI
 dlQX0C7UKLwq4Rs32l2rp35vKRRsqW4zNzf3G5oGyldV2ESKq4GDUIxCP9U6K2NFdULCF1SJ9SI
 +6QDfxmNfaHer+5MQQ8y8x5a3f61R/h7NYG5IodrkBX62CdXOfLYprs1D+E6Q8IZFDuL1nar265
 bGFI2y2pIr04l915fF+tjtIo4cucmFnE5fpgAxTSwoqFk1dVcZ8FOuGJHhEn0B1b3j/73raDenU
 j8fG9sHhQ15XalfAgu0+objrgh2oO6T3YqXxP2A6yqZoVyUwdAsSDTeE/+GFaPOcRXCE2JYum3y
 yvMpwz0xTB3W/NcgLUCKz8revFCTYeOI59gFGr1PnywQceaakbYXtXnk34ZHHJSfkXYryLY3O/a
 fbeR9viZnLZSgYEmDIbn7aC1nxCLzyuTrrTEfU+WfHZx5b3nqNlrIoh541Rd7zMJPWf+CrF7FTZ
 qMccJFXYF9CPk4DvwXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
topology.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
 arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..cb22a6c3e0a5 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -2,13 +2,14 @@
 /*
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 /dts-v1/;
 
 #include "glymur-cob.dtsi"
 #include "glymur-crd.dtsi"
+#include "glymur-m2-wifi-bt.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
new file mode 100644
index 000000000000..f1a689761993
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
+ * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
+ * the dedicated "pcie-m2-e-connector". Include this file if more types of
+ * M.2 cards may be attached.
+ */
+
+/ {
+	/delete-node/ wcn7850-pmu;
+	/delete-node/ regulator-wcn-0p95;
+
+	wifi-bt-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
+
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&wcn_wlan_bt_en>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
+			};
+		};
+	};
+};
+
+&pcie4_port0 {
+	/delete-node/ wifi@0;
+
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
+};
+
+&uart14 {
+	/delete-node/ bluetooth;
+
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
+	};
+};

---
base-commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b
change-id: 20261208-gly_cnss_dt-3f0cb4ab771b

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

