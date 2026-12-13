Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126750;
	b=Dm93B1h7q9iV2Tf1DRPpOzEPHGk3+4vlxusi59ecyJNSpAOjxYLW2EG1uWFCGHDKhujZ
	 VL7+cuwBV8X7s5mdOHYa18qFGwwBuE2Wf+KG1eGx7yXXKXTbmcya8vi4fjIh327cHQYnD
	 jaxS23aT2Dqly8YwBkQN5EVeRX0eSq2cBwOBMc2tVR274p8GFw2K+yt+xa3YCiesDkH0W
	 cWG40JC1ftRLb2zwofiow7TQiQBSy3aVlwvsUgePxyGY6E0d7VTQtPPxQCQLICrV+TIIA
	 LcvFix3mSjo9Lv7hD+nsIQLAckkP2rLu7Vnn/x8T5y8zwkmMdB+1ePRwhWeod3K4CRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
	b=AwtZS1VZZXAIP1XRHUraBETNtAHZwXFlGM/lmRis5XjsiFJ8UbsRf5q9OJ7VNOv8KCjH
	 lH/J2Lt4IZDW9TSiuIuwNde5PyfwE3c0LPjUlcPsgn268dJG1cb+LHTUiRh2iGbCYxyhu
	 Fuetd2fcfDelycjiNrWYS2UY0HwIVlPm4o2tlB53dk/+83O3j4vZ+c1deTcHa5YYYX8M0
	 SGUzoii3H/dyV8JPt9mJlAOho4sUxegsqFiC7x2W3CvfEfasDBn607uQwF153Fn/XkbbZ
	 YG5zStnMOXKGJWHBDf3gaiA8KyQjFWgA58Re0/wXNxp7oO8OuUPeMPeHgiCPhpK3CWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C22B606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C22B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaHpu3693130
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m9IXJJ979Vckhl2QGiAQnJ
	1I6oymeW5eCRtttuk4t/I=; b=oZj7bUoUCQKCjM3cGb5HDFAdx2HkcbSl4yJr6x
	0UUzdCIvN+VIhjA9U6Pdv1nqzBqibYI8W3Nyv0OXO6aj+IfQVu33FCrM5Hnsx+l4
	TO1zLfQ5E1K/pqWmZIBfuqK0CmmuEL2QLXyhscXHwKiQ9uMb53CPww0xf0rDqSn7
	EjkQ1J9di6+ctFZvKvPcRypqhZEgCogS8/IdoRYlksS9507CLpp69t/oxCFMBC5d
	FUSycNRVerICrCfnlJ/w8EhXMb+E4PkECc0sGDYI7CF7y3UVkRg1/ef6mruoTTIQ
	hK/pQuY8OyRHU+NdYsePUuIC0owejoWbzP/LdTKyjWoqToRA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9v1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a759abf35so427009885a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126747; x=1797731547; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=U2iRgUMBu+jqf87NMNLodkV5kJ5QS/nrDOOFBmUuRiAA0Al5PUUjRjyNOVODZ4Iu6k
         yZNpT/WLDZ4nPaaPHJ/Zmu9uPNHbW8f8hH/VtzIvrntniYrP34qkOGgUmXrT4ojL3jSo
         oRgEzHw+rWj2CwPy1HttK6PP7s1sPGhccbM32OCW1hpTgIi0pd6R5dje6ZUd2XTAMbP9
         iQGR1k6NQrXH5QW3SXQ+gxFWbiGtLd+b4bdGM9a466dcQOC413lRTSHAIrJhh019CwU/
         cqKCz8CON70cjktDFBiCg/o7KX2b5AIIUGR362VuCLgpk/qzvq0FCoADsllMk5o2voeT
         5Lbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126747; x=1797731547;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=OzQ1GI2DZhlvfiUyoDXIBAMvaeizssNY3hkmPxhDnP0WyMDbnh81QU/TJjKA9CxcLN
         FyPvq7z93KMRqOl6GjuRnG863L4ugioU6LjICfKoQ6fANq1N/r0Zp2nqQYHAPzlVaFoH
         zPynWKnca8DHy2IjYGaHTF2zNYW6Tg3YMdoVtC2Ctm7wwG0UhrCHtq+5e4enK9au8xtO
         NVWPhzl6e3i9I0fIhjbRtq4aUfhpo1kUz3aLCzzQjm6vIKRnsgrVm6nhViK+cUXzawY6
         P7cQFNn8viJ+MdvWespPlfZrBhlS7VHaPzUTxzZ5aBfRgrFWjY+u7QpGEokmzWuqWgAy
         Ws9w==
X-Forwarded-Encrypted: i=1; AL+hErH4M/EpnNWan/p238SrHiPh+HqHslHRSqCmujje7xxUB1DJKHUrkeU30mvwsCSyLEAtTNNlha3v7mKc3Xs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O5B8lql3elW6oZeQj1mkYaT/NcnWlQ+rrXZf+FOI1P2ytL+QB
	eJmPnSH25CMKFUrxC8YVDlpl7QpOeec3W/6ID44SrVdJgeif4rB3kNUfh/RIVJN9vxBe1Qv31fA
	wqrJk0HSOGPkKhdKxOaG6yFzV9qbWP8oigbKwZ/GqZ817XGslAX10rmF7HI0aKBeNqA4=
