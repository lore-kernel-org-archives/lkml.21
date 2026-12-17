Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479824;
	b=QwRgpvptG7/72thHQikelUGGI7X+VRgp+Z32U4bmClryRQ8VqQpqxIPiDzqPmcGsI+lD
	 gw//f7F7lLKWra2RyHNCE95wAeKHWoGR3A1ZASlp7Lml4aMszXdGApnWCsTZ+F0NdRn58
	 ghqggXMwXt02cFrBc5uochus1kRegUmvY+7XzgnfREnI25wG17GNClJARU+QQSlciabed
	 K7/HcwTrCsC1htQQdX4cQ/0jwiil8pdK/g8qaC7XVKrS/xFRFokJifdokaBTJXrfnEbVD
	 5C5EcL40Bt7MDtHPWWg4NHNQeIHDEbwEjXIUllfO0Ar4Ex9NTwRlSPmAnpjhPq7330w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
	b=DdNGcCQDA7dflpF3q/JLIdGmhmHnx+JhzJLGKH7O1LIQczTl/SSEUSprXgmeXMUrJTgi
	 YsSP6x7sVMaJleBnL6jHQoiIhNT0pKsDyX6KkcuKwS30BE7XWAOcQLjIoPmQP4ATyYqnI
	 2YsTnVP5ZkkBKyC7K+b9iAH7gxBY43ARzXwfBCsMaOC46PrxzhaG1gF8F/Zz2rdTIHPrW
	 xcKUlyGlbIbps+jlVZf8E+cd5h/4yyBjjZ3wtuThaTUUWJu1ZeJ9h7JKYWzPc5kMSRh6j
	 s/wCXjyqe0AZ+7Et4ajCgShyUAGC6Vozs1Rz7OtUZESmOauICkk2DVykiagIBJnTGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96992606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96992606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bORs4158384
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=; b=HBm5T78xvlH4bzVr
	ghgEe9oeZI36SxlIOuPfV2ymSMz2uf2jPEgSLABHvl3sDzDQA0AsWvv3YyiT5iOK
	dyIJFcYVF23TZ10RM06OfHLY0ysg4GZmH+g1MkMrgJwyY0j5bnxVPrRBRtf2Vl2g
	J2id4aXWjAKJGBVUD8655akdcd/5LrRcmD6zXfVN6lRhPPuZX5lQTRkHDoFxT2Lk
	DTz4AJW204dw/Dgmt0ambocBijqt5Uw6cygj7rPEA66tVlHY48E0QD7OgKc/pYMy
	2qsNpPFhYnbj52cO72BuHjUXYCpoCi5bMMccAoU+Wp4ZHnQ65QAUsybAFT0L82N1
	dWRRnQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:57:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so267385b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479822; x=1798084622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=cHEylAUwhuQfVzF5ig/b9+RM8Tf1sjKcdC1G4rwslRVKZBqtu8EOpeVdbQwVwkBSOZ
         gyUpTFfoiCGhbpdtk7koaDxkDLXkatkAVbQevuo09r1vnY0SVWMbb+GAMAYjIsH6Kxj3
         vVD2a1fxNV32BlLhyXCI/IGuYifzz/3Zu43fAb37WgaUVsMb0ZqUCSHo53vidvbi5jZe
         1+Dtyjo3dx2M1hLHgsnJstcwBzQ2dGpSIk82q4SdFnql2zx439Fy6UbTDdwwVWx0AnoG
         iCZh0K57lEQ2nKrpdpi6qE6HjlWF7jEf8v+GhhueElyg38W3IwZ22BZlTXSKoRcHRa2L
         /ABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479822; x=1798084622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=LQHrB6q/3YA/EYzN2PgudX+ftWPM5kNywEenxOBXwuY2H1YhU74O5rMbFOqjTq+Wmo
         8GVTeKWJH/vGG3lI4I4UQzWka/liFMGCDRsVTr1vL0xSd6sshazJx69TY+F+zVUNAucd
         eoBjVirY2CGvkExNenIi13Ji1z/XLgkmI4gEzQXPClGdufSLMPuNR0d6xT+lA8nZDA4q
         3FnAJLK2AttfwAhVNFh0x9Te9YAPACcIK0rKzHCfACyCHCFYdDE7jchuUCphcPfx6Llf
         9etfFZGkd9yv/8yov1M3v6qHFe907hY0OvT3k4BL4MfJloP0hovwSQYFBgD5YckfCmy2
         6FDg==
