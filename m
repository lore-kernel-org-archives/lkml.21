Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962359;
	b=hY5S5xumHRP8x9MHmEz7eN77pGOjW86DgGkYsEzQpFZDsqHFFdOJonnifXjU5tM01YQs
	 KeNM5CuPU1A/op/EFdu6/NzqmD9YasAq8tAjwNVWlmmpAMKsWzoAmH/n4Zb5VkQQzlNsT
	 KHnadnRV/7OVYaI3oY9Zx2EcXJVnS7JjIZpGiVTuAwgw70NAMBqIkucBKu2o7iUWgO96C
	 kug64SbkvWHwzCYy2H3D5NdRDP/TTbESvt+Hhxc/hfALgWY0i6625lY9jmBmrgCJG66X+
	 Lp6wTK4sAdWxSVv650SSDzRbRYMZVlcdI5IrB5bfsiJ99fsHlxDeQSFT7x1yjAKBBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=X4lzWV8Q9T/jeOT8xOZzMzQojRiOMTIaoy7U3JPKs4FhtYgXUuaf9iy2CQSQXRRJgVoi
	 MNoGcGi1PgLNYQvZYXOJlezTUWLMUVY+GXbMkuIlfq9E5MqRduahg6ZT1xhE8QTfLv+H0
	 s135PIjXdHDjMJE/7ApTh0lTNi3u7ivn3qhG3bGiLDCgl/efiSlLL5yL3zjRznpJnmYpH
	 uq3OMAf05aB+FmvV8A/KUrNne1/PkyWpd6wWA73hfe3S7pROmvwrbfLXfFWRsyHtDcTks
	 ouq+M1fXhXi6IzMm7hLvpEXE+Q0PuECzjckD41mxxTMOC8fHaOgeFI7ys6UJr5rZ7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H6LH/WPU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wm32doKw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76937606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76937606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6LH/WPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wm32doKw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2xMKC3474670
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=H6LH/WPUCi1Nn/LzanTDK7d5oB/
	i/Xo/+V5wqRFO0MKUvW+k/WzVepxfoZbytbhC9FVOyMf04kkU6LjUI+CwQ2utUJR
	E8/UOu7/8322av4J/H7QNRaUQ/gYG6ql0EolJYGatx6r74SS972LfhvMnKlwl/uD
	NFEn8OGVwVvbFKHs6v33TcpVWwPXtSI17cjH0zu/SRowyMivaUB9ZI4PemMACz5l
	x+IlUYFr8U255MIr+myoehOOeNZNrddNaNge4og2tC8OIqbaujp2NkcAyp3A15Or
	GQvuHmmAfqOlMTEuQY6mEHORg8CrRVqFtmyP+zMCtPb3wqvg6Fsa3S0G3qg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdbjc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so290107c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962356; x=1797567156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=Wm32doKwYjaIvKA6AUpdgu6eCp8Y2M+6KXbdlpSzQFA1wO4l/8qLG6ipOAPw53fP5D
         c9b5IkMfQ1+IlpeKfs9QyBFGhqYW4wzF6smLBBayGNVie2O6jK28SZENs38LkWLfiGpU
         hF0Epw5EWJ3mSE+c9EeUPBSfHNL8QLRVAW18fbhn1r+GhhaZ3Cbeokd0AWArRade8qUU
         lf1Ph39A2LltjcMfxGPHpB4N1bgC/BdkVCi9wlxcHSNggCewybqY4eAPpIqFNxNf0rcP
         NBHQlo0u/wLTsz8BbXXsr9CSRHKRp/A9qeVOeexwp7bOgOn6eaqS1Ke1oNMF7ApZrLfv
         u9/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962356; x=1797567156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=OvHHkgrH/P6PiWYIuvW/zfcWBfNpB4qQgccxNMKnM+G6jFxXMnwr4M5/ZyVCbFZuYs
         /LeJfeS8UmoJzzanLkvAJ7fwWGhcLaD0oK6k7/Duuzif9U5/by8F15LpPUxi9iHFGtxi
         1VN+qprOJkbXA2jlr2hi7gJUYMk2JRoyyUu35VdZ5AVIP6w1JkY1Sc+Xxz0gBVOBxill
         LIF3dQaCsGL+pPKjVaWMSnMrJsfaBDTMSb5M4kvKIxo7clFvP0d+/v2HFOAW+JiLpv47
         5FuOlNZTrOIxdPJLYPbZ4Pqg7V+WJdgEhjYx3zl3irxNyuVLTawtJcTAqSnUGpj87rg8
         Q8Bg==
