Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678791;
	b=C1ti2LA2rjWD9IenMj7Jx6EPjeVeHT8NwoblP2bcx53JfOv6XZksOtQz500QuF5ckPEu
	 qfoEiFy6NI+ZZEeZ1svL/olxptYPCTCW4nOni77SAK1ZuGuKssjSKO9DzC2FlfiBrHlQv
	 83ilo2TBiFloQ6zL+of7RBjZVfPLtC9TqoDhcFkdgyEm9QPB4Jx3ehwFdLo8+8i2pg3wQ
	 Xm9aV3itt4k0Ai9oy710LXQEhGOksPiAmdy41iRv48CPZgBMb6D9Zh5sVqiiI3fraY0Xo
	 6Jtd3XkumRrU2QAd/iSdQd5mhXRp7BdxhFYL2VNSSBvRz3FXzF9jUuakn7TRYtw1wvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=dPAKywDz4HOKlANEiQ1eJ0ZbwgO5vBJXWtVnv9e2wQE1nKrj+gB7yfFbA1BVjUbksEcq
	 xRMebBqkuAAfgHkvkbms9imjwpurPrijz3T/g8OEjbsIjwcizKYd4jK7gAZ3ov3K5I3Hm
	 aOBx+A+h4lLLm0PiQPjtFI3Zg8Hlvbuij18pzv5A2IEprW5jHLG35wSU16MzoytZez53h
	 BIdT15tVKuSsDgm7czUwCJmAK3vhmcGTH784adzFYeSydruf4s83FOsLGd/OgJkn/5to2
	 NAqVxJehlCdC2+RcnO6tsJI7T2X4OLyyZ7w2F21+kBsmQc8Ofx39NOGxJAGUWVfV1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2961C606A698
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2961C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uB363005434
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=MmJjtu1VJElm2Mpl
	y4cjBLajprXtPQmXcfTbgZ9kVVwK85ACrNp5eTmsIB/9mTv1fvjgpO+iA/I8wl3R
	SHJsvrmtPfBecIWGKhSLgbZVTDynzBRrudGY5JRxU8kjEYicEGjXgZKqcGQiwFqg
	zs1y9tgBPuQ7k+IsC7bRImqGXuWBvmp5pRmDPcCjndbamNIn8t8ak3o8aRMJx6Bu
	0HulAmeeORxk0XuhOJh2NGtQnPOqlUF3sKyEm39/4KIQreKgOqrK1FTjE1sikAwW
	DR0nunTY/ONgLkKRoB4H3DTXOxfDsh+G/Mnheii02SOxLJxPKYvFSIUPGu0M9OyM
	f9sZIw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso631209885a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678790; x=1798283590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=HVB9O6AbcKu9ZpHhFekCmKNrqWYWuk4+nO7xhdNXGRPtqBrCNp4PX9s2Ktip2dGctI
         hBAsrU0NmwiUBH6vDYW2WIr2HJJB99diFLffmltzUBBasxyB0UApskoVGz3jc2seJo3W
         jMkIW7XG/yC0DyJ4AOL33quxUu+P+eeOFl9T+KSR9SesHt52Q1Jl5oIfj+vNxSCD/GN2
         cN7cik5P9NHqZ5laVn/Bx8yJNeEfAx99cKhghlWvYz+67WBDgHDlvKFSgZXUPh9J3ARq
         eRj9ktAHhVOVCHLqamS/wbfVXwQjX/tGLeqkkZ/GCBDxpc8tYfBgU9Wi4KLCl0wYi6bR
         hBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678790; x=1798283590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=ofnEO3dcpCQI2gOPk2MDLnaCsyjGaO4LwKE53kcXeeM1NhKyg1hidKmFZ67aLjAdnf
         KPevkzHtXQzqXIdkYpiTV0UzNuYd6pIqw97Jq8LDCvl4a4xTVTX2KUdkhvR4fN6r3jQC
         3ZL3mGJJs4e1gx15t2sRh6aTAD6i78n9lUV8zEXUQcSlJhwbpFBFvHG9/2BMKZTd4XvK
         0DHZvUVEwaAFrHhwcWcGMakFIAWD1waEKkYp0VWnSSpdeSsn4IzDeDIYDpcjnmk/Jwin
         K3wiKHe+qSEnk7VL+3WsuvVxQ51Rszkaz1OiwXY75ysjrbS2veGjUT5q6Fku4+s9io7Z
         lS6w==
