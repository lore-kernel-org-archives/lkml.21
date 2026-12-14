Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258591;
	b=nYpMWCKpMdlC+nMObYG8+KkGqnaAyt2lqG5gHpaJ98xW9Www/OCOXeD4L4fkPMzKmrL1
	 WHMb9P9pYRsQc1KmuG8xGX9C4OXiM85ArVUujZ+FqCH25Fmx+Z6ksgoHy5yKPisSDWR3N
	 Dqe9/1csafav3NWm8eCEwGozklNd+ExnrS+rVA9tKghSiFFZpIcLKK+L8Bhoki909dfHF
	 z7g1BYXtWGofL47+mAzZAhXKmuflUxNdXxGqIthf3i2Fa1B7BKn0LP1pVromCiw7ssCFC
	 KofKHag5SN8AfWXkgUx2D60KTWNRy/4kIeV1ZEG6pYAnNvfld/GXlanX0/b/4HM/zEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sFcUOIxTbt52Dk49/PH7NR0kSqshKktYeAHfh4oEW/k=;
	b=Ua8CszaBArTtcH2uclwJFTRKOrzxiIRS/tGdcjr0by02Y4TW3MeIbmA/mVjaN28trSoz
	 Cn7+9NEriRz55H4OZMPgJbb+PMkGRnjwNw/xegKSsSd/WurpVUKoIupVs4Pj0x0W7az/+
	 U/YQ1x88pWiBifCqweQGptW2k7V13fxriszEn1IOPFhbB6IMjSamo0LrZYwJeYE3PNVhg
	 0recKuSyhxcTOLF7qbU2g22djdjFG1RU0v/6UqR9ps42oO7asP35sx8MlYfk96HLPrWdB
	 9b8xTeHVhmC0V0EIQ+cnGhxBm5aQ9wL5rR89yNuNk5QUySMfGIw5LTguuvyeeigIzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZRnBSpd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzsh8sNQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C56606A697
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C56606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UZRnBSpd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzsh8sNQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqCc1411766
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sFcUOIxTbt52Dk49/PH7NR0kSqshKktYeAHfh4oEW/k=; b=UZRnBSpdMTrm5DrE
	glnjGwAc1A4/Y6qatTd7XjgpR/X6KlZ85fia9dUI81fmmaUmp0aOaXAKw9+be32Y
	Ak1WMi8tmYmzk331wFKX2cEkyyWx7fQtiUj2HONSXPyesK9k309ZD2MmNiqcRhjK
	dkL3ebtxlUqZO2SFx/4usBGbuPKhmvZqZPSSZ+tTnI6/Oek5NicPDQMm/zXjQZgV
	cKy/bzXNa7hdnZjNBDhGpy+ZFmOA36ZEM3TNuXvgmkapmX8IyGSLEgfDIhKuKstJ
	sPORTKAiOQi1i+r6xV0XEWJH/ThbPFtA6gzLkS2UW3EabEHKKaRf4TCpAKmnE1BF
	Wyjy3A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grp9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:49 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so616932137.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258588; x=1797863388; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFcUOIxTbt52Dk49/PH7NR0kSqshKktYeAHfh4oEW/k=;
        b=Wzsh8sNQQyxjA+El22OsnRU9GJGC8Z5aJu6+TeoD72yI3AKSpYha/DBS/R82DOOS4n
         hLTrSFhRnYwMcEjIxlIJFu/t7T4eBkq+YINjgiC0WJQRCHOMoXNX8vB2v6zxVLjpdDVR
         OB3vlM7kDCWad8cx72y0RWADOe/ANGGEeYvm8skT7xmYwpBohJlvpYAIO612z1YV4qXm
         S9neLG4EFZYIAtk8/Uc6AZo4IDdjNdcjWY8wewep2a2zEc8G/NeygAo0pgYZL0lgOT+V
         uNGwmyLqFdztsHJNF9/a4SlNhIPpRvUCd9g1CzYIf/Uq3Mz04yJ75lr63fSqFm0VNp7a
         VfvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258588; x=1797863388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFcUOIxTbt52Dk49/PH7NR0kSqshKktYeAHfh4oEW/k=;
        b=U2K0yLk3yyR/++pJaxoLwl8lY4ds1tyuWQ0ZPo26e2uPaBjQhihJ2aBawG/jMTIk9C
         EG7Ed1aW9MV//tI/bckEKyeow0tvUeB6yv01iq0ufiAQzJ4VHgkVJntauzKEZC43/X2d
         k/KAGZSytfQagIdqk7HDec3QgUdLBBqd20CUBBrs8jQl+lkYxd/x/O/NTK5BGg4stCXa
         GgQQffZSttMqlNknAZTc8f8qc/JTFi495UubZheW3Ffkm/7uFmnFyPBCoJeVjNnf6Gep
         uxUmvrn/JIcOwJQ9u/sGgjE6B8CDCIOlKgqzG3Om0h4EBOCcdDbyqQjiEyBdtav2H+Gb
         BrBA==
X-Forwarded-Encrypted: i=1; AL+hErH8IZbIc2ZY4tkAbx+59eoKJatSNDOa9OQFH3g3dgzzvcy/KLek0tGlU6UlgNjLD5hc0d6ZPhzxwk7l+JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiWiRwq5cwCIaJGwHg9LhKx+syhqaHKr0aSVWBgzZH/O5+sL4H
	4fvF3bHtdHQu8vvWiR0rCRWb23JOJIj/ciR2Cm0gnYrxlZXKBde1HnxIdjvTTBbnL8erxvGwW5f
	ifmTQNGDr/PZS6fAJaBCH4AwbUl14B1CPAFslQd69QvRCrGWDL/qsYy3KNaLAiNxNIKw=
