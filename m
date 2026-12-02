Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205770;
	b=BLEOk5R87SLySdzRHIrdcmyYftm9s+FdF095sNFXsBiF3iXe7jUgryykbSAzu9w093zb
	 lAOC2MZ3/uoXRGHdudqDYGFXnzizWuviEbdPvdy0MBAhgNjouud3euCsrEGVFCiKYk36S
	 Rf+a5F2j5vy1/KHW0T4TVRBsLxFF/dKP9+nQMW/2mxy21jxZ/ZpOScWSDCkFCXSTcFTle
	 34XLwe4gJkMNG9YHbZUFfmJWz7LebKcAtENoMfhwiIS63Bv7tpOt/5c9vP2y+YES7/NN+
	 u1v5XQMtELMgRAEj53O8+ptH4s0hcFU0WJXDgcVIuJfpepiJWXpo2sKjjpIIC0wLyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
	b=igTBQAfEnRrGFGFezrbbw0PvfHhvPyzu+fMTDoE84BeCywUKT9TSC+zoL2fQ/YHNCiLD
	 Fa78JBOqLLCXjl8ZQZa/Pd+KFQFnZKR+IEjKyYMYaajxBJKmeWjakybjuwJBif5P/ilBf
	 Gw9HqnzmFGYqBTxDqk600diCcNKbiWzO3sJn/F/wcwPtl9sU9xfXU4MBTVJHNIGwWi47w
	 LPhIM1euDdKa9xh1s0a0xEzVzRpJzo1wzrtod65KBkMCMS0PicK/mdwXTp3CCEg1/WMAY
	 lygkZtGAWxnwAuRoGizVDvdrrMomfyIaGYP4E9FywxG5v1LwRP4LeOqmtzJAwQAk1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyHHAfLL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atuiais5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD82606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyHHAfLL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atuiais5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9cQ018888
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:02:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=; b=JyHHAfLL10iC98PO
	tn6GYMBIEJemqD8gDueGbw9JQxfPH9mORy9MGa7EPY+vblcX2jThP2DD5kOLAPVE
	Yde1aKdepsW47dNdqA0Mm5yjTDszhD3qeA33eZyYbASq40hGW03aY9P25nBJgv7W
	EPY32wWehHIroGxIsnR1Nb7FyGBLJc2PhcQnB+fNqWzbdVHBcYBaqJ137KR4DLRu
	9tEVa7WOXOwIZCz714mun2rj7DV6BUfnMoZGBSMdPh9OX0E7D43iGUYVjnkaQYEB
	KC7gT21rMy/s6Cx1U47AyLNFgSKPzEJfgYu6B3+ruTmtEhmXO0WF8Mzq4alWR4Fi
	51A/ew==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0axfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:49 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921246186bfso250254086d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205769; x=1796810569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
        b=Atuiais5gFtdavNR3HFc7NEXAdoYKw6vwf61ecD+k6q90SesgjSmk1HwhoEwcr0wr7
         SELW9pJFVyoSsr3aRUuNy2KqlYsQS8keyM1uzNi1lwX0WMzhBLsmNlXNM6cZ1Kpv4Ytv
         AekJQG0a/EZvVaiYTwfJhMhJR6IHM4+vVi+H1XdvcLutQnepKG02HlXBhBQaylewlgRw
         SyK/IzA4eNMvxOh3QfUViBePQL7ytGtewxSOAE3p5s1VbNMtegqeuLwqOUw7ZwlVFZhi
         0tzZsunRPBbJgiOdq3ufWYC4F+6N883c1lbXeANr6PYnQJ11XS6GooNNoAUiX6NP7jqv
         djjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205769; x=1796810569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
        b=pP7Y67htUlfx9SEV84z/U0pqz7S4Bi78+3+nzj/DWLDHZrt/XPLJw832yZFRbRlvpt
         F6Mdnz5Q+me1HcsnjDztxbmmaVDtS06kliFjHy1sIH3UOai4Tp9DfyE7OdZn/AsZou9i
         sGfYmRrRrhHKM7ip09P86C6vQBvgKT0fcBCwiRd56jVJRMIR1SHw7yzCyHz/2hZiK/Oa
         U4Sr+BJAZwf66WVWOLxHGwwo2g75d7oYzmpdWxsBjH2JZ9jKfRqvEdv9x9m3HnhQgKno
         HADtT+0sa4qUyVGOdURcX/iTHYrAuFfxbFPl0OO5PUa90eF2WDwFazvEV9W3PtttYmLY
         MK6A==