X-Forwarded-Encrypted: i=1; AL+hErHCXkDrC8/fx3g76sWck9qpFjl/5lYBe/3MYhrePuttoXZrIliZFj0gCbxXmK/1JAdNGPR+1aESaUQCqr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRoRtcb5isYF9fj9TAxnviD/AbvpmeF54EHAgOL2dj+lA6Lijm
	BineiY5D57o/YQcLqlwK5B4n581nB/9dnL0TrwK5dLhClZXa8rApH2Arv93DAhAAUdyfm0fMuSl
	KJtG+/Dtm8neGO3Okl5ImzvMLxdW07QVJjEPVG1/WGN96dxg0LNtb8NjUrXYo9WXCFa8=
X-Gm-Gg: AZFdTZdrdIJyg3X0PRMOsgjOOn4xZtwj72DU1SA9+r34uiHyhWbphZ5nnXQaI0Gpty5
	M/85nB3XxrUXho5vydAwQswzYvRYChfIVCmHGF84ddHjyxop6sfFZNBlmwJprZacjtj26XjmTgB
	AqhQPZXl5U5IxSxdbE4aRlsLWhFfG7kberLEOEKZt5y3QrbRqpExcpJB7ER6GOnPfBarFG167tD
	zOlcnJCEomZS1ht+ZIPEMNFrj68GE+wju+xcn5lSA/L3BI5mi4zScXbIUCt/jbmJoRMxdKVjqFB
	OWxs81zMFm87N4T7t2C3ZzZKVw/ifdEF4xCcG8H2mujmTOZu95SNKDTKHEaVSlHnn8oSeePrnBf
	lTc+oxcKYcfAQSstihbo9KZV9lWIQW94R5lRokGbZFRYeZdBiPNQomv3wQbbk9RzT1IdbfkMzQF
	ra6v+T7ZZp
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248590b3a.15.1797479822146;
        Wed, 16 Dec 2026 19:57:02 -0800 (PST)
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248569b3a.15.1797479821666;
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:09 +0530
Subject: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX power
 domain controller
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
Message-Id: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: QnuyIwxP5XUnw3W3wwP9XQu5_9dvEtmd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX787te54tT9mD
 OZdunqAHxH8MoIo7ebEt/mUq2uUKmnfM5emF1qsN/5KxXG73+JixpcnQ6tCRO+hmlW1f4gLIoCD
 7qnBtGkKCWPPk/FhK3WXKsDjsChkf8krEccVc56+6O9LvSDrVYHnoqaCQVhqbomtH84aMbfBA86
 c5abl2091L2zeCo2jb4hDBJZuxau30wvU9scixjZfaIGzz8sPUSDgaeZ//bFFmmsc2Y/yr6aYUz
 TApsWSghLMM++VPX85k23ZlW7Wngl68/608xQemzvrv/oXLCQxCpljuot77FW21FzlVbXU4wUrL
 oC5lyLDrRK4A6xtvY044WG/m+WmIbjpSQa+zrUYqq/zf7LJUm3CcuL60r8AVsRkroWKuZr/Zi99
 fEy9X3MNu8/R6+DrmwMeoAzQzNnUoe4MYWOmWXQepsQVAgOHHpUVIcG4y0cLSapwRjP2StCEVz3
 Ux6yU8DVUKjP2CYOong==
X-Proofpoint-GUID: QnuyIwxP5XUnw3W3wwP9XQu5_9dvEtmd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4ZrhQl2uWwDB
 Matbht338MgC9gsgwUqlJhKCmY4JdMIdKofPcC1hC3BrD763Y3tRZf0rFMwaMeFLyULn95XDcC8
 zBndWltWASclRMDSP01z8bY43yQBpxk=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235d8e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hT7VRaO1qRQS3xTvMFYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics GX power domain controller
(GXCLKCTL) found on the Qualcomm Seca SoC. Seca is register
compatible with the Kaanapali GX power domain controller, so document
it under the shared binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6df8d8c7ac28c26a89a27ad1b8ebb..29e018a9ec04a38d6944396f3c03dfeebf44ced1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - qcom,glymur-gxclkctl
           - qcom,kaanapali-gxclkctl
+          - qcom,seca-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
           - enum:

-- 
2.34.1

