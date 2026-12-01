Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095725;
	b=jI2EG1TxboVZzzY29hOuZBueiSMvMWTkZAj4sHrUdNm+j4MQbfIcId7Ys13OMgwm7YdF
	 0HAAYe6GkPXjcatCNnGdTY8mDixfCr6hdQwBkhFgk4lA1hscy3ovr7BF2jGD+S/6HvM6a
	 Nj5oUTDT/rbrRc3X+ZGdEvgJivrdTpycjwCTlOeL1Pa9mygJB2rzQyVCI1tstVFGhCu4D
	 gXq35rReoMBEic+/MxE498c0ozzr2YiIbUA5Qy2j43wdROfasmjPjl9RKQEx+V9VzNvfO
	 +AxjLz7UNL2NFXrqg/ZavwHAqu1bzYcPCQbeAMYyR7S8knK7epRgThyo9KNe36rK3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
	b=uNFPS+ky720MnxSmTb6IfqVc89qOFbYdd8TsD9Eww63PR6VFDlgHgmx9/lV07O1goOhe
	 YDA0Czph+pOwpl9TAKGyldmvzM3fKlA/qS7g/UgvSZckmuMSMEO0SwgCDDmP4PiQAUOBj
	 jk8VTyyzdS7Ul8aG5GC0kyjzyemhdC7CIs0Ak3MgTG4hUXxtUhvJU9NeJMlV66k8Aud2e
	 4mHskbN3Md33ph2obrFQ9cM7t5cb5Ts/zFle0wINCQTL4iCbj+qTgqvN+XARGYFG6nNED
	 7Ui5wn1MLwVF7X9tlU9vGxmK31a80Wt15ZYkzN8vodFiPzCZ6KOd+zJBiMB+lw+Uu5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948A9606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEIRkLvq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHM3vqir
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L4ve024504
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 03:28:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=; b=fEIRkLvqAZHOYlzs
	68qdJ6q8fVz+T53KnYanepwH4SQN0xz1jb1MgUtaNnAIssP3W3k8HU7IUjReDI+C
	dU/rKcaSAA2x0yAwq5iE6iRWMANnI3Olh/w02nShU8/vqQgTiHxxQk6wrH78pkpd
	g80/q/INxQQk9ZIw/FHrPB7AU4Ia29tzhPiPkZoYfsomIZXFwFysQrtJPJwq257c
	kYmxEi5/2T82/MqHqHGBb5rtLNV8Ft0bPJaDaZOyEf9qESBXYlavATAIXJjZsWBU
	GHnTOrOp2aiHp1MxNy1pQ5onAlEV53qD4bOb8iReqvIxu8t5e3XIRVYThuaXPxXW
	exfCig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsecw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:28:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a1db3cd3cso565825185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095723; x=1796700523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=SHM3vqirR7ses5k53ApEiE+Z/lQBvLRG/VtZVXj5Wnllo8VKixs/QIAsHcihnolzID
         jWWmtc+PmV6fD+D3z3XodISMZwLr5HsJrb/yGDd2zd4y85sVJBtQofqYzA9JvgS4/T1Y
         VQL9D7ovA3DGUiMTxa9hQZ4xwz3Vhf+1B9TARSOCvns6wM3UpWBUqS+yjqJnAWeDOTDV
         Vzb4lyQNesKEnz8r9kYsH24QYTw2DGVHXkTPwNhvGD8A71qr+7t7M5pPHrJ87bGG9yiv
         eilwYQHACp9B2vNJJy9DIY5QjnIPj5wZ1tYL1dFcONvJfSvikznnUnoLT419fFn5ZCVx
         LIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095723; x=1796700523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZA+7kTH2yM0MQa0NUTQDEkDLFWdCF4ExCvTV0ZLvE8A=;
        b=M6lgVsxguO1Swgk7fi0sTV7wGLI8d5oBfkstsu/rWUw1PLajYI5GUs066A+hgxuj/B
         07a6/uwNPamEiMAsRKK8p1ynUqNqJ7TIyOh7QztgHn0rWr58ZoXzkgUZJ6u6BTqjri/W
         WzzU8V17t/D2Q7zRVuJpqgFDvYmA9IO6M1vD1x6A2v7g+bycSpZNqPoMqOE9Xc0ZjOhf
         EoptPCIz/JqtsYGXnlX07O3S7LGCZeEW5gy02j5q3h5f8Yx9BRWvsYyvER3DjnGQSXsK
         /o63732mxDNe17VnSp61v3E2H6AefGBD2QF4ysMSKupg/dSAI3MD4fqScb66W7afXPcb
         EdVA==
