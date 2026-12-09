Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815733;
	b=qsD4m9IS7d9h1AWdaer8vVfMcA4upHKnk79Gs4jv6DyEeOpYPg+qBgmnrY9KsdDgGZN3
	 ctOJ2SyJk5lAwovuyWHfsHmGvXdwNHfzuFpVv39LUM7Xr2xEVUYgdYYU1EynLuUBTXqXr
	 G+1fbPSiarhYfuX4pwyFupdHZCOIts+mcHIOGp5qrzRsUK/9M0iZtxgUM3GyqJKy15ARK
	 I/tGgQSaK6bFK6kGr3lNzpa/jPHteqG0oVy6TOsS+1u5ISxaJ/dP7OmWp9MJn8GO2sicg
	 +SlIPmWftf3mRlc89PA4x28zIRkGRgiqJgJ0sMYIZKbPiuW9G+WTX0AIqVXTsN2xwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
	b=Btoa6mlIc9eNAykPlRNvbz4r4f5flyCq4Hi2Gqn5Fc0mXjXaoRAXLN8Cp5DOfCZfFHNr
	 LM3rGE2UsjXlIIhNJsKkNnZj7A/tkdN/1kmpepXEq8UF+OQGrg0HIlFRszje247dI/TBu
	 XSwV8Mz98tAQG5Z1092vZuAgQDu7eBwAtiH2ZIbTc+GOJNV7YOdJDnvRNhvIXr6mo2F9R
	 o2tFBTYP16cqGPv5Ul6XRDRKDPiBEXvEChPNUHkKTZMAESYv1ehwLwJQABKsnFkWwM1xL
	 LTVveebnIotGdXnuEAu/HGYJO/4hSHHCq5UJB9uYDsj0KUElYPIhbs0DNHll8N8+dsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E/pWofdA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZwWjOE/T";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC4D60A2609
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC4D60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E/pWofdA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZwWjOE/T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHmA1863768
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=; b=E/pWofdAzDIFHjpz
	WUhHkd8PFEOSZjlBGs5n760PoqVPRmzDLRRdiwrNhI09+OGzkpfX33i0V6hHVWzN
	p2Dbi0h3r1lPV23Dq1r+dUhS47OVpatvxAajD0M1YmuU7A5MvvCTprs9XnsModZt
	T2h31vV0bGAVAXhdtYy74v8BcqyqbpF1t7vsFFB1qkAWZh2HoaLvtfM+RaO//Gmy
	s95dNtF5BHtwvarlrufk9BiAemhP6nDlVjrTtqI0OU19i+W87pN4Lb2cwi654t+r
	p/j8vW64z+gpjxUvEtlO9udWqiaLwhkuMJIZvbe2blOmf9OTcWN+qFRXJbknrBBp
	zSrUrA==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb7gx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:28:52 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ea2c058e67so1040119b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815732; x=1797420532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=ZwWjOE/TLFQp68PSgpIXExVcquKn0wm16xD4j9v6e4M+bsTPRS/1/4pELUe7rjIFcQ
         lcPpVzHGM8ARHqwxlDret0Ib0X5ak2Ve1/63OHxry0ti0GsaCs9+vJekT7Xpx1n47yP/
         /vgUJp8PQbuyQRB46AT3Y1ABiGHRqNIaUD3g2X3kGIq1sNS9UkRMOCtll7QVeRJRz7b0
         IXFw1LfH29J5nCK+7fayFOEdbCtvMFrvYjWjrUjjreh7oM0P9rRqPgmdpv98LikJ6OQ7
         vj0//8DURhsakzId1XHJvAYfiKyvEquqIV+xDFcHNDaLpoPpifgiZg7hbFu8L5KplVCt
         0BJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815732; x=1797420532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=iWDNyfCKmM01ffBN6vO17cxp78q16T6jRTd9fkvXf+F4bKA7lh7fH2RGJLuMA92WhE
         KtK1sQthi03lE64afJhxsoL/hWTdjRma/RpewFD7/1bXccQzRi+TEPO40isbGIlplGIi
         C+3T31xwr9kK79RoT86SO627fae+AM+r8rP7keB7CgPwBYkv9VlUhIDq6QsfuTsAk7DW
         gcrmZxCOECvmqrbwDvxFEqKigPFPUGEsPAoMLtSjsrGzsQq2S+OXcIhz35VsSovNYjX2
         aybn/DcOBu3efDTqqRcdp9PEEfoJRswOiblfYd33JbQeND7Q7CzVRAzXWz+PRBsuNiRE
         nb7A==
