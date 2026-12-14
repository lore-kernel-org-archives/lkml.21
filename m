Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260017;
	b=XkDav5+KIh9j17DKUWCvi7RBhA7mq59MZVA2loZ49chlsvZgglL8WA/4iEEL6X/Bsec1
	 usf0y6Aa5xgtkTk3lVXG093HsukFltX92IOPgf46M73c7BNA4Ps7cuaFDUl190WffcmWd
	 CW7BuL+37ukRSNso5lt4ayN5QxnrA3CKSzJQ3/Pi9Tj878UEEWFRV+UpO36CToSs5vscY
	 OGQ2TlhZU6Cn8jsMZ84PFmEhMmH0fBoQ542U8rrMjeG4ZNxvSmYYvKr4hgv6+iLSO2BPQ
	 pjYXnV/Msm0Z4KykkCX2GdUh+J57+AY+WreMqXApvCFKloPnVNBz07xwgznQIRz7Rww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=;
	b=uTh+GFjW0BsW/E11fCB12nDvwJajYN1VZeIN+c0+a8wx1iodForD6BTCkr797W8LWKDZ
	 hbZB42L/uK5RemeXAUarhydq5NmV407jXA1ldcPYagosuMECDE/OqAEiC4gos5JjgCdnP
	 SX7jsKclpYG/bs/X+RijjF4+bgT2LwdrELFj+8BqLGFofFcB3OSmjoFOrYy00Sr1wnvf/
	 DoOw9FDWPnCk4xqgIf98ju5n/jHU9BDuVYs6VdNIgAEzYUomE3rmp3xGs6S01x/8Krvbd
	 vPMUDEIXnC5Sg6C+009MVTHCO/Z/mMez7wtoO2wBRX9Iy94IZd1lIdqO2Tx+RJlyuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc8fIWsf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tgz1n22v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2AB606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc8fIWsf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tgz1n22v
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjru63671817
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=; b=Wc8fIWsf19kWPn6V
	fls8FDVIpx7BDvYwiXWu+sevnoIDYI8OnfGjvtcCb5ZeEB6t2E5lfViW5nL1YcJL
	nSfGbdom3VGeWLKCVq9VhT6kZNh4VHCo9BwE5sTxxRBWCMU/APi+xqKHPlAS1ZFo
	pxHNqftam37F94f9S/UykgRrnBPBVV1w/FFhqbgLACGEX9wO3/rkd+tnu4d8b/9/
	aoWJww2gWF/YO9HCt0OnK1Y2DBjLowQ2nRndBBOD2n2b6qOc6m/sCPp1jBmTqe+e
	4GGbyRa4vs6Oqa1+s8gTfKBaiIxo1EWv1tmlrpd+VjDIhlviL0/6/faDOEOZFK2+
	oTmIlQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kru1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so30443135ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260014; x=1797864814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=;
        b=Tgz1n22vo8/4THs7rrLpVvjJ+p4VJKnZdtYEI79J6NKwcpc0l4CAcEWYTzrQ62b9pf
         hd+fiGbLc078EvPUXuh/eiHBbedAklPRg3FBwS5kQjBy3l/kK0mTbtj/DSRUqZYRtUKK
         V1YG2lNoz10G1YEFFJDsoZbClyNS1X5CAbE5FhSKnGD7quAQ2vVAC9cMxkTfT4PXM3By
         HwcfK6P177BF1lk/DDvpUKCDY27Vi7kQsas41CXVcySEBju7zYwVytC+XblFFTUZwR53
         rhtPBgIAtR7guGpCznrXLiE6Gf41XzoqKPg0Z4mocfOZ6KpnbiK5UdvTy192Nqth7iuA
         v4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260014; x=1797864814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=;
        b=w9SgAJvoXkvFZI5sIdnuGj793PVgbX2dhwjMbr7LIK4YMlBMAQZyBrfxYETTe63TSN
         Yp4V6IAkDci6Obgu1wHPVFFkvPRVBvCL3MQUYTiAIYWLazQtzgk4p13Aqf+d2nBbveSL
         JLuFnWPnyk0RJDMAmX+YZi8NQnm+6YaPnndeVtAgPWalY9Gtv2Ws695KT6WMCWIbw2mk
         WhN2qBWTNGkBwjdrQ2grM8bn7gRyGeNMcQpMGvGJTFvgqF55kyvki7/xpKIwg8Jr7Fs8
         QlVavX30GQAowJk8rEdd7WRKYxTSfks5joFRCx+ZdE58AUINSiyM3Ysmt9wy6g55yutJ
         cUyQ==
X-Forwarded-Encrypted: i=1; AL+hErE+FbSwl+11Gob/CJVk/cnkJew9gDbccshd0pRvpQBLQaKD/G+qpGDIHlrZhksc2BrwQGJsljlTIu+bDrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElzUPMo5Ik8E/xGx4zjm/OhnCSRbLAFQZbvaW3uIqwaJe2IX58
	6d5ukFJIk0r1wdvUObwz1DQD9jRLwjo2LG4ENlmgtdpQxZIziaKQ56OP6JEfDdNhsR8bMwxXZeI
	xks7MgjAC2sATBkamu/wtLl+G4/fEZpGeKav/1uQWrHOvFPhIJyp91KoHTG6uHWWtAAY=
