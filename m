Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874901;
	b=susjbmsr8/isG/XIgulUj3rAHiUVA1j2Anb6lpHugz8iUSRkpuAC4ewdhpoNLHVy6gt0
	 /o+nE3fonpAWDApoIalP9C1kTsGNnbTSgVANXaiICXwFYVi7TflHHfxsOWrMj/HCNyW0L
	 XYGbhE71bF2uOktz0AeLP9l7x7uWQxL+GmWoV/0y/9usMDESaGPc3r5//8r8cf+VpXrUx
	 1/BaXhPcOnbzqDMkCPcay6zm0qV5CLOun30zXbwiPVGL5U5CYyA1no80gJPTYukZNXK7c
	 xHoisKmwZRyW6bIspdsN0drHs3Q92HLYyUSxPxPi0ygbzflpVKYsJ0tsLowMoViXs9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=fYlyTP8Zm+s/pL/GZXsWgOKosr6dOT1pw3GvwFool9/6Wz+FSw2hVbH1BOQMp/Qf49tx
	 B/q+87MnG+DjcnEjn8RXP7DOJ9HSnp5iF9XXWQg5w1UNEFcrOdFjU3GJCDV+DaaPyTWkB
	 7zhmqwv6F95uoReuIpBG37F6VnTgfgiwDlEtMzrUonc0y4+n5sOCV37TWkXn0so9BrYvk
	 88B1BvfTUvZzYEE5c9MdnYZqBLweHcoMj3Qo5+Dz4qZ3ykaOyvz4sHf85wD0Nh2Jp2m2I
	 +yVqJGLtOYbOLwuh4gW436fXsi6w8lVstPUxjKGkcCQcyr2/7mMbhygTIUAbskjZkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF86606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF86606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3HHjl1658945
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=lH1mO6uM6N5MYBj/zxSuGr7h467
	Nop+n4w5Ws61EYgokyhq10iyqFGPvim+uQKrNlbNULkwboyZooLKEusJOcCAXc+H
	PZbWPVzogdfTSUut2SbF+sPmkiPEucP8nbhoRfippmg5LPQjtJWZrJ7RPSB5cTcn
	uZxKUuJZ6/UafOcidvzzd7yEHZ7uKu/sH2LpLHiiW+26ll/khJ79G8j/o2TCTqGo
	nUSYDDadEtMFj194IkXY8NmQDZn92mbS2+WzAbhcSs+oWNvvyv3TNHN5RENoF2yQ
	5rgdqwlyfYKK0d7Wwqe6Mv1wqP/lKTSxwMqvvNseFOBw8QLJQi0BtI2dsog==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvb3hv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1518728c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874898; x=1797479698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=RrRW20z5PKZ1bnYLd90QBfjsOFbA4Epf6H5WL6eUYj+2242vKerJzVduvbPUyt/gdt
         imtXOBZg24wA6E1zEKNgbOd22s89BT1Ws6hVBRWMM+z+AwH46m1s6KmW4HUAu8MLsV0r
         xRbfS91wghHHhCeirPSOkAlLsn0PLNidLY5uRUy1MJiORWhLpjznbvlNmaZFgqGCyfpm
         5GenBdDLrgiTUpzVfcKXhqoOjE0cA+EPkzqEsXn+Pf/ihFd1fB3OP69E6I3YbCs7aGUY
         0aDPkk+gY/hWGWYCIIH4OlXFd6j76tqGvxdr6rdiOR1WOlvWw8QdmmaTumD0wcD/KBYt
         DqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874898; x=1797479698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=YKniVDXIzWoIyqFzV+SSb079FFGN1jlXDJyGXsZN5ruHmat+3bp3TnHzsH1znKq8Ee
         R4zlPqYOSEQo6OiFgayZ6eXsPK2tEVEqvE2hzdpaFyvVeIaVERaPHiysmigzRhTNDvCl
         c2l14noNAjXKIMeiFlwjLvLlusjvUQFDt/DLtOS/RoX0SgJw0ye3jNb+9PPFP4XSi541
         c6TKURYgGsrsgCo8L1xtmSzK7eC96C+4/FcNeFZ9+mWo2wDdKaVvdO8bWe9HnWQAjy1o
         uthob04qItJWcukKyDNuJqHn895tmmT5yX277ie/tYl/4wAmTqDFzDE16qeiGOEw3EWD
         bYzA==
