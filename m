Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808601;
	b=NASYNuik/hb7v17/8fQe+QBAOz82qSVj8n3bKMhr71iIQpBHg/Qu5AGfuN+UHXGPPisw
	 Mt6IPEoh63JQnULBT7btyMy01h8e6VT/88mYZyQrwSJ6w+ESJxMPTwM+Ws3l01FfZyFd0
	 +pR/K304J7xXXkulAQV7ttjrrA6Pd4H1sblGyBusS/jC36YNuK1fxXkdSvlmnhXj5E5XK
	 L7D1dhYmHTSBic49kyy62fgNP0/RVJ7AUFn65bvSM2qqBjHZ02WOgb9R9+t9NH8jBUenB
	 JohKXNRwVuJaDALWrnRWLlk9941J+TxHoKO0cELlr/+leMYvKiDB6+Tet4wB5sxsLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
	b=OVzf8ym7iw1el93DmZ7nL6gFXXUsqeWxEgnyKzppWSibXBWJtJ85M4WOLIOo6F/cexQ0
	 kZDrU34fypQo4xWq5fjvl/oKNONAYGHOeKeDgByIRTk/gp6EZF/SknYsNcLflMAArVy6Z
	 crZgwpQxu/vBMUb5nlhL77RIZyqlZ4et+GxF+TRTFgWoXh+MQUXx4wwYNgzv23lnZzqdL
	 PjN+Do06xeTUzNN3f6PG/BqGb7FzfhsTasdfSAU9T/bvtbTnuqoV6EfR/g7bhn0BFNScy
	 ewyWaB3X8L4XOnkL1xc4wK658EgoEebBUOh88UWr/9zNcxZToPyHGMjYzlLgE1lmFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQwgmlMP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blUppKun;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AAB606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AAB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQwgmlMP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blUppKun
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYq5709062
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=; b=fQwgmlMPHEk2bKGn
	GGhEACyKMCnJqmcCH0u/dWRJAieKJraUxensDvwUN/sy+N28VS4A2nyiXJbzSW03
	0DpZ/W7AMxoUaRXQ+PNa9VbJevFERwxOFigXv+BNYoO4Y5g7028W6o7x6XRiQ0nd
	E+942T+rREDIxvNTGRrAAs9xbDZeCHtzLTeoA/CHw9w/niA1542N+u34SoOejCnC
	xQzG2HtGd2p0ata60/tfF2hvYF1D0Mkk0fSrhOq/Vyg+nyCw9lSgZpylLT+n48gc
	yZ/ydJWAqS/9P++M8c61AJ77UMMvrL1dPm5Uq0N0XV6LJs/e197H274jzh5G3Hc/
	vkL+VQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92mxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:59 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so7822265ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808598; x=1797413398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
        b=blUppKunIfJovyMVw4OR9gevQkRp6wSso6rDYppwL4kJ/pkFvz95QDabu4RFrT66cP
         82xEnHkhFL5SzEbEXiZR4gcDaSgy/Wm2UNXf9MZHuSmdG+6OJqQTE/oai4kzY6DSZF7W
         DkZ9Qc/lcwy0Mua0F5/ffrVnILQTy20R6HTJN1FCS3NL0jafRYlYT31Q65Uiu8d6h4Yc
         H3JftJZ2B9QpkFKtCpuJ3TkHBiomvpBPjgmMWugAYTYQnFjn80gxCWrg4oF2hUkszBUw
         AX6DOX6I/uqEVZJSao0nt+jzrMknGnFigeM4oCmeMm+KRChUZKNoFn4BZ8od3Z/btvIC
         glKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808598; x=1797413398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gSIDAMQV5nrTf5mPsqV3eApiEfL+NUHm2F/sktA98NY=;
        b=GQL3vZ834qUuDxo48Zt6BEyy3x5Ps1yzsu+Gjp8BCsrp74l9dQIMGoqmCK6haYLWEQ
         ShjhaBDNLZuR8gySTk7Sr1ILr09g0lkBDAfShpbAh+/lT3kfT5SZjCLMkDO7K4pzvA+T
         +3Oe/cSN6zFxxB0YhV4V7pi2yVC+lbxtrFhz4/MK+nfjgEwaC7tXdHPlOo5ZT8CRDI1x
         ikxlvA3U4bBHHWaVIGNwPbCLBEGzzRpaS8vHiEO/kfC3ngCjI0xKqaeKb7GxdHYi5KbS
         4ZoHrGbZzkTvMx2R9fSERG9tHN5btS8SiEP+jTtA1wprvFzAC/9zbWWlfSd9/B1fTRog
         8vsA==
