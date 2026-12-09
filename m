Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808594;
	b=qV1G7SKElaPdHJu1mHXgY3RDKJhFjttlfPKgwAqzfamQfwItXARZGXj09c/L4UXCj2Hq
	 kKBFgoMYo+hKJRAMpILVpojiOuNLHhxo1LarviIwhdeEmTLO6wH3RYHoN7i1rm6KaquVj
	 oTm1jJgdLo0T9c1N96h9TaFOzglUPL0IXbiRJWJBN9oqyWpvSpv8xtPt4BxN5PHID3sZZ
	 kKbbtXnxHAbYVyzDAWPLMXDF1mN2HnCV6w/EhygL7LNvwT/AfX2G28SbwMnwRnHwaB/tf
	 HVES/eAOQupFhQbn08KoPV4KXCPUHpP5mFiSOfjvlEbLqKkT0Zid61yJBPyKDte6eYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
	b=Q2JHyAB37wapQC3gVoJJwZnuTJYsqESHhpznTLdwK49NduJ2YYF3fMYJ6dKJZgCiVSt9
	 XQAJrfaEKnGKQrL9aGdo2VPjcY9OicqMmuKDi5gOmKYETgcz3/I8HtZ7S+8U2l7aLYdDj
	 A+MODcrpeyTmfPLD4KlN9+22Twacs3Z/GmbqoDcD10JuWY7dQ/26DsR/dor/7zEBGIOln
	 ww2kOS+9rD8YQeeopLcZLqdpjGdqAt4ITmN5DvAFxv963PzEiZv5rU9WkY2qnXWEO1RCT
	 ntvAitz63WTLf77JI4sXVAYiRWguHvycHZw/cVgcMyWUd/i/SDTeM/8+I9SFra13iPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V7XG/mmO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRM7JLCM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A9D606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A9D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XG/mmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRM7JLCM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97arW12697858
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=; b=V7XG/mmOnG3+RIw+
	pMuaJV6tH575BEHNrerPu7GD27uwSzPJY41lIKOCC9XU2iFETHBKKTKGyO61ubpv
	vcMfPKAe3qW03P7LizEYfKO7NjVrHwE4uli2K2rFOcGUXZ3IfukeuoewRRQp3wDB
	OVoNeyiQnSAlqLPaZG0fwDD6WSEaNJfZnC6mQ9FkxpVlT78W6XgokAP/EASBsMaQ
	PsMiBXna53yrVH1kVqYAqJ+O3Im81M5djhOhvGOo6VTL97MkPhqyQ7fDv//3QARS
	Q0hkAD4kXF9zlW+ZY3q1I0t3ZVWq6q5DnlK/mojjf2umPT6xm+E0iaUKjTcWXQTp
	TtXAkQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rs3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:53 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f19a986336so5507335ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808592; x=1797413392; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
        b=jRM7JLCMrqP7bg+wfwKZx3wAjqWIUrDCIHghjB+kSzWy+ekaxG3A/7xL6sqWteGFQ4
         A6SeWsdBXh0EXItvvVOOa7NiGuNRVHF2Q71REV30FnbPT7cwdtnltPObms8WWp+iROYc
         0Blmc7D9+j+AscDndPQUJNzl9WEXzGXoVUKw92riAVM8ROD5erRvPDxnYUkiLxJkM6HQ
         kNcUp3SBCHknWL0mjYpl0Uq/0JJtNST+Fp/RY1N6XwP/ICHg3Pvz7Ad9fExy2Hfz5025
         7zVXxd4DTyMRC2wLWbqQHswOez0LefBcIn7Ms8T1fjUKDOJe8uUnUafXnhXltMlbaDrM
         WIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808592; x=1797413392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
        b=IOqFxQwpd5T6jfv4MtzL1H0TdmS0Pn+BzRgG10G1MsO8dohaGYCpa3Jv+tl7C26fhv
         Ya7z8llmk4ehsIKcJY59308Wj38pY5BfJRBcFotgZGEjILpUCTbUxi0EkHqD6FF97wPX
         B22dy/uDIljiod6b1EwOJCuy0uMdR/CXuFLkhg4CnHPOr7j+d6nEDwTU5jI8BZDL/Rat
         VKy3Z4hTId8tKCgt5FZcA+Re4gLYcm1NyZhreAZrvKY4Z+tpVoVmHrbKiVaRTypMOU/t
         MtFHSXxpQIxGkeud1A8JuJTjEAzcQrnd4dIPvOJEpiVfrgPqLgP+KtRS5mtBLxD8cNEc
         aoXQ==