X-Forwarded-Encrypted: i=1; AL+hErF62z8zdP+6bRmLDZ6bYfHgYnk1pz3y8l2m0rcPFchPLY5PZqLr6l2JzeXYMorA27eIeS/kmZmRYjwMfvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+5+ws98UONBvF4902U63kBqYWEMnRRjfjSSA2U7bzkzNx3LIw
	gA3uAQBz0m/emw76d1sD9njlNWVX8S0zYH4HdxjWU5h8ilcZwm0IBgaXpmAWUlnGFHnzEIssUzO
	0QuEWRkmK+G3QzfXcqoP16j/38rMUseu5ade/Rfyhk9cokG2IauuuGWqvum31ZibsPFU=
X-Gm-Gg: AZFdTZfZlCqSOk7sjmHJDc/KTj0q6KqnNC96DQ4q/rYBiSXT9hXiHKHM4eEtZAQEa6O
	w3TkCLjPj3hWBJajServTcGOVwr2t3DhNMVPGEsxaDC9ftAjFDdcDvljmP9+blJg1BcCEXloV9n
	LLkrw33+SP+Qi3mujYM/+cdQmi0Q2EWlWMyh8fcXN0CzaDpTeUGBZzLa1jWKexindG/5jilJaOB
	1Z4oUHsjmpkGPS6YpwK6Jm4dxRQtlPvCh0PTxW/cLtJ9gUaLqXawaNrTX9pGy8Oej2Bo+59igiB
	e5S8SxPQ8bA3SsbjfCb4kxnZxJCZJctIJxEYERXp7BVKGDSSxv7/Mknq5IezKejA7Dt9CwosXIL
	hx9DlqNI5PuvlL1WKftCY/N2J2ubZYsVSbBtzznQtYPyUqDigNcfTxUdAElvOAKbaKYV/osE8WR
	dremg7/TpcU6q0XOcS4ceBa3q/2H6usH0+snenCEBq
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830382585a.54.1796095722799;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
X-Received: by 2002:a05:620a:6011:b0:949:733e:ddd8 with SMTP id af79cd13be357-949ba9ef1c1mr5830381085a.54.1796095722417;
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:42 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:08 +0800
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=1848;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=pF/Tgx8ats0ga3dV0XaXVtRiK49jFy3qRrcqgWnVl9g=;
 b=+ssITW4r/GIYTEkvVQIID+9WNDQY8NQnRk66psFvhakfKGjx1UluzIEHEsIiuFXxwlCnUXTgY
 G1jsyKA90dbCHq+JO5MjxCN0lrVpky52C1Rc7EdEs0GtH5EoxI9WzrQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfXxFPZV5kAnvvN
 ljj+Tg4/Bw6GQ8sktyCW6nONw0UuiaZBS+yEaUcHzzBbmD9pH249SjhcsNcBgEBX3nOsH5r2poe
 Ar0xAMcf0JMjZ+w7LkuR/isBNoJJhW0HbasKQTmaqK8p6eG3b2N3WCpgNvByrnOYqMJULLCnOaC
 PekQYEgxFl1LQPNDy7Y56/Q2Us/m467GHGSHsnYJGIN94Opj/hcuk516m7HWHnIdtdytBOZqGzp
 oZujF4gcYikMR7KroB13M5Jkwr4UrIi+8lDq9GUflbKts9rrCTZgqKBT/fV+kvueTj6LEyd82rz
 /iR0oVyfeHbZ/JuWN9RXKgQDWecvsrysvN74T3NTk78JljqYJdUa+GPNX+zFSPPxUyrF53JiUkR
 n4fhauR26lW6Onwf0Es02g6UHrkgyNSgSS/O7MaQSiH46gytddOW/5jmt9QMc6l89Nt6Le/gmYA
 fgaR4tuXBJSb3VcC6Wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX45HCvZqh6nFm
 sIbB28GeOP7Ha/7zfmQzdZ19s4iY59qpm8Wg35C/aR+BF1PBaCZCEZ1HZvBwiuolFt6zE0VbTZh
 IcUv0qVLRjcfhk7RhLxfImy6iB4lgl8=
X-Proofpoint-GUID: LTqv34Dn_9gLLH2P7diKvi54oAtQKsWg
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e3eeb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: LTqv34Dn_9gLLH2P7diKvi54oAtQKsWg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010013

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 MCLK and reset pin states, so that camera
module overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 484cb9ee18a22540561d1320f6921db37b849312..821d1960de6089833874419334297c0913650855 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam1_default: cam1-default-state {
+		mclk-pins {
+			pins = "gpio97";
+			function = "cam_mclk";
+			drive-strength = <16>;
+			bias-disable;
+		};
+
+		reset-n-pins {
+			pins = "gpio110";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