X-Forwarded-Encrypted: i=1; AL+hErGVuEC98u1ki1WmFjvdkhUDG+OdKwyM7WVjAvuCKnqUee5O0Mv7wkJj9q9XNEt8dXo9TmXt/m1pgTUjc3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LR8QBhSwp7vmEsj4IuKEKW7PTFV/o0ZIYRQgWCha+enu8kyVn
	TzHswRn3BfvmWcjpWfjVWZOoBjdAY9uG9oX9uoT0ZhwqOxrJPeM9L0dARd2fllsY7GCivTCMN/x
	JWzK2xzVb3IgnBSpgVcuyw3N4lG5/kVkrBmlTqe3zoi/Ghyl8IT8kagum3HYjSev3mXs=
X-Gm-Gg: AZFdTZdRraZ8A3Px+XTiv43V/Wc6Cin8TgYnRt5W5f3C1ZbGffATBlwaxhtuEioCXJ8
	Y6vW93UEayiUUpe464CP/jycQxx0g6E4RYXPwRHoUM7Fi8vOAiVm2rubJZTQ1JsFMXbERroTe6r
	cKJpQlo99wAyX9CjHiAtbUZMGAly7dKE6iW3tqS1ZcErHWwd+0XvynAgmZ7Nr4vVjOOHRcm1tTK
	DcFIabcNaV73RvUkyEsRWN6MexktKy5NIjLeq2OWtQfN7jsKrB2qGaFFA4H2CAo/kVdrih4xVx2
	GBETiMU0rx86Vyq2vl2jzZmkfdEM3fUpHlhXIF+GYIC0LkshLNGf6j4aax+6HnFr14GHTMr8tzy
	K4wNUfIqgzPX+mHM8ge0L34IIpbG8ASxTckBWHR2A9fHIhGf1rKV0EaNAzQaPWbcBf9l0Yd8/Fn
	CttSlS91APQUcAoqvqU3pPWfnTWg2TznxM
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004289c88.4.1796874898076;
        Wed, 09 Dec 2026 19:54:58 -0800 (PST)
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004257c88.4.1796874897501;
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Thu, 10 Dec 2026 11:54:38 +0800
Message-ID: <20261210035442.762233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX/t3afCEUwX3d
 MCvIHqVIczCTBN2NFjyBOyc56o/CIfIzxEjAsIGys8GaLHtGEF3KVrTZ5PaTwpqWn7RrktoUb5A
 oSEM4DT0bTlzjd0PhOn47zMTla/shCY=
X-Proofpoint-ORIG-GUID: OVptPyM0VBzkBTlb6CSsRDIRO2ojNxya
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a2293 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: OVptPyM0VBzkBTlb6CSsRDIRO2ojNxya
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX4FmL2stZE0yO
 H9bvTXoBOCnZbfIQMPXjov/R61Q6483gW47MO3l+/7UUumutWOJxJA5jY1NOSDSw3LsEZGVIfzl
 Gre+dRBHXJUZHdM7eD15VGPc/+JfUpc9AWFNiMzw1+kIMvBxfnutnXcw7f47WEWQbIS3Wi+Xwai
 qRjxz7sCoh79oQhpW7Z1taAxKXLbkMt1TlBi5Gry+vXdnQXVtWwWc875NuC9BHPixt67Od47iHn
 xKGhO8//Ay2mKVDSqzaUfp46o2/63ejDWUROODcDAnAUZIvTiVVqxiFfHzkL/6OEV/QrzL5p4Tr
 GespCnqu+viGATTOa0yrhE2X6sBVHK6EZRrDgQ2x4SyXGNdcKZ5RiSds+RjZTNee6j7KpgIHPKE
 xQzVzVeEh+/BQynd3ip5z/h1IFDpSEGK9LxJiwOtPs5SmBj8glaELIyFEUJiFrfPIuu4TEcTXqB
 +HSU4D63r5adsFRBcbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100015

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