X-Forwarded-Encrypted: i=1; AL+hErGU8qgyxeetoQXpfIpWmzsZytH2Te1Iw7wbkdI+/SHzWZiSWWOw6aoatgc9bExS0Txe0i+4Wl5fbaglyHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMIse9jzrc4yEeDvSA+ypcFI3C6pzB1H5JC9pTr4x4Dwa/SIpv
	uQzLhVyNn4vTwnd17Fd/dtC9D2E4E/aFyOEfKON2PxLRpXFG/2qY7w7tKVCoW1wsF+MCG2d7h6t
	mmoH9OFL5u2Wq2Xi5KwUefdkSKuKAvEn05E24nfn7h4Piaunae/z//A+a7wYa5wrkAX0=
X-Gm-Gg: AZFdTZcEmUDCSwawVhj/3m68QqhwIjy9yT2t6SkLTqRMvAUXBkEuj2IuupDw9db8AS7
	ROjTw9Uviw0lTIz1cqFwEf/MjDwLos8PJ4b3A8ad49kddNPg/0XdjPZtL7y8WgYti05PQUyUZ8G
	TJjud5NhA7/GSEPwrerhKoZuW6yqm/F68QS77WpP3h/2fqgxGh4K9U9c2MTCYdqcDl0jh2S4p6l
	y/7gEnCGdW8Lm6JeIbZ9gOmC3d+oUmVNuH4w9QWYOVkXUjaHnTvs/ejdBCQjmqwkvZtYU58mTVU
	O/+r2nshWA6/93G8ads18OMGNMYCbmQB5dyVIqBam5H4SVCr4/78rRYmufdnq/ms2r/27LS5oFt
	mvJ0iLkCmTG4l5J4WTexLUMlkZ99/1B/OALRP4kU2aJ25nQvRW+vIcZCaDqv29b3gp/abDyYG+9
	crOAI8b5WUp+XXRy3nmypjdXUIod9dzwmS6/j/ovkfZ9UJH3BMNJ6vRJJTLIShj4x8Hvgi2Tf9
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149572185a.82.1797678789742;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149568985a.82.1797678789295;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:58 +0200
Subject: [PATCH v4 2/6] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261219-sm8150-display-card-v4-2-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6Sn/jK83ihYuovif4xL6I44n57VUMij5yq
 DX279FTpUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1WYHB/48yxvQ2dxp83HvTZgDZvoq1MBUZ2YirMnirskmxOK5rxsUHcqk9LjNLZKTwgXHL7RgkBK
 +OPXunhBGq3xg2nVWxXR82mQCSa6wXLTT3/34WsnH9XfQZ1OlO2TYkawP6+8ACy4bLWE6jgmUw7
 b00+ggnxHVzt34jBXGPT8fY98whiuEbVT8ilIavnOMgaGdXMdAXzyCJmOaF+7xTuNMF90EKtMHg
 AnwTQQKTWIdLFEnjXJNlpBl6Khn45ivSveG5pOjOg9kTWM0AcTHa7vLcw3h3axJgetXooXYrkqZ
 EqtZRd7gpg/QedyG75q9YemV2GCWohmnwXBVGfOHsrw58ulZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+ptqkFKe1i3H
 b4gaVYLY84i1fFGmyG9BJGBNK9IAuLzb3ME6cdy1jWAGvikBb5mgl3Nq63uKekkathaSvHNUOoP
 5bQBrs6l9EPznucPhM8DeCysOpLNopk=
X-Proofpoint-GUID: aYMfszjGbWmdrnIVr1iB5n0jDkvhs8DU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwxNWs/3fJaG9
 juMxD38WL+gn2hF9FKemESdRgfkYkff/jaGIaF2m5CF6+/X6/RqYaVtOScxWY+aCnAMcdG9pAG3
 7RLlGZA7LM5zlJktso/kAgYdDiu5W+74z84uCTXYAQHAF3rniOk/NNcBOtzd66Sgq9cJfdKd+45
 qoBzHwHKiynSLuLzRSQUkwYaSTsIRHdUWHWKEvoSBfJg5NqITioVPnv7UwSYCD0drrzOS/HpQNd
 1zdpYVFdDJeJ30ujpnL32rdz4bD76o5AhYLFmjGNLbJtYw1zE7F84MP7w8cK67rcCxVfAwkldF3
 qHrKEU+5NEmTnKNgfzjp1aWgNBZ1tltk/eEv36+5VNXu7ueaGh5NuJSzkuhfyR3cYP+gn9O7+lb
 vm7xwcc1N0qCehggcmNHHpXDeA6x1S1J7RgAmEWYVJzirKO9Gxa1aBrYMlys3e+5zRGciVi38Zf
 gx5KdFvnyC7xpdhAGcg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2666c6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: aYMfszjGbWmdrnIVr1iB5n0jDkvhs8DU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

