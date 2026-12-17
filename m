Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479835;
	b=eMOZldkIq00+PFt8eH7caoCLUpWZXrRpoDVIikqVbkIQyxyc7qJfeEhKr52shhFdCpz3
	 Mf2HvcKTvoOqhEFu514qRfWiWCFkG4vsbPJngKbSY7t1AFo7IPl10wCXvMg3Tywh9m75c
	 C+3z1A11lh789IpeDuV0pKZLZ8HflzuBQtBE7IHB78/vu9mMOerQDfLDcftwIpD4+kk00
	 Vu6qsLuEcvBI/3IqnJQXPso4NsPIFUWv2nKP2sCe75188yTNkVp25UR13e5AmhVmBizAQ
	 EA/XbNTupEeCWbp7b1LxgaETBY8aWoATygNVmfsiXsqb1YOzRvuGPKwmH04+Z90Q4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
	b=V5uZZt1iCyDWXVrfJjtBbFawC6YE+rpOFZ5gIhOTbTDREt0IA6sIQ4lccKhBOptdJ3Fd
	 89yrwi//Dv8PRO1ijetR2PhIsbqY64v2cnyVbR7/xsZBd62zCEd2qjDVvB/WZSTLB7HZN
	 0fSFF9XeoWHTp7/kEmLjl8OD0tFsLPblLdEIWTvhDfDsg804AhsWzE643TsieOIVIhr7T
	 hZW6i/3YZ88d3a+IqIkgD8PFoMk7GHs4Uhnr5mACShU7ZEYviCOfxdDivpktFMoMVMAoZ
	 a5STcHp+tIgjjAairEQbpnvDL6NxuHNabKcwHb2OkHxsXJ5C2ziQv6iq+ODIV5bM9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4669D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4669D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bBfg3529045
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=; b=ULgnS2XJODhwQAhk
	d8d7nBUmZxCfZrdO2k+IDJiE1ExRUH9aNDX5qJVUGKk5rTAIZv0B10SZT3BdfqAr
	81h0aT+Ub07fRRgZPtflbHgNevNEhGE4tCUs9dIKk8jaf3LDnhlA2Ul0wf01ZD+a
	fqAmAcz0nokvsl4F3bpErAeg55+FJxJYtLwj6ON9asnty2c33mEkqNHD10fmGBQ4
	Vyh0f7v27/G3APG0kqP/TTKjnQB44ic0mvqMfe4zKLFQnQq51xp9qtSPovs5FTNA
	SWsGSpwzaHuKmKlJwfT/6Ba3RpkmTgPvyCju/ihFnn0apKIgxpY+7LcYiVV9v8Uz
	OesglA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h32nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so244493b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479834; x=1798084634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=WafD4D2CRfdGh63xdFHWsJ5KEAvIyLVmRxHrBYCPv8KVBx5McA7hSEMXwN65zn8CYy
         0Yq+2he0vMpOGTwBuAmmr3f2woKQ8e3MWAGRxyiFiG0989W6Ahkos0HX4BZ1XPL0rVdZ
         9oNxjczbyz4hEhNZe6ygj67A04OVSvOROj73MplLcDgCK01+ON+7AtiSJfGEhoO7AnvO
         lQbELXSsIUymTvU1jYcONqjbUzmeUM1wBLIL0EDQexrp0ODWj/VmNcdMCbaQzFGEZDU6
         VnbfoVR+y+KhA1HJhgABCE8Oktg5WazRyjByVUgllYLEPyI50jqoibWuryAcqiF9hFFa
         zVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479834; x=1798084634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=G0oILxGWOwDVqWGVevnEyrae3feS4vrUWg6w5GtiDKK23xxZGVsg6aegMxNyBFrabS
         A7KkwW1x5zoQaToOYea+X68nt1OiFEZoWKmVLoEBhDAYn1Q7IIfevMdHF73o4bC41Yoq
         deg1Ud0/t+4siFy3B96x3qvjtYf3d5IBEFl2P2q+4Ljp4BfSLCjDHEZreHbHqwm4y82e
         sQxeorsAD360t7hSdFwIHgIviFvd0K8zN5E+UNfyrJde8M4AK4jpwtdZfIAQquO2Eu9U
         Rqkx83fRfhvTVuob0TI69fLXvDAm/m8zsad1YyW4FjHfMnY1z3wNWi/pm4w8pPuocfC2
         JKuw==
X-Forwarded-Encrypted: i=1; AL+hErFdDv6pBI8b0mOnPZcrwCByHKdBCA1hxMjTOzoFQDNbtt3WfbuQ7do1OdNM6+GRR2JIs6L2UO9XmwyDREE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvC4YjtoVH5i0cKE685AzvkchOIN9Ed/i2D8GwJRQQepoy0rRg
	VV3h/US8OnJNI1GVBu94kFEPk8oI0lMrCleBqvHzRxZYlnv60p+NhvCYkmqMbUKv8V+BnRjIgT2
	mlrNnKYotW3U2QZ++8wau2d/pVoZ5X9tf4z1MQSu0JrHqSBrxl8pOXSyRO9VMe0ceGLM=