X-Gm-Gg: AZFdTZfvSWQy6TPJxh/GQUpJ+m/37sSzEMSsykOg4g0SF6gEHgotZNpi5cBHwjUEYaS
	iQqnx903liLyrJEPR+6TOJaxe2mVYraZlhVZF7Uc7CIhjTaZbtkgdJQshOCxe35fvYTxaf7BMho
	BB2Myfp5vcYNzlRzHirQaJK2RZV663dmGJvIbXKLPCSwMzm2qyc0+4vpUP3WKKKd2H1r/SgoDev
	XkpHS3X8DkBkmJR7WTjKa6BVfImlEMeoC3pcSiPJGqh5ZAYg74zzufzRU/Ghd3t/cFQgOdZzlos
	NmVOY9EMLTESp5Usr/YKk3EnJ/PPtyc1NwYwZU1YLz0eN5My0Rs++ZPmLhwezi65sP6KOfyUkGY
	HXsNU59vB4F8i8hKDNfLX8dcWL2vRyEzMpRoDHTnG7wxV0BJzWYDmXP4JyTD4ODtYb15jOa2EK/
	DPlMnJ6Ip/vYRLDL3cHjQJ9837+28jLH/X6QI34dUxUzHqWTjAxV2kGT72iOOW/A==
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416724585a.2.1797126746940;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416722185a.2.1797126746468;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] serial/pinctrl: qcom: Fix UART RX pin being stolen by
 the wakeup IRQ
Date: Sun, 13 Dec 2026 03:51:36 +0200
Message-Id: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACj6HWsC/yXMQQ5AMBCF4avIrE2iQ6RcRSzaGowF0iIScXfF8
 nvJ+y8I7IUD1MkFng8JsswRKk3AjWYeGKWLBsqoVKRy9JbQbtjLibrQVWlcT5nOIR5Wz3H+Yk3
 7O+x2Yre9BbjvB4UydBJuAAAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1222;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HUjymEzrqKychO/LmejwV5P1wLNSqhZCgz7dDaWVl1Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfosrw4ZB4uhNdO2wvuaQx6dCgXm5jpY/8uB6
 DjItlMtjLeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36LAAKCRCLPIo+Aiko
 1dP+B/9CgU6qwAT2n/fhcdZKkzIRPSbUVIXkhA3QrQG7bxq/1tYG8z07c6zYo17a2PjqVKrURm3
 WyBb4NCLxhB8BqBVHv41HSmbaKLrPB9aI6j32DbglhnNUfgZdCenzO6h+RXRHFpq00sXcLsBAMt
 2OiKzHmV0034wa52/Nl7x9Lwesl5DzcX951GVtQ1sP5bHHrASb2v2TLMftiTHMrzWDvwlnf7N0B
 TfA6ssMon2SJzDh9gL/60Eo5DccfeEnB/9y4OPox0+MI80HXNgOCFiLpJvQE3124iwZ2Y42HcyL
 kDXLCzgiY+RytVvWgYcFB5OY+w3Gc/XkVmR+ISZXnXTVtl4m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dfa5b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=oJJjOzibLPhiTIw9Vs8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXybMlzIo0rcOl
 Rrh0flZmSh4ubKv8sk4NHKxX1UJUydyes2X0gd16Zqxw90m3HEk84k2sLYmW8GENo60Axgy8ruW
 CPPo+cm10yKORi+T/hhHE9eIA8K82jNyGv46C2NO0mum2qbLUR2ul0O3u/iAKR2tSPFWVuU8NID
 SI4T7AOgWFkRb5HE/9vr092ae2W5Unv+kw/W5acVyDTGshnp3fvrWBU3No8t+KZKeO9wv+Y81nv
 /Ijfpxp8Sdf7KzAW7v2Q3MoPRfwknt0RIYZqES6u7RgxI9OpqMmmnDWYgYSGgukyqL6djMtF+W6
 uZKJzsc9LUqfDxmILFiggyWGimc5SCuZTIDNyURDWw/8kVYpLp6ugrdx/O54V74L8jlD6QInehG
 OgtjQKZG070nvBSyyVs/GLlKBkz0yB+6fwjOS2thQPjmktNAbt4bUD0oUAqA1o3/7j0UvsexuKu
 JiZM4y66FX0i5nB3WDA==
X-Proofpoint-ORIG-GUID: gZ5pEIkIKtjzDi8eeQNuQ_goBY1n0Sa6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX9p5nkVBOr3g0
 WS/hxQ3F4+T+1acZgRiCOitMLjD4USu8CZSoerV65tfV2+fhV6GjHCjkxmMFYfBYuJ8JOefb0EL
 Q5b9SpmhscFLaO5BQF2AHKxHFXhdZcQ=
X-Proofpoint-GUID: gZ5pEIkIKtjzDi8eeQNuQ_goBY1n0Sa6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

 drivers/pinctrl/qcom/pinctrl-msm.c    | 19 +++++++++++++++++++
 drivers/tty/serial/qcom_geni_serial.c |  6 ++++++
 2 files changed, 25 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