X-Forwarded-Encrypted: i=1; AL+hErFyrbwOle4Ve3C3K++7c/FJwwjEmCf3KUMfGpm+zJO0qooilqTrXDcNQnhBkpdRUcnzWEvswBs/AZkumUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z88pZ6pSBdeoc0i91vZR0epIl1Mp/81h8MlfEq8etnQNiHizCBG
	dwdjN7U7/QmZoIwGs6fpGkFeVGRvZqgE0PGU8qG+Qsp9L2bDvKXKjCl3TYbWokMCcsk3G0vyNMo
	9ceQV7qkZ++7q3Ynah/z67A+OoKShox4O8NdRlw702HXZOfP2GPYJu1csn6eubFy3TNw=
X-Gm-Gg: AZFdTZdZ6glOEhH03Q7DNKLXWhsXn7yNcNE+fEs8gZPyfK1XAZ/gMpxjXkhg0Fk4hlD
	3pd2jcml7RJlkRhvzWcWz5j820UxudLu5gJQ1D7PcrJl44rhOf0GHpTlHrWxRwZGoISuC3Him54
	cX1f7upaOw+UB2a6BxTdLfRtV3nUf81syTQRMLccwgjsTJ0QJZ91bwjKy4Zw6a3TPOD+MkW5NN7
	lE529gge3NYBmVhw3iJmaUszj77At++The2kVNDl0CmQWzV38cT9t3+wW+nN67FAITWs/39xMKX
	GLrNRrNrvhaAPOQKdeA0HctA59Tw/pVMOuuG2gybCId7z8cminYOgUhzfsCPQDrppUjxi4TiqY4
	R6b3YZ6A7pV5AaPp2iXuE+Fz8RkqDPlxJL8sdeYs/6++eW6NGzkUNkoV2aTZHNUFsMPf9Gd1iz+
	iyOoQ1Lyt6Q8woEabpW++WEoOt+1anyd0Se4/InZajpA==
X-Received: by 2002:a05:6214:2f01:b0:91e:9074:19da with SMTP id 6a1803df08f44-92134a55d68mr791950706d6.22.1796205768523;
        Wed, 02 Dec 2026 02:02:48 -0800 (PST)
X-Received: by 2002:a05:6214:2f01:b0:91e:9074:19da with SMTP id 6a1803df08f44-92134a55d68mr791949936d6.22.1796205767988;
        Wed, 02 Dec 2026 02:02:47 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:47 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:53 +0800
Subject: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=6334;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=qEA/VOZEPJj9FtavWPFngGillqdti7IGX6O1SVnmft0=;
 b=PNRIgeWhhfRpAtBvlIBheGD3SiPivaBv2Jh1kvtAyD3cLTCLr6r0KGo8IIEVfhPaKh3h6Rr7w
 sHRuCAobm1kBjQLuHLS4iAlBOBa5ilxFaiXJEMDIu1xxGnkHwP7h4d9
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8Vf41eEWaedM
 bwy00nzwAIj9CJpmHCvIRiB2DZHR0MvTHbcag8QqoVOYqlg5buuEYUL/FnxLIfQzCRLZOp3fMMQ
 MOKq+dF7PoyTCSbsc8a266KnUHTLfoEbK8vJCVBan2RRvajuT6ifxDGEPoeU2lArKY+hAH6iYcn
 Y87nzvP1+RtXzsz2MBuZNO7c19oFhVIfTZwg86ydRCxzNyLZx6u93Xb/bY3YNha9l6PAH9Rpqt2
 FyXV1GX1XToPbRCD0dGin56Y+ZlsnkDZgpTjEXdirHOQtQnEmGuRNS5HCFx6K+3356G3oMhazDj
 aWSu7R94wkLYGkKf7gQ3UCZWADWSvysjQFlZ44kd40ELgFuKkqQd8HsHmBKQ6xa6I7gRwP0UY7z
 HMeqQkgQzhkzwceWpf5EFMXfA4o9CaRRw9yxDP5LBhf6YVVhcSho6V7PXVY09sVomk+dyegIzsz
 meNzzA2cEfNjemaDASA==
