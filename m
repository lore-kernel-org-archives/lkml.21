Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576062;
	b=EKWiwkJQ448XJPb0oGB/aLlowsC8x8z7c5HgobUrJnu8PrzWlFoQC6WypqJfOMyNqK5J
	 VorqNcYcdN1B8GsHfm7IwZKjY5b0riKvq6iLVRoHpnKggAWAH0CjoVumbAcnwNUOBJEOX
	 Rszgtmf/R9mjzYNm9JVvdrpBXqnpmqjq4EkWAMB11MKwg6obR19ayWhq8F09e7Ebs9ArN
	 TOWcOWB4Mng99wXUNCmLMhEcksci9WslPe5F4d/VOx0MIa0xGtm5eKDWSyAeEPDI1+4ML
	 4SX0vKX5uvhpOObkd1wjUFFTd4rwV1IEUm6dLxEKNN4+QHaX5NhiH6AUKsPg2tLqzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
	b=xFBhhYHH1f1kNAzfCI4iErxdMC6KmNSMqjIXD04vNTluWfX/lCM2xyZQWWdEiO/ExiFe
	 2JRLGfowLV1my5HMyAvK3eTCLOZBI79eD4pyoBrbnLYquEpCd6QAgPIdAOHRbW8CTchv/
	 aAEhQQxaOKzYMchWW2MWaAqQ6nep3qPxUH5kW/s390KKUfpi/iOOJRtJVM6/PWH93wCFU
	 5RQANR27L1rjB3vkuSbcskZd49MQeBZdh4Dul59T7OY6hJCO+kWfjXzawFnocKX0vZOa2
	 jdfC8XSCpvpiXHee02Pxg66x7lNJCqnBWwFx9RC8NxiuV0gbntLushbThtcQ2+8M9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB51606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXptzZzB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6HMwP2967187
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=jTNumcX8VpyQmTUt
	18GI0SKP1gMTBHt8LTImJdy1MBjkLD5d7RnHKHt6wfDhNih/AMiMYnwyICK2oj6S
	e+dFEX8rDMx69KEbSaF1k6/7yhDnZ+t4/SJ0l1YIOvo82hhI8sbH6Z9Sg8puH3s0
	sJk4iW1qkXalsh+f0OFyQBO/PWGLjvFkrlqV4gC+tAzA77gIlY92RV1aCo5xQjTW
	ZO2jAXRHoKa8m+g04KIUe6woDiIyk48oWp8SF7eNQ6/b0g8eP9oeSpEUKv9cY4xv
	fME8zMrZHbeqWQnnLTtCNGV/VXtdXUiSqxEITxVAi7U5+odQdUqvBIrinGC8OhMy
	0tELlg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea82am-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2283d705fso303388b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576060; x=1798180860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=PXptzZzBTgj9nQrCtzUDuEVCuPIj15V4i0kwiwC2rKa6HpYaUyw/IMG2srZ4fKuTM6
         s9lJyAIaS6XlrSKGdmyAgn1iW1TAOU/mfCpSaRukCRhP324csLhLBp4cfitzVN050HiL
         bJ8T3qpoWGB2ykPnWhv+ewKvy7F7n2WIbTUEInpBkyJVhy/uYQL4dzrSqjOZndmMU6c+
         peN/keZCfebWUyNCfKb5EhE70bYnFo9e44rZDXOrW9kNh5l9NOL1YmWteSk4Qny4uF0J
         Xr7JDNCrNDKOVCepxe0RgcBCZUhuxeKbqvGM5PzA/3qUPZFNfk4H16GISMuqFI1D5ciF
         ytJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576060; x=1798180860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=JntXJMgdjBkl/S6V9bWvBZ6Tot/Ka1um0OnqLlXSgKws66mzYEmF9CGseguneNF5oY
         vUzc02cMoZXiehCXA1g4L2kbAb86ps79sFP5KCwDbUWfBIHHqSCzFgynK+n8tNAQMicj
         nCVqRhmry3c0ycbte7gIgRzyGp7v9i+epwxA2unwxCp4QZIHs7TqlWkuI046IqcCVz2L
         6VFpebHOyxDjH4XVvRgKEPiUnIZOHzulvgBQ8gTswqTKFY9Efiu8rV6WV+wL9koJ/aHI
         gdpJf+IUKNW3cp2K8wmILbVde5S38iTT6DBmjJqIWRcES3rtgt+cNmqI4ia8vwnY8kl1
         OonA==