X-Gm-Gg: AZFdTZc/2v79tQVKDFs0WXJhQHdbn92UHVjk4hw3DYpJXwYultoPYZJyIzZ/daCigP8
	DC1GPF0vBk4JUq6FwSKBTIdSky8qa+ZAlWqkRhbKF1gdXYJpRQiI1w9Xa5bbNUR9c83t8ogaRui
	qxy0bvkuKMcpypfqwbYvbAsnxMZfJuGmp6OGGR4RERIxJhAaAqSsWtbbq+K33+4i4dpgQG+Kc1D
	jEgGzfDDuxt1ET4CD7nb+P6IKtPs7PHFikZw23eeaM+cTpQ4xJrZGSWRPD8MCqfVbOG47m21Hyv
	BGOLrPPrGSw2IOc2674W0YnuU3WX7/cSgHfQZaI4UmvNiGSupb9LHfhoJtMYd5iQuwZmo1yxweq
	vKea77nxLmnxdXshRB2qV2Fzh9LCPVIvkN1eSaYtmHHE6BJoB8F5oOjdnb7Bh4vnWJ+EFb+CH5x
	B3LJaHhPyz8hYw
X-Received: by 2002:a05:6102:445b:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7db8df23187mr2142429137.9.1797258588394;
        Mon, 14 Dec 2026 06:29:48 -0800 (PST)
X-Received: by 2002:a05:6102:445b:b0:7d8:edcb:5f57 with SMTP id ada2fe7eead31-7db8df23187mr2142418137.9.1797258587927;
        Mon, 14 Dec 2026 06:29:47 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:36 +0100
Subject: [PATCH v3 2/7] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261214-seca-base-dts-v3-2-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1433;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iaGLxmRMtdtvBRr/4EryahhZlZda0FoTCoQalC0rMwY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1V5volZ4oariWYDHvuK9HvNuSJGU5vPT1jQ
 SLxKR5ch6WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VQAKCRAFnS7L/zaE
 w5OpEACq2K40lDLTre8NM2QFvnlszmsyuEaCNtiY6+0dRaHq7laq6ab3W6MiTI/b2bh+CPzrr+0
 SLaUsS+8vz//QHtSVHqdzx0L/WT9EgEtgT6UJOeUcUfEAeuj/ljlnbeQVWs4LrBtmWJf/9r3fCU
 ksoTq33Q4Ov7c/hbwxbm5KZkn3RzfDu1euPuEEpiwtZ6Y5vHdyvDJrzsm567IU178hhKvD2aLji
 TpMj41O+rV8AaU3gVbUgEaxOisfIDuodyUxPDV/fNH4MXbuvJkgGG6xwinsnGgAlN4gGeZsdTQ7
 ovbIhg5KdRrXel70V09u+0gpUpVBPwECLfoTKV079x8MJzS/inZ3c3YeH7qkm0KPqgYqsk8c2RR
 1WhbKl1wujOPv6WfYQp/W8DXgMaMBtq6ImAavibIDiJR8tLAKFRS+bQq5W4reRSSoP0DLeFdWlP
 qrdqgt6nesBNmzwwHF8fv9dJhKUBCAEFqFLl762AK01wA3Yn2+cSXbNMT/hCCYsrKJCbxf1uhQo
 cd+FpHmK9x2+Ew7rp/VX7HNFsan/1DhbDsy6p/IxaQ0618ZQYv3lJJX2hMkXkev4fm/VnQNh6yq
 vYwn3iWxa3IMugR9hncLcuItQbcntAE38EaG3SPGrhyK+HEtT7NEiukDMFFAT6B2Ykqjjm0/Z7v
 mY+eJfXTD7JxYsw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXzopr/25UrsEL
 2X8BgA9cGl28kuPZc7/PCLzYYtyGbyJeuCbMkd/0JIJyEGnyXWWH0yBW8gWizryFcoV6u+Lco6n
 4WAjriLVbTRsjX67w7VOe2rwM3t12x5b4MXGFkZoBDMu67mQrLHykcLaoCUUnpqLlOgEiDBRriN
 ccC4uoSXCnHkH5pe4XKbCXU+DPdv40gIkrMqlHAmmaZWoK5yjBfgiJ1P39xtJ1RfnPArs8Nafy0
 eFsESz8Q9mzC169dc/3QJIPA60RMT01BMWpSqF4de/E71Mc19CVAphQKqk+Nx4eC/kfmVlcAhL2
 xI+UVcY2yANisnxk3de7XfJJ4hdzKcerof+g6GBFPAg1QGBM5HzWeAb89z4MjVJ1nvvEnzbGytp
 P8or/axBpY5RW4vUrNRJxT+sBX9CaDSpWoth/+//yIFVB+jB8GolUFwNoUmpgxsci2Elw9Qzemj
 OGFD4qymwJpp2/a9HLg==
X-Proofpoint-GUID: v9IxGhZ_Ug0uyVibBiflekYhJZZRQGLU
X-Proofpoint-ORIG-GUID: v9IxGhZ_Ug0uyVibBiflekYhJZZRQGLU
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1ffd5d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=LojKXSyci9O2TspJznUA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX6BVzziNoT+ON
 dhTggQE/BUuwIwnN/OQuId57ljVwQUzeUH4acVzK9YjNEaADTdWv72sTmIHrosNW2REN6wNJjBr
 18dMd7LY3g0CDdLI8yE8KgCIUGhFRCA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the GearVM variant of the SoC, where platform
   resources are managed by firmware through SCMI.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

As with the Nord SA8797P Ride boards, the board compatibles use the
SA8787P part number. Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb0000365641e05f2cd94e6c838e5f09887c..7106a35088ee1e1d9610cf90037012323840b204 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,sa8787p-ride
+              - qcom,sa8787p-ride-embedded
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