X-Forwarded-Encrypted: i=1; AL+hErHPtuOtn7l+UR6bKEm7x9qvKoDAADE27JuB3lXkafjUfgT6EPsTVWpHze83AAoCiBNNwOB7aQ8isz9Rh/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WgwXqqyQ9qxxUNRsH38AWHhNUWW0Y9cWfUokIygqMuD7nE+2Q
	PA5Q3Z8Pto0Pjq82Vrvta5TLcut+m9QS+vmLfWmYC50j469MvcIXIEC2ylHrI+7AZj63M7Pgb6g
	Bezk8ejPEomOIp8BQrYmilDcMv7E6xdkuWy0/7dMN6Dm6A283uo03tAkiFYYRqUmXWpk=
X-Gm-Gg: AZFdTZfp8/04vUTaKPlFfXd6X63AvG/qtwhocGNQA9b5ZFvObN9a941aGTOJbCLDpUl
	WRGr4Iecm6v7oQci5qDTngX/CyhiEKScfmYDafXGC9ftkYTx9zy1JIAgAywlOtwpu1Ra/80At3M
	CX6kKNSHjR9KOWrHmShvYPdmcJap2hRTPC5zn5D3hsCtgGzgmkoUCdn6mS+V98cH0HtXJYef0i5
	wmkLSnDH6q6xM7UROZyTDpmnMdWAH3DATvSDtnMjMh8M+mqe5FHHMmIceKagq4CosxX/NW2pCbW
	4eRuEpzLBjT2jfY/7oaqpgfTVAtWRzre9mGYCIZuPCNZMT3OaZRuQF5b65/8z3ESfSaWYojB6J6
	0f6hQhkacJX/qiSD5pv48uuMdwJEO6QY0yXOi1QkHFSruv31VSvEoiMnRGHFc6uMFwU1yKaloZe
	H/tJbyQaba9qrzp0LxnJUYg3qMWye4jdHO8k4i3by4P8I=
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1275016c88.10.1796962356438;
        Thu, 10 Dec 2026 20:12:36 -0800 (PST)
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1274995c88.10.1796962355849;
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 11 Dec 2026 12:12:01 +0800
Message-ID: <20261211041204.948381-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: rzdjuc2iAkAYo9MErgiRMAxTyG-BXDms
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b7835 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX5LNbmoOPt2aw
 b9L1nPJvw8fL+NWVr3gaamKTx6+vM3pKB61SZUR/GPL0+AdqcJWzuutAKY8Nv9z1R2M7AIMI7Wj
 cfCuFIL4E1RKvmVL4AHNxJBI4+T7PO8=
X-Proofpoint-ORIG-GUID: rzdjuc2iAkAYo9MErgiRMAxTyG-BXDms
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX7IaDIVdiPJts
 binTftpRSFyqQDKQcPBT9uhjFyLF/sFXUqHgeixE8i0XUfu521TKkIRpCPBP3yMEWnKCPN+7vEV
 J4PJ+w4S63CJQGWS8JD8ZPm/yyX2UheuGud8OWS4QxS19EVmr2a5FHWWVQ1vRsWw5AS/mkr1bal
 0GUu496WAyBSZmhO56vTGJA6w0knx1Xm9YlF/9tzxv3SCYj9W/x1M/87O4+q5Ir7ZmHTzrzEj05
 217OfZsnqUAsfCmEAe/Ui+IPidEi4jqh+RAGJE/+Fb0ssmNwa1sG++4BKAgqu7DaFCsJrNWvqzX
 a0NLkjEtfLUDfMTHchoknFRmCojIDrqmWU/fboJM60irFQ4qL7IoawX6HJ8f0j+ibSqj8AcMjcG
 3n2H4Ih34rYQ/NbFiFSvpQTdKKvJ4WLW+lbgUJoioZpF4bxjXDLFSjxtcO3AcxCtf3J5ksPiTxJ
 SBxX8NIxQD/SUIgZoUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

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