X-Forwarded-Encrypted: i=1; AL+hErEqfu+wokkmq+qtXiGSQKhX+w2rHYWmz8iESSYGRnqBBWEKuhMTkOs2Wjiv4YrlIo7OJnfPJAWDY18sceY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKPbd6kKFxdgy47yIB1k5l6tCM7ijGaJxl4LHa5wlK9i8mZnfX
	OHuY2cTBPW+s6PyGGSiM1GWeFp3Sg2430wXdtUwtVzuC/H153yuWwSfxS1IKT6fvI/7R4PLuITM
	cKncVCczW7EgW6NyQQuo1JB97Whc1xRFWxOyxjT3HQBi2pv4l+BlUdAZBoOR0mBqI9yo=
X-Gm-Gg: AZFdTZdajcD+ABrx8y8P+IwX8VZR60w/e68n0WJhgoIyuD5BwP04wJsaCYpG4jvsPTg
	YNzLoOTx5kwZPptXFuIph+9ub8PRCw0ax/ryFOTnk//NA5+BrMS4vutvv0Ww+Q7YiSzPPeDn+QZ
	TOGlUxFFo0u539f5mFU5LG4/CNFT7wxYFYuP5kVXaK8Od9KgMkTGHzuqoH0MvQQvEskIaMZAneH
	zKI+XHmw1DpSW4m0JdQdM4Yw5YWasy+50oPcCbZ35RdLIMlrlKd03SBW174YwWDkSyAlYk8zhsA
	0OpoexwhXlJY92Ff85XSwSP3B8iqBsCJ3dXJk9WklviWFhmrcLjGErpZOwxdksbxJxZb2xdKVnV
	OOpIFHhyElciecZatchC+1221q/+BPVr8/Z1JCINT6jD11ypevEvzlH8VUVe9p3cHiDWUVnnIVr
	XYA/bCVEQ+p1l2HV9t2vNY
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824650b6e.14.1796815731821;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824627b6e.14.1796815731299;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:38 -0800
Subject: [PATCH v3 5/5] arm64: dts: qcom: lemans: Add qref and refgen
 supply for PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2971;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=gktjcuf5XwcBv/AiipQvfQ+/mrGAVTtNsp1a46a0q60=;
 b=elslVAXEt91/R+NKVRaR/zaX3iQTd1mf5tbsVPT0MjDk6DyVYRN5HUk9I9yv0eaU0pmnnLwTJ
 mmvPEK2DjKWBVvmjjEFw062oZullw5T89vAKvGmNewoMBEmVG2d7nd+
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX9rwzZ1UQ/HDA
 xU8xlYFEhYVMGa806FCgvyg963btOTnMO5iojOt1X67BWNnJJsyjWXZsh9F0WaWE45CS8GnZTkV
 jl8GLtvP3gN2TCdlSI+QHAN6XWgP0BbrRqAuV9ANVQ/QYeavC9/1BCjkf0DcJPbohg2LhyzyG2H
 FLfAfpBMxApxI3D1/Fn3xigj3TEy7z7AEMr20oTZ1WllpxL1HKdINqqMTU+cHKCzoZYe5qng7ny
 xI9FDKwmxM5uPKdOpaK8/BIMVLZXpfLl2c3cZQwn56UThfEdn/VluN09NBMvrG9qdKk9VGUaL7c
 3sgRGaXzTHliyfePXWgFXeqEisaOW//eHFImTafrTRMnLYlGVmWe3OsrrgstsJLQt5PiiFdkA3j
 wAKrEhddE9j1ByMoOMuSRnEgH8mkYn62DmitoFPo3nhmvpnjD9QhFdHJ9NL8YgRg/qr8zk9C+Em
 oRYJWa/17tWqq7kTDhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXydTB93SrT2+Y
 tP5kni78GB7K805lmhnY2cZzx47ZvMTH/65vPM0ipwLJDzFpmjeg4gZq0blQQ7eCzT9tb4G/dTU
 wIFmLDPNpRxwo0lYDqOixGkUbya2GgY=
X-Proofpoint-ORIG-GUID: Xqjpl0q-aUKLlQckOqYBh6mohU_uoEj1
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b193b74 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=n9hRvNCmDCHn66tdKIkA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: Xqjpl0q-aUKLlQckOqYBh6mohU_uoEj1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

The QMP PCIe PHYs on Lemans require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(Lemans-EVK, Lemans-RIDE and Vicharak Axon Pro).

Fixes: a975def376c2 ("arm64: dts: qcom: lemans: Add Vicharak Axon Pro")
Fixes: 94d7d37f6ac3 ("arm64: dts: qcom: lemans-evk: Enable PCIe support")
Fixes: 76326da895b8 ("arm64: dts: qcom: lemans: Refactor ride/ride-r3 boards based on daughter cards")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-evk.dts               | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi      | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts | 3 +++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18994..1edd169d7d28 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -848,6 +848,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -862,6 +865,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
index 277666a54470..f2f8dbe72d8a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
@@ -980,6 +980,9 @@ &pcie1 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -987,6 +990,9 @@ &pcie0_phy {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
index 430e7eb189b7..313884e11f21 100644
--- a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
@@ -359,6 +359,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

-- 
2.34.1

