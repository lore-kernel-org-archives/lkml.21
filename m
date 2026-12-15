Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345492;
	b=k5mK1wAQUd6IViKfeOmCw+cCqi3G0tGLVBc8IJ6a0He9TIMDjUR+JLRIjoYMstfxg4CU
	 phViQdnfdApbHNG+qkElRFt1J1YwLniI4EGMD1jTsjKmBppym6y5eMcpdWzQItkBD3cQe
	 zf8QADz6+pI5AoNjnPYl0wXifbleb1+IaeSPoPpNPuxVCq+Zmi7fi08sOCwnk6FjR2oH1
	 YOCVLoWxsD8eV/c2+eUQyCQBUoEJYKF9t2HAK4lBg1B5ovx9CxYhYGiZgxKpnONq3QirU
	 kYs8bg41UlweqDtSBmyK+D77bUaUA19v4z5Ac/xNeFXDMqHHCm98RfVcvX47UTutBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=4IYbc6b7tthUlXHeSwsBLSULcrAb6Y2B67cnzpLky+wbS/384U6liTX+FlK0soKGT4VC
	 /BB0HjUcwE9EP2jQYxeC+fULKerSMeImy9EzwBnA6lpBravf11hmDkiDvwz6eaNvCUX1/
	 zPmSqLtxFon7a3wJqDZtoFLcCGZ6bjDk9ywsAhnnSB769ueLO+SCLsr5qfCHbBJo/aSeU
	 D6VqUYUZ9tTp6cVH2yanqTh//gq4sM+gUijO95VHTuVL5TZsAJDHVDkjGWnCn+5wuudrO
	 wZj3PxnaXge8P7JLcmFFdFwAoNq4dx+IP2xMTB/rhtIiY66D9WcnlF+QHrue/RjSRMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhimRZZ6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1DF606A687
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1DF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0GgZbhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhimRZZ6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1dDG4090949
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=E0GgZbhFHbp4jKOg
	65UI0x/fJboI/a9sXTs7f7kDNYH/MMTL1YCEv1ld0uT4MzmJog61tE2AaEDAofgu
	0hICW38SA/xwhukZvIF83GcN9o3ET/TYFyePRAloSow+lG5nAuGg7esIhOyUtVsL
	i2ZvK99PhyGn77SdWOu/lnmFLvof6S5uawA54Ksb+iHlohty6Or9xAIQJb8vvxrY
	MhaMilK5lS0BAA3JqwvRLAkG2p+plMhJhiMFe6z1gemHvyeLMAqg/hBSZ+eYh7ao
	2Z5xKBEjD2whn6n3w5rtrgn+D5v8/tNGl/ZzDuUx/x6RLhg+YYQpUFgegxCKf1HB
	ID+byw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbuqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b8eb2422e2so795061a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345489; x=1797950289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=dhimRZZ6XB4V59h8F729WMlWWBOImF9mE1DhBChz3S+BVlCbvaEb+C++XzR2Aq/TMI
         qcklQ8Lr/iBHIqoCwRA5N9/AFiggeyT9skY37yOBjLlGNphktDs+5GLMQxALY+OkWu8h
         nLzN1d74X9lL1BPka9a9BIo74ZbstJZTuyAIC1cyLogmIqQphllThSuIPfh1+EJnNLQj
         FZpza4sMThLg4s+L8vnrkCg6xFeCaY1gr3+6CJBzY6GHrPZa5q16ZfUT24xNTTYhd4ij
         6AvsWlbxdykhR0oj/VpB7r4dj098RK7psguZnImHBoEyWXEO0gTAAqxHBqNsJtgAtpta
         IAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345489; x=1797950289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=ZoaXPSIg9NW6OyW1jPQpMOZlE+eVapJcsXLuq9R4QiHowrc9kNYEWOWx3YKsRSgRJF
         gbRhCoTgRx/czG3vHA8/30Zhw8fqNTQw2bqgDj2pxmZVpBsA1XhJgSFEZvHEnUf7rKKB
         ngAjIXtPO82XLmiZmyGzFtgUqqkW5g3B1ws+1sIICiAmrCmypewRqj+1XfVB+H5GMqlp
         RYX5TalPFauTg+H8Jxg9CxevV6BuwRVHc8XpT0dv/u7bHKpjT2BlQQGfZ/purbxAbvSK
         M+hx8B2Q79MP7W8rA4quhV9mbyA7MC7mjqXh+zw3H65a3Zct72eX4GAqxa0jb5GZWDhV
         FSbQ==