X-Gm-Gg: AZFdTZf6KSjYC5sGimqIHhnIa0EQKSKPVjs++eBLd2dX2TLiJDOT1y+FdUSdiQo1YQM
	3l7nlFVour6a/A/vYtYGK20KPjauu0ewrBJXvLDF5gsEk1drsgD26bXw4ZtxARxrR9mZPLB0TrW
	oTzs6pETIsfvGnwpn14Ln3lUyZu993YYKeHdqzBR2SBaE1cY0lZdaDMzobyufzw8blicWJ78H+p
	E8NBd7kyqB8sWKrEqVIgQOhSQ6i4rll/SevU71iRgUjnUYfF2BVXRBAkse3WcKoWfBpTig3Udy1
	xrjlDv0ftYdp3zS/OH2RRqPH7upq8dcUXErZ3Xxwph0tShePL6ljFO4i9GT6CpLqx61uNsNxKTk
	4qO3KunKBrolDh3q5cYeXUaRSff+8zoecjuGG+t9+qCFp8rOGEf6Z3THIm4+rzKshrEzaEAz3kj
	E6TzluCuFG
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367135b3a.36.1797479833957;
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367102b3a.36.1797479833501;
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:11 +0530
Subject: [PATCH 09/12] dt-bindings: clock: qcom: Add Seca video clock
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
Message-Id: <20261217-seca_clocks-v1-9-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX8F4mVY1m6+Ix
 zRCwOrq1RCrHPQ2iZ3H3zOFCpOiFfS1TmOpWkSOoZKWH8tGcl/6r81TzI2C0EOnfUPko595n8V7
 rPUBE3jG6PFg9wmUeNeMpm+dOv+YcUPYId4ON0Afzpk1/y4DAdWi3pHjc6IPA7GXeGwSiGcHmR/
 DnTzd2smXYhRcVdEPGBh1gsKbd2xMXtPKhzYA51fAwSNrii724HqyCxRuyMezGJuL2cUowORQVw
 4JRxzRHmbP+1934PYwYQVByV9G8hkTP9uaCQgI30b/FLP9OT8Qr7C9bVDX8QOwDbjIObG69KFMi
 TwuE5mITkFM2tm6+w7TqjZoUPh4jXfjH3qo8ISPT/ZvLxtGDgG3zt6kBrjNjNFAbbY/4UgS11Rn
 Niz6oNeukn7zoO7wYSQfu6Qop+S5GOVkPHS9qGRq5jvtEmph9AGsrm2wMEfr5jAILWj4d2bp6S2
 xL5KlSw0MZ8cxUCPwDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4PcqHaxy3/uI
 lhPYd7lxqHwUJFfQy62v/i+49liOsrXoFmS1/UiXO/4gFkzYc1rf3/bsqp8pfSBxQX+r5+oDqvQ
 FxRokYEt60XfgRbFqoWneGnhHprKww4=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235d9a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=GJGMotV0f8UMwZIcXioA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: pkGVdb1msJ4s7tsNA5isDiD4JePYhD8S
X-Proofpoint-GUID: pkGVdb1msJ4s7tsNA5isDiD4JePYhD8S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the Qualcomm video clock controller on the Seca
platform. Seca reuses the Glymur video clock controller bindings and
headers, and adds the reset for the MVS0C clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml | 2 ++
 include/dt-bindings/clock/qcom,glymur-videocc.h                  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
index 02d0a39ccb3d051c38446243547524290cd1d1e6..6f19801e2b761ebb416ac411baf600fb035bc5ba 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
@@ -35,6 +35,7 @@ properties:
       - qcom,kaanapali-videocc
       - qcom,maili-videocc
       - qcom,nord-videocc
+      - qcom,seca-videocc
       - qcom,sm8450-videocc
       - qcom,sm8475-videocc
       - qcom,sm8550-videocc
@@ -87,6 +88,7 @@ allOf:
             enum:
               - qcom,glymur-videocc
               - qcom,nord-videocc
+              - qcom,seca-videocc
               - qcom,sm8750-videocc
     then:
       properties:
diff --git a/include/dt-bindings/clock/qcom,glymur-videocc.h b/include/dt-bindings/clock/qcom,glymur-videocc.h
index 98c0debef8fa9d67a2fb86a0e42d6e207ad89c09..8a57222bd5859b48b03a8eb2adb49bee4c64e659 100644
--- a/include/dt-bindings/clock/qcom,glymur-videocc.h
+++ b/include/dt-bindings/clock/qcom,glymur-videocc.h
@@ -42,4 +42,5 @@
 #define VIDEO_CC_MVS1_FREERUN_CLK_ARES				5
 #define VIDEO_CC_XO_CLK_ARES					6
 #define VIDEO_CC_MVS1_BCR					7
+#define VIDEO_CC_MVS0C_CLK_ARES					8
 #endif

-- 
2.34.1

