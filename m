Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725495;
	b=RbA2OET6legLZPx8yqVAwWDBBk5Un0W03RpSV8CknoRhwD9GQ6nzTAN49UjnrBMqkaGC
	 GI7ag6ar42Jciy7eQedknm7TQJNiyvEiZlxV7Z1p3Xt0kI/m7swhjXv+H9Rg328k8G7y4
	 B4bFX4FdHMX3xzXSxZDCSTJX27BvkJ9t/8a3Jf1Mcd5XrH+FLgPUqsf+0XBd1NlAfhoFv
	 2j01/8UaGO4juP7bymdJI0zm9bhHRAGsCGzQh260eOzSSHnshJj+EtrqiWazAeIYS2YjO
	 pVSOdP2WAxOJVYfwziyVFPyfbIxmqA+VWrFO7EtlvVBDZBTWFhDR6kcnGwFlNZJZk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
	b=Xk8tuWvTwgUKRCR7Xm56dPPsxIqLNWqFY+9+yPdaE0CTwb+Y/GEdpoKdu+cx/0TrC0u0
	 HN1NxHlAiJ1DAdx/qsHIoWtvY0+cQk1N9N90aOzfUSrrUnyRSOyHSw/yN5r3LMJjR8O+t
	 tma7pHKXJtLXFQyCK2w/Gwla+0Hko7VB+dpPnp96dzBJhhBKWVvrh1+1Asp3UXymqwCWu
	 NXzCPTywm0JuDsva/oKULYy5lgZVpPIhImL+F8Jhy8J9GAOmTjCYeZ/SjS0nxui6Q8p0U
	 quJqloNlCNApchQKG02jIOqfYQrk17LwDAooNQEjdzTSr4KLAH578WOMIbZdjcCMnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVj3Mg2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZXJtbol/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17F9606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17F9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVj3Mg2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXJtbol/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GhP4135951
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=; b=UVj3Mg2Y4K2Lvsa0
	IpO+vujwIyTHUYuFR8LVqNAyv0EyKjAbRehMGXEAqrZW8dkTRrE5WB4ov/HQRZ7v
	IVG7U2VrJZYfRaWbtQVl5uhNboNBdpjl8i1vlJgbTn58Je2KD9NWROnkhSydo4TK
	ZzNgvnxykfQCZ8yQhac9MA5vSNX8gj2WXwfidP+Mb0koQbK/igiw9Hu0YbtC5Oz7
	bSi5Im2sezPiMYE7FTe8lN6dupZPuoo3wb4USLCL7uWKIxi3sqNw2li/VgRM/VO1
	KoaFhqZXKgW+THFTTvGj5cCtsklwgJTBYxG4J2MMpjxFMkzqjYxv9jztFqZ+INxx
	pGezmA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890f4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:54 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d44e2cebso58394976d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725493; x=1797330293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
        b=ZXJtbol/S76b6eey30v+/C1aNhh1CbW+e3ZpVfUNW511OAOFifwr9g9ziqwP1Ct7mk
         eUq/ViS8mRPV1zXZK1wfBBcMutsCOrCQvN01nCio0tkQTkOWSoDNEXGkbxfumUDcEPru
         8gc6npzmsXKSrQBRhhHNnQ8r9YlII3mHnLew9RS56cZJxwHbztdrOdfoqnMODeHHWvW0
         ZyIkZ/tW8sXhJH5ql1pWAJooSKc8kFnpAGvO29t6MgRsoiFuf66/g7NWfJdFmLqN1Dlh
         d757778GsXwzZ57vX0ANkjZUdh+X2PzNNwY6GqRtZV60yGAY58dGeuSgnwOoWcJnQO1h
         euvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725493; x=1797330293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
        b=PvZ/Um12/5u/ckvzT2IlnI8lFMR/vzf+e62UruNI4lm3VbWhCyqQlpX6r6haU2f0cJ
         wx6rUJRVoyv6oiONLBYVsn9qpc1rHyxDyG/ROPsrB15Um1us1Gcsp8rZYwNHQLfVJpPt
         XrDjCfWaMrZQRzrUFQjrE8onxWuL1GpOcKq0JGELqPUBhCXYx7ntKsK6IZRBs5FjUSy2
         WCl1zsJ/nG9FQ942DlQKiAjyC7GvqJ9GMPEec5q4CLz/hcG/Ds0J79bWrOCW9cWbfN5n
         2SA2Wxw8wtugEvqSicbTij/m6axIA/NQ7YgOl01GXy+KGNAxZq5gYgvUvj3sW71SMZXV
         5DKw==
