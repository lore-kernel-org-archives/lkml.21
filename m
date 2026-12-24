Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083148;
	b=LlhjKrQ6JF1KtjE1bBW8Deb4MTMItb678XNLH0+XEbRTFu/SR7iR9AvyDquXCmBhacIp
	 E0lvGkKwd3PLI/OngBegGs+xhVCuidiedqEa99zH5SKyxwuirClPqj2LHLd+HfFcYbcMZ
	 Z9Mn8PX0gRRGAdUwMHJ3VX4d8b4QrWjgFygWhZ+qw9wibWxcwR9JW7qU1Ek0HqnNM68Fr
	 9fZMwjd9gni/aOWQT1+ecVSFcnMZTyRyF4ko4+Vb00nuKOVNVVH0Fesu1puiYIUP7rgwE
	 m8C3noWzPX2qHB3JrEDPLMwOmr5YN2sj5XWXCzaFPG8P81tiELKwgEpFYDkrctHMRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
	b=wUAq1w4P72LbcGkzTRoALp/0AoTMOMkJnzx/f+Y+/x2eARo1/DRShYqFyJPYbmBobzuq
	 GlqUXjRlSfZbMZdmhOtW3CsQYCL/MykaIw1ZzB3fwOXuMyFo7/opZXgNO+b/K4I5Ikkey
	 GslpXw6DyHM76SdaZQQDMl2L0sCFDDK0FhT8OtNqq3SmCbvRAneYcY1gbzK9HxlZZizFR
	 xw8pg8f9GKoc99KPD40iU9/mrekmrSWcnQCFBKG8PB4wpAR6jWx3Ee8s/I2D+EUYx/kQD
	 SntOgmL10G11p13+1Zlmgh2bLXLmEV2zuBmiJRWGdLisJDnFaeaxdxzdRLbc6qmbGMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PDM31Hf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNXoxAls;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C23606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDM31Hf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNXoxAls
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aIsU298164
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3D0atcA78NkUMRBAy63nkg
	nzkeFqfwkxO6PsjhDeEBo=; b=PDM31Hf/l2YADhVOsO0bg2rz1IJTnvr+jOSr7A
	axxC47adMUh1+qCPeqVknzxQNNthpqn0vK7A/cdr4RqEs51xKk0nxhXBAXzAxR5A
	FNDFtPfj/oN7QFVkq9+YZxyOfzYg+6wpYuItAwDMFXazI+929APIXWxGNnRilrDL
	BNHnMH5r5UO0eRdEtLWikIFXl7KHIuUYSzrYRaYjkwre7VbVolSBblRbMFn0kpEx
	4AjDpZJOm+oocwehFZDG54UJ1oFyJpQrAlYPPMjzP0m6fnbzrA9Mssjx5ut2Kn+m
	86eiFAM8FSlt+B1cNXdIHNAqmkK0Xz0frtim0rbemZyWvuFQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbcqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so572780485a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083146; x=1798687946; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=LNXoxAlsE8H2soMQOrVR9zVxQOQbO+dmytZpAjPOAQg6T6ZYn5dTpkUcnUcaUNJ13B
         eCKDTz0ByBJb+/DbosMQRgTvbsBXWw61fv80QjelbrHo6txUapQ+u51eZVveE5GK+CEc
         YLa3MM1lpXfjKBtaYvFiMvcNtjbMLe0cHMNbxCYh9D8OwEMYctu0dCEcgwqFpNdisIsE
         UFE2cv+Rzpp2Xv+9ZD68BTtIVGQ19leLpKtZ5s8Zt1jOOVju+/7yWxANbL9qAw8jq/gb
         cMVdHAeR1huoSOc4NKU834BnbC7NYKUa3nQuG/RbC6JnOLv4U06/JFvKecYzMi8I2bPh
         DQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083146; x=1798687946;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=rb3HDXw+Tvm5nBjIaAh4yGzMvFxpelnzSWFEdb+FgaPSxdf2xnZabcC9pf+mlUutRG
         V8shvrt3UzUD+90YDb8A9y7uoXiwtbRcDtf33uxWp8HZD9W5/iV/Zpl/YGi6XpmAAHjj
         hdtFUhNj0EqHFwYV97Li+AGiWaNXSDWHj5L3j1LdkGGI+RaDbUGoXl4WpSeyT8o5nGur
         el08wTs64Bn36jHJVq/bimxfFIPOAwdFeEyTq+bKB8HeGFW5MKyy3MkIc3U1taO/ItJ5
         DBm7w7UMxAHxhZ57qjBTBC/Gq5KKBN24RuOhScE6FOK1r4D3zI3PakMFFnWeyFM/3ZQ9
         TznA==
X-Forwarded-Encrypted: i=1; AL+hErFjvaqZbeH8xjVUMO36lpxLkfh50vaC3iIFP8DcsL2fFUwyp1xjDroX8De5fbzm8czmM8VwhtTpZM5z/Wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vbaT9U4AqW8AJ6DvvKw1hgN3Yj7TdrWoMbW1qtihq4HLdQiw
	9wUdWMUMDH2oAeVqU9a3FTx4kylF9A1Vz/3LGiWe8tDqOnMNHKXFhAq9yNaffq4F55IcuYKmSO/
	Jr+ZWi+/hiblHM88Z1OBIiNx3xm1hcDYF38qeT4+cxrdAJccPf1jAnB6ShI8YwyR+ntw=