X-Forwarded-Encrypted: i=1; AL+hErE63chK4uqjQBgVcoRNHBv95zBJlLJamtt8CcTh3056gfw2X++x6nMb0CBUrORCBsjA1w4HfKrBMJrq07o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWJoeiT9eYCSCoeiE+0AajKXnlY67o6ze1kDKmfGvD1YgFqWP0
	g1VvM/ZLscpnGw2DcOq5TqDZwIVaziCqfI2gzFUcvT0ub9MK6KDKmkOY67uoZ3gWEdbATC9hEol
	MMMAfOh9BocJW+TNHA3fRJj9Ayw5GW/5KuZEB0Yp6cNOgAqz20pzRwfzqjSPr6ryj1Xs=
X-Gm-Gg: AZFdTZcsRBqG7qbaCs9pcKkc6T97da711HBDQOb90ja8GW1PIVywNf65IP1YDZ/k2ic
	sz8VCbYgLkk5VA5s15kMXbadSiDKTOB9b1Qg0hdatMVvAxQFvqf8U+NemfCwZkiietWlmTh5vIW
	n7/8zY7nD98Rg3fE8KtWkHTatGJs/v0yuDZJhDx8IrFAfQoR/OA4t4ZS/66njEVS79j2mjEI2p/
	OhIJH3sJm4fhg/ZRFCjp29hzskZc6pJr+bhehuPcP85UoH68DUmrY2ou+H8xhVrYjUrC1z/5MHC
	+sO3OzrhdbvDFyNJ0BAtgs6jvIVuZyHFECpQKivyZBSt8Yy9LdcuoPxFQNMf6UMX61ekFCzQeGM
	N8VTF9tRVpOvlOP40vpuX2rn7rvEz+RsSzl9ucZdUW2a2bfTNLNDQIH/fjU7asb3cCj8EYM2nMN
	yzD6p+FEmgnxxYrsw=
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312857b3a.58.1797576060327;
        Thu, 17 Dec 2026 22:41:00 -0800 (PST)
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312834b3a.58.1797576059785;
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:31 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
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
Message-Id: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=/EYCccsJEw4D6H9LNK0if3lO/i+GZiw0za8DN/eXfQU=;
 b=hLVDf07EYQjGgDOFqHaoFq4Ww7YwoFY2vXVykYAlzpaTpbZhDlU4CRmL7Mdj2iy9GXLYuJjq5
 gc/VfJSv9mhAxkvVPLy3eCZAyDm+LTrfJ4aSvLooDTAOw5YIHkryAQZ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX8X3vCq54kgfE
 BQdhBg7sBLFw5BtSwhDSXjG7fdY+b4lYXIoL5bXcjCAk9r145jN0ghIioYZiS8Dg4+NajaV6rEw
 uDfC5y/6S1YFhMbJg4j8TEeA8FHmkLXwlpQLbYz9PN9/leJv/J1GrQsKoQWOUIisfNb3wLQMukp
 pZZzFXNUXJWKjfTECf/VF2wErWnTfL+FiCMrcFP88TjBoByMsSLEQtCITAqH78mI0SWm2pTf7Px
 AhAPi2zXbQT4Id3Hdon93DVovOnN/mzav/6LXlh5eboSOlHaWuGoZ0YMyg66HDLBfiSf/Oy+Yjx
 fma25fRs0T1HVGZbpNEFKfJNylo3Sf4SRiqJpQgOySSaiCtM4CNrUz6MgjlXWiQJfBjJrc6IvOp
 vrcijCv7REOiePMZ3sXN5G6dQfweeawBJpSqZFPZBh3XnG0OD0QiyDUUWHeMyLeI4OecyGAEC2u
 6x4BvBDrDkWnMjZWKqw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24d57d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: TENCbiU8ezIyPgxNATBDrcfH-sXqjfa-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX3taCwoTh8h6f
 XKoZ+36OvnnPqAPydhMUHOpD8HbgOmgja8Ndiiko7cvG+r++C0Oz1NJt08ukVA9NXyq7o9RQWRU
 JHgA+yB+VUWz2ZIW8JGbMjkKHfTcSsg=
X-Proofpoint-GUID: TENCbiU8ezIyPgxNATBDrcfH-sXqjfa-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..4315cb8f9eceec980263d867904e7b559f09127f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1