X-Forwarded-Encrypted: i=1; AL+hErH9trzbEw2fm/qdXLcFKmKZCnqd4qtgWAqDZn4Uw1U61kscALHIYz3cT/SYFYgSuig7zH1ILCWfoDxSRjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtuelhD+rmNDBA3qwin2LG4/FWxG1HRDMj4a3VKGPAQclUdHhj
	5VkIFutGDjCPyKx9fApCu4Eok7lN697yDON+S67amc2xxnNBcPpqX39iYLh3GJilwKCrNhpcz8W
	sTKdycir+1g7ID1CeMQMI2hGD+FwvrS0bO5ry2XRp9eJLmne5vQ569t/IF4Lcady68hA=
X-Gm-Gg: AZFdTZdw0IaYqeexPsS5rR1VoLzSplvf0QSmJ+1v3abMwNjW71TXr68fBdZOgqI6XwP
	qLeSZfo2HgCJoqZFs9/Ii33RcmPcrSlckF3fRftiqCGnnSibxi9DvQ9Qyq/dv3zaTqjgqJYj2yE
	P9HONy+zOFkMVc2LSx5ntXkYrTxG3zI+Vd9wFXIsiJdMcoKt/MPGKdqf97pmdaU2E+DFwNjb/qQ
	GKPw98mtslZ/p82V07fMyz5dpa2I8OSdFdnVaHr/9GxOel5IFrUW2Wqoo2ZVskLyChWtd/y70QD
	emcN7lLX4Tptc3wd9MfENwjPPu7Gy0OtIHFAEXolgR7CVC4BJ9xzCCHOuhimVfTn1IINrArx4Az
	AAPj/3MOJel4oGZo3sim8x/i9rOsvt9tedjn8AMYfGmO5ThjaNO0w01ZWpFbj0Kz2KWeDXoK0bs
	V777zzbiZUSJvz9vPnGHS/m7RqPQVh0Qw5t1oaYtl6Ww==
X-Received: by 2002:ad4:5ecc:0:b0:921:c5dc:fcda with SMTP id 6a1803df08f44-921e23b0403mr186480196d6.6.1796725493187;
        Tue, 08 Dec 2026 02:24:53 -0800 (PST)
X-Received: by 2002:ad4:5ecc:0:b0:921:c5dc:fcda with SMTP id 6a1803df08f44-921e23b0403mr186479936d6.6.1796725492658;
        Tue, 08 Dec 2026 02:24:52 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:58 +0800
Subject: [PATCH v4 08/10] arm64: dts: qcom: purwa-iot-som: Add pm8010
 camera PMIC regulators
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
Message-Id: <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=2797;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=/CQ3fM8HJT3yXMK+oMreFOAR/99SxqrrkfhGg4QKAbw=;
 b=ECdR0x4owRvKHGTRcoo50sVrvJxaZogzOFKOr1oBgAyMleprEJNv/sqixAmKYyKXZzUV/RoNA
 xCq6HbGTXfyAi4GRi9ygeZgDL8Qb8btmOV/0Rsnt3bE2pLLY5q7yWaP
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: 2N8Wuz_9egzvLW0a36qrr14easEE_xzo
X-Proofpoint-ORIG-GUID: 2N8Wuz_9egzvLW0a36qrr14easEE_xzo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8ls7IMbK06aK
 ATX02OsU46aSEEhIOYKqCgo2U0bFgF4bNH5JIV6g8SJDHUxX6t1uX+pUFSwNn9SKCX0/ILFIg22
 Uc3Zepyl/d66kfRk7oUzLfvltAX36nzOS2XkHBPc4k5eaOmbjEB0oHNzk8HndrW0wotwWPMzfLL
 BgsXiUCpJiZMjpiNVt9anSNJMQkxtXwL21elsyunJhf5EYmBIAzEZ2xaOMzz7Jih7fK8iIe0mxc
 Wp5oQ169+a7SPpeyThVkpd/oFt1mzo+J4vjV/RDls/NU37DYzn6FsVHM1o3I6HuK9l8pnwfGg67
 FSGpQ+1FgH9TsxLzT9bveMLAWlaOJy7ozgaqete9v2Qoc3KZQff4LzxSoHXCUhg5W2hCI9WA1Tr
 5ovz36126FfoaVv2+UtkY/CrfMG+orHMCrL4Yyhq204NZW10fh2VzFnDHZUDYL2g7YI7zivbKdJ
 LAF9jtzId3EeC3GohJA==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17daf6 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8DRgkGa8yGqO
 gxJI4n1bntx4LFdH5ES1r8m7+upXHJrZOavGeDgJL3yEXbGDvRwrcvRyouyjCsN1ptFmz9uINb6
 Vy6fzoR8hz9TDrAcbRnSn9NqexdR+PI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
index 4ef3a5407ce8e17bd836cd2327da3554157f0b13..2146adf85e67098a8636e64162b5e69acc38591e 100644
--- a/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
@@ -380,6 +380,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &gpu {

-- 
2.34.1