X-Gm-Gg: AZFdTZctekk6jS+oFxjCpTxNDA2aJMHuh68byd6kuIVnmdVZkUQuP5w2qpdsa+4fA8K
	3b8WTGCbSLvOiAKDmjXcLvc6u1E1MM4CeKUD8+O8dGX7Fa24S1LPZ27SdLOiqB2vTgjCqTxGmmV
	5nfYGhgYuE4p8YDtk20XahX/Ep/QEet6w+UgU34kL4Ktv3MeOWOAlOXPTFayanG3inxyLJwvyF2
	mGLWdu9pX/HnWlMFMwzeGcF8MRYY0bKaQM3t1eg8OGrKaDWjzQhSIAe2bNoFwfFQOYo8Ir7bOeZ
	1Q+OArnuqFk0w+6473jqN/IFiF7aKr1jxm+Nl+4rmbCnIFxKCBAQfsbl7Wipulb1A0AfGgH9Cpt
	+tngt1oQ+9JBJ3Dwy4F3d/AFftW4YPTZaHhubVSlhCs3cP77MZKsI9u9uQFLL1Q9/KVOlghBYaR
	S3LkkrxiajWKwVR/Pl0/xHRh8YUS1/AkVyQ0cWP1vM32kOv2bNv2r/rGmFTIa/5++h/hCHcbJc
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253833585a.82.1798083145556;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253830885a.82.1798083145144;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: qcs8550-rb5gen2: drop PMICs absent
 on the board
Date: Thu, 24 Dec 2026 05:32:18 +0200
Message-Id: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEKSLGsC/yXMwQqDMAyA4VeRnBdYw6zgq4wdbE00Aztp3BiI7
 27V43f4/xWMs7JBW62Q+aemn1TgbhXEsUsDo/bFQHfyjuiBOdQDJ8IuGKcF50mjofgoXpqmFxe
 gpHNm0f+5fb4u2ze8OS7HC7ZtB61HoXB4AAAA
X-Change-ID: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1610;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=98pIFbVvXUsk3O+g86HkXMCCidjcxYq3RPniImykI/E=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bOJJf+oDjGFTWhoafUNBeHtS8WN2lZ6RIoa3J57z5T7
 +0/35/qZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEXPg5GLo3OBot39fwKFAp
 XN/Q20f3jLbEhNZOj4WHf554OlfXsJ8hflrBkwbW15ceuzTKZRfH+9w2kn5k4zbJPHN7X4ECf7C
 Hko1QkdCP9Y+KPohP19inIXU98U5Y5Hrxpecayy2LBDxsnDIPSi8OUk0K6ZfZvMi2azNfymueXT
 3OUZofIlMV53+4973P2kLh6ROmXEm9qfenZr68M31+r6CJ0p5/QW5TDq+cX6steS6kt7vc/uPxQ
 6duWyfNPfXRrnrHxIIup9L9zHH9BmknOGRUizZPdb+13Ghedv+6COnwz48CvXcqmGX/f+Ifd39J
 c3FRgt+WfRf09aQ0pZYXJSlP1WgUCr6y6FDdGTO9azwA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfXzOK0YeD6DDVX
 jAJ5001td91nNPFXqA8toY4JPlJFnhW6BZlSWrFK4kTk8lBFT/7KIHer8tGilSlXXgYCqTleqnj
 ApU2KNXzwWaVfSug1iK0g7ZvECKsLrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfXyZHvH2cuDaLF
 ka/kBOhqXjk0ZGOcm01YIWDuMe06GHUI478Iotwemsm6VWmoolREl9mbRXuqsCMPI6EEbBzXYsF
 5hCol3H7tsAgQ1CJKYeUJvwIPxYvuqA6amlGk1+hBvqoxGE0ROtybahX0pIB3xPagAofYcuNiPh
 xVc+YqPeLyDxuZkamUqzz63TSOe/SWivwkmg5pU0r59u4Kn7v+j3Oy3/CRUNm0fYXkfEjCKMGHY
 P76Q1UXAIq3S5kvR/0PB07tF4ZzlFNVuhE/ZakP2SEIhXwqwyfux52RIdD7Q5okDOzLNphItYIg
 +v0GyEpi/jPY2edbdytY0aF2+ZIg/o6c1/i80Tp6s+MXe08+2p9nCDyf/dTwVFHJvQrBe+nPDp2
 llLbEUiyoxVP0SqwJ+FnoYhRpUE+PiTCkUIUMcnVLTk7kLqZq0iBNW6n703xX4zSgY6CrN50Bb5
 jmklMdA/xHiMx1VSrTQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c924a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=1KHgKJ0_Co2gjVTHrvMA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: QDPul4W9SOb_BRyQgxR41uHDtGoNfgoI
X-Proofpoint-GUID: QDPul4W9SOb_BRyQgxR41uHDtGoNfgoI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

The RB5 Gen 2 device tree describes a second PMR735D and a second
PM8010, which the board doesn't have. The SPMI arbiter warns about the
failing transactions at every boot, and the PMICs, their GPIOs,
temperature alarms and the PM8010 regulators fail to probe.

---
Dmitry Baryshkov (2):
      arm64: dts: qcom: qcs8550-rb5gen2: drop the second PMR735D
      arm64: dts: qcom: drop the second PM8010 where it is absent

 .../boot/dts/qcom/{pm8010.dtsi => pm8010_m.dtsi}   | 45 --------------
 .../boot/dts/qcom/{pm8010.dtsi => pm8010_n.dtsi}   | 45 --------------
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts   |  3 +-
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts       | 70 +---------------------
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts            |  3 +-
 .../dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts    |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  | 11 +---
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  3 +-
 15 files changed, 24 insertions(+), 180 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b

Best regards,
--  
With best wishes
Dmitry