X-Proofpoint-GUID: JhosL8EmE3Vbh83g1lb6erj9ptlIq0Tc
X-Proofpoint-ORIG-GUID: JhosL8EmE3Vbh83g1lb6erj9ptlIq0Tc
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fecc9 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=THGDsv6KT5CLo26r1dMA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0Mc1QuJDYIr9
 S0GF87tAimGaQcq18j9lYPEL8ZpVusJC1asLGZN/LMRDdLf01OQAn4FwN89m8gU4gVivcZQlaj5
 lF5LUDCTbKxzxs7dn/aczaAccAq3rTA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
thermal zones, and instantiate their RPMh regulators on the MTP.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts     | 116 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi |  81 ++++++++++++++++++++
 2 files changed, 197 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index ee05192adcfb9f79cba59f11001b640a8572cc91..af7450fa2020d29a4ce98eb958dabd0cd8c61860 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -12,6 +12,7 @@
 
 #include "pm7550ba-eliza.dtsi"
 #include "pm7550-eliza.dtsi"
+#include "pm8010-eliza.dtsi"
 #include "pm8550vs-d-eliza.dtsi"
 #include "pm8550vs-g-eliza.dtsi"
 #include "pmr735d-eliza.dtsi"
@@ -420,6 +421,121 @@ vreg_l7k: ldo7 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	regulators-4 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+
+		vdd-l1-l2-supply = <&vreg_s2b>;
+		vdd-l3-l4-supply = <&vreg_bob>;
+		vdd-l5-supply = <&vreg_s1b>;
+		vdd-l6-supply = <&vreg_bob>;
+		vdd-l7-supply = <&vreg_bob>;
+
+		qcom,pmic-id = "m";
+
+		vreg_l1m: ldo1 {
+			regulator-name = "vreg_l1m";
+			regulator-min-microvolt = <1104000>;
+			regulator-max-microvolt = <1104000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m: ldo2 {
+			regulator-name = "vreg_l2m";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1056000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m: ldo3 {
+			regulator-name = "vreg_l3m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m: ldo4 {
+			regulator-name = "vreg_l4m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m: ldo6 {
+			regulator-name = "vreg_l6m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m: ldo7 {
+			regulator-name = "vreg_l7m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-5 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+
+		vdd-l1-l2-supply = <&vreg_s2b>;
+		vdd-l3-l4-supply = <&vreg_s1b>;
+		vdd-l5-supply = <&vreg_s1b>;
+		vdd-l6-supply = <&vreg_bob>;
+		vdd-l7-supply = <&vreg_bob>;
+
+		qcom,pmic-id = "n";
+
+		vreg_l1n: ldo1 {
+			regulator-name = "vreg_l1n";
+			regulator-min-microvolt = <1104000>;
+			regulator-max-microvolt = <1104000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2n: ldo2 {
+			regulator-name = "vreg_l2n";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1056000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3n: ldo3 {
+			regulator-name = "vreg_l3n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4n: ldo4 {
+			regulator-name = "vreg_l4n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5n: ldo5 {
+			regulator-name = "vreg_l5n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6n: ldo6 {
+			regulator-name = "vreg_l6n";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7n: ldo7 {
+			regulator-name = "vreg_l7n";
+			regulator-min-microvolt = <3304000>;
+			regulator-max-microvolt = <3304000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &gpu {
diff --git a/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi b/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi
new file mode 100644
index 0000000000000000000000000000000000000000..7fe414970b27c483706c86491c4db124bdeed43e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/spmi/spmi.h>
+
+/ {
+	thermal-zones {
+		pm8010-m-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8010_m_temp_alarm>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+			};
+		};
+
+		pm8010-n-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8010_n_temp_alarm>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+			};
+		};
+	};
+};
+
+&spmi_bus0 {
+	pm8010_m: pmic@c {
+		compatible = "qcom,pm8010", "qcom,spmi-pmic";
+		reg = <0xc SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		pm8010_m_temp_alarm: temp-alarm@2400 {
+			compatible = "qcom,spmi-temp-alarm";
+			reg = <0x2400>;
+			interrupts = <0xc 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
+			#thermal-sensor-cells = <0>;
+		};
+	};
+
+	pm8010_n: pmic@d {
+		compatible = "qcom,pm8010", "qcom,spmi-pmic";
+		reg = <0xd SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		pm8010_n_temp_alarm: temp-alarm@2400 {
+			compatible = "qcom,spmi-temp-alarm";
+			reg = <0x2400>;
+			interrupts = <0xd 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
+			#thermal-sensor-cells = <0>;
+		};
+	};
+};

-- 
2.34.1