X-Forwarded-Encrypted: i=1; AL+hErGSADnJhDIPQ7SbGczYmM2HRKfsivmOazL03bGmqczw+ojGPtvfv6PWuPc1f21MRFclS466ehJinSlBq5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWu1+sz51hac6kQmTZnpj84D/gJw7N7XW+wq8zZc5IiYIktNR9
	7d1LByAPppyTX8lQ0qLH+qDHSk04/8pWTdrmFX0io2csxnXcRKQ1NPkD45uqpSsVGqKjARno8jd
	xyJ9FIeVWqT67zGRcYunyNv5wJ4eqxL4MgQ6mTXfUkVo+OljqoDW8pnILxQDucc43EFQ=
X-Gm-Gg: AZFdTZc5PfoPQGKGLZWKpzjAJ77TXkST+N/YEIMeEsacOuMjSQGW/xfwd37kBucDfkH
	WRijKG3/Fg9SlHfsuOY9Bjo/CdYBsB5muK2JEvf8MHIA+NO7t0u1Ktly4vHQNV2bISkdfwpKma1
	P64kLOcZ2qFl9Q4Mxppk8NIJyzeSsIylt6ssf91peD1/iQ0U8Eq2n6kLbWJK8rWStP2qVcuoaYZ
	iiD6mivLYCWc6E4zn0i4JEsyGcH26u91ip9bgsk/KInBWspCfiQxIa2pVOpAyhikq09+iw/w7xk
	xuP9IKeX+LzMKu6DQaKWMOzi/doAJ3ZrT5Dc4YGK2geF9XcYDEmyNCpn7s+CSz+rNWWtHSQ0ZSP
	exCCwfxT8cC7/BzJMg4fn0M7IjnSYP2W1jKOHL2FJ9f5kCTAhrKiiVapJNw4hc/ljOAbRaRTCPc
	XAdhc=