X-Forwarded-Encrypted: i=1; AL+hErEJk/RIL8cSrjVjE7EzND+1opYEkbvUtf6JTb6Moo5RW+r98RAYPgiJBU6vAmhHC7kHkUMUzLTXhesxZIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZlwJuT224LPGTOgg5m8u6bjMzlTvaSy8AWOkEItoAxt+aoemD
	UjeMkkfCKaDX5hVC6vraJxsHIp06xlRsRLfQMer+lg/+DZ4SSybQWnUu0JvEJ/pE8h7m5zdV+0S
	H4JfLw0MXLTSjwbWH3OXXvO40Ysd6fVXaUxSv0LfeJ5I/tnp6k5Y2WdVAnd5GMrfOck0=
X-Gm-Gg: AZFdTZcZarY7po1+LsCvEypodngXsm5tNI2O1dzGVSmPrNO289ZJtKY4KtkwdssEO4h
	Iuex7Uu3VOulNzaN3pb2d8+VfZO5qfjcP+VSshm4EqqhNV7JxU/RXZKc9yP4HcAeKEXiBT7zHhe
	8FKP30IFdDsWsIjA3CVvm+WYQBXi6zN7T+/6beMRycHO/CMPI+Whya1L9WvBSXa8IK0YgyprxMD
	05M+cLmFN0gAMQ7DqJW3efaAMRFZYjn7bHpO7Q6F4PbYKgdwqvR0FWGl/gtaZU04WMbpRmJHF/6
	hse/I1Z34NyFCHaq+TK2xoHH4P+wyyBBSiXlqdWVN3kRd96ypLHg/Z1ohLtc+tBPp0YQ0GXuNDN
	I5lCdRvnHlaD88+KBM4yI3sq3ofI6B2dmo2jXTdunkIJitDpQhaYzH4Hrjl4PKoktllEm7mq8aa
	DiMEw=
X-Received: by 2002:a17:903:1986:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f42c34f117mr24204365ad.3.1796808598264;
        Wed, 09 Dec 2026 01:29:58 -0800 (PST)
X-Received: by 2002:a17:903:1986:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f42c34f117mr24203985ad.3.1796808597763;
        Wed, 09 Dec 2026 01:29:57 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:57 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:35 +0530