X-Gm-Gg: AZFdTZfcE1NUVVWf9qSQpqg/tAHgNIkdjh949ob08t0d388274GBvqFF34aHgEK8v/T
	WV1Z/ZFgcz/gPl3b502kbaxb3qn1hLGjR6TZi+H/+Mc8agYQzN7+Xktd5npLW8D60EwuLYzUn8/
	xTG6938jXkRpkXQV42ozyxf7e9UGC6SSdLArHK+NN19IJ/NVPS0ba7FFG180fAIXl1K396lh7AV
	aV6kvPP2gVAwivqFt75zWHWej4DqiMOOw5DaBaS1I3SORONAHxeKbG0bCeg676uKaBEQ/k2ht04
	2CptcOLKDwA7l7Th21IgvoUOy9GuGmKpy/aIL/A7DpGNhn2HEHyQFfhV9QQtQTsCxjvImdVBNmP
	2cfg5rn/3cOi+nIwSKFmIn7OfPXEQ+q+EmkohyyFsVtkg34OppHTRXBUL/6XGkuUosjNiNdHRPH
	XIP+M=
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr5124133a91.27.1797260014162;
        Mon, 14 Dec 2026 06:53:34 -0800 (PST)
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr5124078a91.27.1797260013574;
        Mon, 14 Dec 2026 06:53:33 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:33 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:08 +0530
Subject: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add supply
 properties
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
Message-Id: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1971;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=z+PyDNf5P5GrphnrmifIky+gBG2yNFamfJi05DhYC8I=;
 b=WbGl4W5fBdmRaRbc7BaXRrxCqNudh4Dknu5Hw48TYfV9FG8XSXAr9eNTLI3oteTXrTNyv/Dbk
 kVT0nTibp2BAXdIMVNYFKcpPIR2erxL0DbsalpASHuCjewyH2y9ZlFJ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3U5yZ5pu/aUT
 a5MJPtqF9ir6ITWDM/auAuiF+jnC9u8OAPB9QH707yJt6ZlOCYSdIahaFwKC53sVg4KwD4N7pAO
 VtCANhXpjPztIZqbZkrT7Ok+cE950sn++mNm84WLLIB7N/RQd+SSuzk3Xqwj2LP5lm8RAYylGZk
 8/Kc6dJVCYWIy7Q4JeQt7weGhznsVa5v2dOC4k4qrMUvl+IcPglauYn78RSYiR0KAeaRIRYA8h2
 oU7e568iZFS+cljW1bwaaocRDUawBrSmtfJwoAfuRgXo0fxxqjgz/A/QoU/t7o5nloQ2NA0cjFK
 4chUHsmBVl76nUOyNTbqpVa8/BNBhYG3XQ01qco2d/l2lg2iY/CWYqCl1J6E6zSCBZROPuREbh4
 L8ykJWvg6UW4FbC956uo0LX+mt4kYybXyn14XZ24FH+TPlfKxqRGn1U/0ob339QQDQmKrDo/Uej
 wRttowkgBxYOG9uu/HQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2002ef cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9lbML-Ic3bjincHAjDUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: nWGfNlV6RF0KGWqzYuPx3qsN7hrNv0u3
X-Proofpoint-ORIG-GUID: nWGfNlV6RF0KGWqzYuPx3qsN7hrNv0u3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2Ep9ZeGxpX0W
 ywVlIeDn0BOxypSCw+8xoBZTQCdet8zNjxbqS8thO+qUMdtZuM54lvOqjYqsETl+GwjT4u/7oOf
 OZz/YzkLHySS16dMM4zEC9Sj7IZcOFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

The DP83867 PHY has four distinct power supplies:

  VDDA2P5 -- 2.5V analog supply
  VDD1P0  -- 1.0V digital supply
  VDDA1P8 -- 1.8V analog supply
  VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V

The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
configurations - "two-supply" and "three-supply".

  1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
     VDDA1P8 pins are left unconnected.
  2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
     connected.

VDDIO is a separate fourth supply present in both configurations. The
datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.

Some embedded board design expose a GPIO-controlled regulator to control
any one or more of these supplies. Therefore, document all four of the
available supply properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
index 4bc1f98fd9fe..e78f08ded3d0 100644
--- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
+++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
@@ -118,6 +118,20 @@ properties:
       Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applicable
       values.
 
+  vdda-2p5-supply:
+    description: 2.5V analog supply (connected to the VDDA2P5 pins).
+
+  vdd-1p0-supply:
+    description: 1.0V digital core supply (connected to the VDD1P0 pins).
+
+  vdda-1p8-supply:
+    description: 1.8V analog supply (connected to the VDDA1P8 pins).
+
+  vddio-supply:
+    description: |
+      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
+      2.5V or 3.3V.
+
 required:
   - reg
 

-- 
2.34.1