X-Forwarded-Encrypted: i=1; AL+hErH254SlMfl8E4F9q0QRwHd4h5/lFH1xthNo0kaAYk+RjJ6zjAOXh9KUNLFLmp3CIYshP5flV+EfhYVM/4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+sBvaH8WD6ltO7n+sdeAc0mnlXjd5U1FDrkS0I0GIUowPvCm6
	KzsWUeFaFh9w1oI6sE62zujBQj15IV9GpN5U9mKVj81vSeN6HgT5u+L3eMKlwre+qYzrNaH38sE
	sDE0kUYwrt2n771Ei9JFmVggCOP8BS5wCVBZ03lFqKltYY5fJeM2cmacjaQXXwztzVXk=
X-Gm-Gg: AZFdTZevVJh2bqu4DYg22evEriGFrfXMDrZtGgiTPbSJMjZFgxkNZ55WCk+JXsWsc4e
	cdax7YWi8lyKDdBVGhyKQjiLyMDj6UpRwz51B96fO+JuMmpdGPzTWcKYSH5PT7Orrrl+v7Qkbr8
	jQYG6IXq1DnpDDMzHKTaD399JVFkwlxmQdqGtMZtxaMsCDozrjHruVbPdUACDCRUSl3xNWmFpAo
	MIo0ZCqjceQqSnWL0j6FVGIjOSWpZ4E3Wmese8JhvIRz3mcOzmUtmhPeCJ75iA04M7hWpniH1wI
	wbxEulgavjxsQMLdQZdIwU7wCFKLHXWSBkXxKibaW/QF9+I+wKvPze+ZrkovV+pkrEBex7rL5xH
	QqF1jJE1wVGOqKfPs5hxAcKv4q4PDDpLEk4XHtXMyqrQVjNdb/MTTEsd9GdmHTVxqx9nf1UoDog
	7wAUbv/P7721CSjg==
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873770a91.32.1797345489473;
        Tue, 15 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b8e9fef2e1mr7873738a91.32.1797345488994;
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:08 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:49 +0530
Subject: [PATCH v8 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261215-pm8010_i2c_support-v8-1-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vzzEtWm2K1J/1VYTlW69rkmItQXpXD09BCT0TRgjzvl2JZbPyr75oUZuyYdCi/EwyKiAXbpfe
 Cd990wpHwI0BCoOCAkzFflxeXBOgd4/ErXOTFq9sZ4pCl1dkQA2jwz3
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX7vtd0Sq0Li0d
 5vcW3M1IymhJPYct7BY7zUsgZm+5JcG1zv007KWnHvb9dZYNo8DgHAFY4JRg7OaoeNyDeiezDIF
 hRBd4Al197LcdVRlQwuNnd1uXip56KU=
X-Proofpoint-GUID: BDGLo2VELkvvaMjmZmeThyvnsbSqv23V
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150d2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: BDGLo2VELkvvaMjmZmeThyvnsbSqv23V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXyNH1qlT/OyP9
 oZWbNIdA2X8iFOH8h4kL+AbUtDLcbhNSW5FKwNTvK+EbIsFymIZv+GOfb4uvj1KQa7Tqajyb9zt
 6u0VlctFUxvtRi8eYBlhiXoFKZvskZCFqtp3tMOjIPjae3WD547Gz7x2bD8i7ANUhEInIQLOeFO
 ksPu9wmaRx/d9P8KiUPwTw2vMKPhcx30FyrdNVS2xQZkMaC+Cf2iS1rc3GdS+AHgXg/ZhdEOgyu
 HXKAaq1BrDF7MBPb8Qrx+n54xVmQ82m0ljvH+HaXqbW75yOK7P7vYfskrOE2Sq6jZZih5EvQMgr
 EGf1My3Vk+QdUT9bjRsg4s1LF5DYfRwSzOaG5FDFjtlN4YdFq3r2zaJzthbX+4OqPbfyVBusyT4
 OGpbljwRD4hNhYogjf/zmYgllsA+w1Y85J+9me0RPo4AfWf9USWwqd14AcNCKhX70GB01anCd3Y
 +DICqOC9oCaXj2v23bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