X-Received: by 2002:a17:902:d2cc:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f42c55daaamr24102945ad.52.1796808591976;
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
X-Received: by 2002:a17:902:d2cc:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f42c55daaamr24102645ad.52.1796808591464;
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:34 +0530
Subject: [PATCH v4 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin trips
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
Message-Id: <20261209-thermal_bin-v4-5-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808553; l=6291;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=1dSnEtdRofzNFXIqGlli2ENr0P9RFwyz3tptqwEk5rQ=;
 b=pGHzkWgUrTkw2BT8uV1PrpOzljqqYDO+4/SxU650IyH9BIanve5qaN99MHJPn7XZi5UPiLbp7
 t+XHuSd+dGWACQyEN9IU8cfSu1t3yKLS+kq5Wtsxqzp1Xg/F8CbJwXv
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: sNkreRUSbFRLXmUZo9PZqUcNlIb2OXnb
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191f91 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qTZB-rSUoNwGSBBruFQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXyOdXaSPnsJ6e
 3c+9pwTdsMVwp6tj+LEISWptc0e14RJJNB82GCAW8cBqmvZixoHI8zjW1bSrKsN8w0GcTswT8pY
 l9jSX2lVtcB7mODskX6HF/GWbshV66k=
X-Proofpoint-ORIG-GUID: sNkreRUSbFRLXmUZo9PZqUcNlIb2OXnb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXycKUlGxCP0Dt
 bVWTde1eb7RNu6hfdy7knyaCT2LfCFG64mPR/3cEKizaXwx9v0tO1IFa6l66PNiyf4rAvdZigG2
 sK0RoU0pPzpFL1LwJ7Se0C9vg64RjQHmpzJAUg5B3hajBshwfDwF6/IjlIJIzP2iCl1pwzoNGzO
 GwDbviOikGvgdSDE6qSrT7b3fMEWNkVPavSObmnIxvDDUJJReK1IldoI4RxtbnBzU8ALohsOPN0
 Yo9fG02p24fUZn4aFw/CvtfKXvbQKjw7roUH8hXu9WRtaKZhhnbaB2GT3zhQwOmpAs7huGYtaBk
 3g6V9OH6hPWOwnjJfSFOJtEe0zeouPAFqEYkzfce63zhMGfbXxqCT27/mqp2u+v4bm+WW2CSVOJ
 bIGh2D7lmRZBCDdfT2bM7AGlgtGPPmUwpfOKptP6gkwfzmMbJu17ZwtzJCsk3TfeDPqvRAmWC33
 HgD+8OQ/ePJVSJhMUCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

kodiak-based SoCs are binned at manufacturing time, with the bin
computed from the jtag-id and feat-id qfprom fuses.  The tsens driver
now reads these and feeds the resulting bin to the thermal core, which
selects per-bin trip temperatures.

Add the jtag-id and feat-id nvmem cells to the tsens nodes and convert
the passive mitigation trip points from a fixed 95C to per-bin values
(95C for bin 0x1, 105C for bin 0x2) using the new
temperature-bin-millicelsius/thermal-hw-bin properties.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 58 +++++++++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 7a2ca5698140..678906df2b84 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -1024,6 +1024,18 @@ qfprom: efuse@784000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			jtag_id: jtag-id@180 {
+				reg = <0x180 0x3>;
+				/* bits = <offset width>: 20 bits at offset 0 */
+				bits = <0 20>;
+			};
+
+			feat_id: feat-id@182 {
+				reg = <0x182 0x2>;
+				/* bits = <offset width>: 8 bits at offset 4 */
+				bits = <4 8>;
+			};
+
 			gpu_speed_bin: gpu-speed-bin@1e9 {
 				reg = <0x1e9 0x2>;
 				bits = <5 8>;
@@ -5810,6 +5822,8 @@ tsens0: thermal-sensor@c263000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c263000 0 0x1ff>, /* TM */
 				<0 0x0c222000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <15>;
 			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 508 IRQ_TYPE_LEVEL_HIGH>;
@@ -5821,6 +5835,8 @@ tsens1: thermal-sensor@c265000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c265000 0 0x1ff>, /* TM */
 				<0 0x0c223000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <12>;
 			interrupts = <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 509 IRQ_TYPE_LEVEL_HIGH>;
@@ -7169,7 +7185,8 @@ cpu0_alert0: trip-point0 {
 				};
 
 				cpu0_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7212,7 +7229,8 @@ cpu1_alert0: trip-point0 {
 				};
 
 				cpu1_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7255,7 +7273,8 @@ cpu2_alert0: trip-point0 {
 				};
 
 				cpu2_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7298,7 +7317,8 @@ cpu3_alert0: trip-point0 {
 				};
 
 				cpu3_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7341,7 +7361,8 @@ cpu4_alert0: trip-point0 {
 				};
 
 				cpu4_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7384,7 +7405,8 @@ cpu5_alert0: trip-point0 {
 				};
 
 				cpu5_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7427,7 +7449,8 @@ cpu6_alert0: trip-point0 {
 				};
 
 				cpu6_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7470,7 +7493,8 @@ cpu7_alert0: trip-point0 {
 				};
 
 				cpu7_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7513,7 +7537,8 @@ cpu8_alert0: trip-point0 {
 				};
 
 				cpu8_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7556,7 +7581,8 @@ cpu9_alert0: trip-point0 {
 				};
 
 				cpu9_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7599,7 +7625,8 @@ cpu10_alert0: trip-point0 {
 				};
 
 				cpu10_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7642,7 +7669,8 @@ cpu11_alert0: trip-point0 {
 				};
 
 				cpu11_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7757,7 +7785,8 @@ gpuss0-thermal {
 
 			trips {
 				gpuss0_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7784,7 +7813,8 @@ gpuss1-thermal {
 
 			trips {
 				gpuss1_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.34.1