Subject: [PATCH v4 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin support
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
Message-Id: <20261209-thermal_bin-v4-6-5edbbcddbca1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808553; l=9277;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=f6efmIxf8DYbcQ7eUBZLr8x5shspsUmZ5PlUWEkmACA=;
 b=1hMinD+0bTL12mFYBIw3BUPWBDwcPTWyeNzPYxAOPRNj9Ou9ddUzPKFh9otfUsweGhA9a/WEu
 TM685O6d942AFTpRk5yAc6FtwyKyk7dPfOUuBv8BVmaM6G5tLloVrkY
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b191f97 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=UVWJ4RdeRN2yxVP6ZJ4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5tZ8KINxZaOV
 +orJTI+MOv6HEBY/JFdNP0NOFOpyDt1hWniyyDCQJqzm9/g4uAjWLAm/ZQSYCnN9+KqHbTpz2aC
 odGPAdK2PRUYNdkUnAMEIQFDG0PEmk//cuauc31edRnC2DOCUtu4Y4DF3NspskLvDUmVxq1JoyT
 iwMTE+kJIXpwrl9d6dH96CaiibBTSJEXiNzoc0Ai/PCHtyvoeQthK/19oMKZaWDbi7PRBbWee0R
 VvpJYvAnq0MXnAZnhvdqGNdu9yKuGjNVj0BubsqC9S+qUNfcbKpf6nKKXCnPpfkKBNiFcFKQJhc
 96NDmRyzZkPdrgZw5if42Nk/KMepTl4z5vJmIdwd0cfOFpf4f/NmjXhaQheNK8CMm/Ke2bckWeE
 gxGURTqO4HZOKErypYX72RsOijUavcXuYvUcyOCNxglCsNmmxjIoIjLtYLnHrfgtcZr3r/2vxqq
 gbq4jUtsJmcn6kUn8WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX2KV7QXKRwqv7
 QvlsQOrbKOwvHJ9WdrAKPgCLvnIEle59sobQh7zBNWDf5N9ZOw6m2EsxzpBTQifBkAMqq6f3M3i
 qsyVZShhm4AqBlMaOnlWXsvXXZOahyw=
X-Proofpoint-ORIG-GUID: k0cktPtuOmli3kToKQ3lB3YsFJafb2Y9
X-Proofpoint-GUID: k0cktPtuOmli3kToKQ3lB3YsFJafb2Y9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

hamoa-based SoCs expose their manufacturing bin in a single i-temp bit
of a qfprom fuse. Add the i-temp nvmem cell to the qfprom node
and wire the tsens controllers to it so the tsens driver can feed
the bin to the thermal core.

Use that bin for the GPU passive trip points so industrial-temp
parts keep the higher 105C threshold without a board-specific
override.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts      | 66 ----------------------
 arch/arm64/boot/dts/qcom/hamoa.dtsi                | 42 +++++++++++---
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         | 32 -----------
 5 files changed, 34 insertions(+), 238 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..ea29ccbcb0df 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -95,72 +95,6 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &tlmm {
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 561d16b64213..7cb30861b5c0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -1482,72 +1482,6 @@ &usb_mp_hsphy1 {
 	phys = <&eusb6_repeater>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &nsp0_alert0 {
 	temperature = <105000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
index 1697e908fc39..9e018ee0e503 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
@@ -46,72 +46,6 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
-&thermal_zones {
-	gpuss-0-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-1-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-2-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-3-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-4-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-5-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-6-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-
-	gpuss-7-thermal {
-		trips {
-			trip-point0 {
-				temperature = <105000>;
-			};
-		};
-	};
-};
-
 &uart21 {
 	compatible = "qcom,geni-debug-uart";
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..1d01f8edc701 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -2762,6 +2762,9 @@ tsens0: thermal-sensor@c271000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2777,6 +2780,9 @@ tsens1: thermal-sensor@c272000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2792,6 +2798,9 @@ tsens2: thermal-sensor@c273000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2807,6 +2816,9 @@ tsens3: thermal-sensor@c274000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -9026,6 +9038,12 @@ gpu_speed_bin: gpu-speed-bin@119 {
 				reg = <0x119 0x2>;
 				bits = <7 8>;
 			};
+
+			i_temp: i-temp@180 {
+				reg = <0x180 0x4>;
+				/* bits = <offset width>: 1 bit at offset 0 */
+				bits = <0 1>;
+			};
 		};
 
 		pmu@24091000 {
@@ -9948,7 +9966,8 @@ map0 {
 
 			trips {
 				gpuss0_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -9975,7 +9994,8 @@ map0 {
 
 			trips {
 				gpuss1_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10002,7 +10022,8 @@ map0 {
 
 			trips {
 				gpuss2_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10029,7 +10050,8 @@ map0 {
 
 			trips {
 				gpuss3_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10056,7 +10078,8 @@ map0 {
 
 			trips {
 				gpuss4_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10083,7 +10106,8 @@ map0 {
 
 			trips {
 				gpuss5_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10110,7 +10134,8 @@ map0 {
 
 			trips {
 				gpuss6_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10137,7 +10162,8 @@ map0 {
 
 			trips {
 				gpuss7_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
index 2465d35f1b17..8ca8187b36e0 100644
--- a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
@@ -1236,38 +1236,6 @@ right_tweeter: speaker@0,1 {
 	};
 };
 
-&thermal_gpuss_0 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_1 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_2 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
-&thermal_gpuss_3 {
-	trips {
-		trip-point0 {
-			temperature = <105000>;
-		};
-	};
-};
-
 &tlmm {
 	eusb3_reset_n: eusb3-reset-n-state {
 		pins = "gpio6";

-- 
2.34.1

