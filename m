Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083149;
	b=Z5E98u5jPR8BYAXwzBL+fdoQfA9ppwYAPHWNj0w2BvfOsbmCsDvc5M+ZE6MNUAcqibVh
	 cklX9VMA0eITlrAjrlcaDtrbltmjSRuKQLtwBWEi0O3eKy1Ty6mm+6lzhXUIpoKaciWMl
	 +RJOkQBTPvICx+DYC9BTpmrAAyyY1f8wCnAIy42IzmyEmcFGwAtAlyJk6C0QPzxiOza7F
	 sQ7clkpyn6L4VqyBYjp5bZBdp3MPEznSKxm/dSGdAgur6gwDTAcmAhZkes1pjSzdEIC0w
	 0sD2M6pNZxGz7OJOJCQdvkofB0lmQc1CFpGSn342oNtrWQpj2QHvj9Fx3oY228APq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
	b=b7AB370cutyLDfTCiEMhaiT4Vs9XjHtTWIOjc53rqRXm9r1VNHP2rpzg2Z8YsaT0j/TK
	 P/gMzs5Ixx5m8v76GKi0A/U/ePYg6BVsKO+KH6jLxwu4jnoTn/u6eC6TW0p+J7sjKbxA7
	 2VNGJMm+y5e/lbUS4s2ZsE1r4VNcQq0sJT+JkxKFgNBc0DG2YMRR8V/g8YZmNT+Q8fW47
	 jgECERkxccFr0DqTAK/yWWaaP/PG9iS5xEYDMZBYuGwouAfSydG0XYet8b5tOiAEzoFro
	 M6qxcF0ZW38YvtpQZIxKOfDqCK0SjWyWqp28aDHXarlGftR8MhZdbX+KvA5WGs7FCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B27606A680
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B27606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1a8FV009319
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=; b=edM0prFpb7mzRKm0
	0Vd/7wlSmCJgY5P2svdijil7OsFLsmd3R1KP2rFvjjy+OR867aeemUFamRVX8kMk
	8RszrJ2MCVpG8kxuDlQHGCA4DOIFKEYqL4u7LD7sSpPDcI5j/1G6zyBA1bHJF61n
	SUIp+o1fZzSDBZDkGm95c5dxlSZJk4ujb7elcfKlO0FR8Ms2SkW11u4N7lqOVTcY
	Oguhu5LhRh/JlAFNvGtK/Y/UtkVnBXjoSXqfLjmFl8TTLu6pmE9Ln/djRz+AjlvT
	glHxauoxnK4pi+6mxLX41NJ2Ic88G1D6W7CLjY63yOx2H5B9wvIZZuZBS9+tnwlO
	bpMLPQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmams432-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso565932585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083147; x=1798687947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=LecyRCZqV0qPPfg2q3G7uRZP+cVvUN4uPX7426Or0Khz1eYq2KfAHbwBn8HcN3b88R
         rLdpmdTqng/dZdhabDKdVuZw+lHfg8Ca4w8rcarLaBXWtIwnS4d/p2cv5L8n7n/WiUrS
         5kDP8O1MPeczFV2rS5cHb5tm3sfgNXfUZIBJuKZnlG6G7eVMX3WPGBBo8arp3XPjhncb
         o/+Udxt/fITAM37vROEa9QDj9pf1gABhACTcHP6+Zh6IpyPNcIhFebuZ4ZD25i15/+ew
         /kSUOV1b6NKz2eRejwn4hTAku080XXve23FlMRkgA+nY9vyo1QkrM6FWixwjyxtyn8sN
         4jGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083147; x=1798687947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=A8Z5FQs8Xg1w3wN/VGnt8FLHwC8HUAMsWnG0vaD9tCFCuqJPtQL48QK6HyHBc5q9GN
         8v7F01vEWoCVGiBvAz80GrrKQeRm8IXB915H90jeEXq5ftOymwpv34DCu6IJsXW4x1kP
         bR2Ep7zsO1+jfv/9kvbQBiP1rSuZ8+uCey7zNu05fqWIcC3htsw6SIky0m77ttkZE00h
         OmIM+By3lwmKo+Nv37G11OivZZdqt5ulfXuA6ORS/f9XOzTldJZjiRjJEzlZJ5OjB96+
         0o6dy6rxtLVY1hvx9Z1hIpTfTERD7Sk6w8uupLmUji1TfMQQOytylgPh184nYpp0cSeo
         RPAQ==
X-Forwarded-Encrypted: i=1; AL+hErFPqwTNp6nl1uvUosUXABrOgoea8LBQyAZ7P0kEeWGdbEzhAjI3YUGHyF3/1bZ2g9lhbMNmF2gslULhQQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/mhSqahGIX+zdcrrLx7cucvbAFBl5M9Bx8dgQ5G15IZeDuSZU
	3T19psQWbELdyWo5gUhMU0SV6QmpE3BjR8WU7FNKD6uXXBiLP793V1CN8ZIkTAn28RAAD6CqW/2
	wSxzAl8fQqLR8tKqPlTY0A1NAHSClN0KQ1UuGtnpj4JoVGteSFuuYIznFpyGBCdoBXWA=
X-Gm-Gg: AZFdTZfRyCH12pQ+SqIMGlLLqUScdYfUV4lp+ueSj5/Cc6iLiZ7udAbGy8WoW4sVHAC
	q5vosF2tqth0Q3nQb40AH+BGdl1OMPNW/RojGZlq9M3rfJmVlTAmdxP4ftXR8xCsMh76de/Z60s
	braFDKJmRfd+nrhMdZ81rBYes2yKyn/XpR1KGTGPKVJ8HXPn49EVUt8AzJZ+vPbZloBjBZvCTeU
	SMSKH7xHjgiWX6isZ1pu5sgp04vqh7cZBNnmNDOYaDpKiTik0YJa5rCHz/P/ybQKvJAHzcz7EcR
	+MlNU9hPYKchTeX37EypojVU2mIgzCPINdWurULmNF+zfnMutf9JexhzXLhlK3tA6FBEQmJRk5H
	bvQ/61pWgp1QL9aP00KH6lJOj9Qh6AsTg3E4WWNEJkBiU0OwZZdzt6yUuVXbqauuffa+l3LVEd/
	xgGXZrKwvNrDT0gGQkhFeUDRBak6DMopE6XYefGE2+zUuymxYHjaWFVUVx5tJzyoDrnmZ7evGO
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443644285a.63.1798083147081;
        Wed, 23 Dec 2026 19:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443642385a.63.1798083146633;
        Wed, 23 Dec 2026 19:32:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 05:32:19 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: qcs8550-rb5gen2: drop the second
 PMR735D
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
Message-Id: <20261224-rb5gen2-absent-pmics-v1-1-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=952;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tIvKwma+wRsJh6Y3PgfEizefjASb8jNzgHAavpx+/qQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLJJGTd/ihMoPjHEOMAiU6imOk5PHtHZ0eCNSX
 bgoXMuIg/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayySRgAKCRCLPIo+Aiko
 1cstB/9T90DIn79stsJb/Z8z2C9vu92iyIrjkkdLZ2ISdI3088Y4hXM/v0iJeezmDPhILgg9RaY
 HlEfwmrVr2KiTEH+6laONoNMzTOz+DvpEO8lEhWQnjuUC7MWeQKriiwzuYfbn9bgzQu5MEZZSO8
 3cjyE7MRiSWvupzwgn533LyCokhUyyLAKoRrreeTz7V0Szqesp935b25WKLBGxClGubw3j9bbdV
 7YBQDC5j56hmTZ0gVbv+TZxnYoFUD6k0U50op2IyWeKfM2hz83eOMWowNvNr9VTuhFgV/0v2AiA
 L3qVJFBfudrDZ3lHiBGyxgDx1Vj/3elRA2D67ifvYr0BM1Ow
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX8PZY8ZUPsRG4
 dVIHE83JyHRNB7MOgeoTUqTp0/lEOGBPaPNYOTf1ybmHFyEFVqG7dSepjFGKVZ/Pyry9mNZUgK9
 gO/ljz8jEIHiDnIDWCQwIHET8+7Dg9A=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2c924b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZSQtjwXpMXXlUVmjzNQA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: dF02upwMqVWKVmIY8ho_d1hIxStCZjR7
X-Proofpoint-ORIG-GUID: dF02upwMqVWKVmIY8ho_d1hIxStCZjR7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfXzx3ny/U07ILn
 mBDR31svvPwYa1KaG2JuuMV0YWlgIt4qvFPtkshFaIMXRYRNB56pYCv7XyjqcIDYeufnCSmtdiG
 Nr4T28c6VrkhVbIXbvOuyy3iuBG/ilLHtfdfTiDYDzLaEe6t+PrS16H76ic8GgtMSyPy1ZBlS8E
 Z+qaCaC/ikBPuHOjherKVGMVnPalWmQL+EQ89Xm7/AaKHe2o9XRmOlDea3CXk+SSc1Uf88D+yrW
 iiGWodxaxWfvlGjo8rB56avOK3COvrDTf7c4WGBNfrOUdxJ+78xs6A7+3PvjbgbSXIXq/jduINC
 1qEnAfMnAMEvn7FViUcpQMalmcgY8I6p/zdADBTjun0wYkdDk3YgbrPQVe1nxZj/nAi0y4XB0Jp
 M4OQr7U6n1gRV1krFi7xV1P9aGmm30W1EnPhLkvCl1UZPlA1wzKB1XAbb5XV94GkP4V9SsG5af+
 6SNhA5uZ/4kqk6hax+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

The RB5 Gen 2 has no PMR735D at SPMI SID 0xb: every SPMI transaction to
it fails, the arbiter warns at boot, and pmic@b and its GPIO and
temperature alarm don't probe.

Drop the include of the second PMR735D.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..336ec6eaf97d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -17,7 +17,6 @@
 #include "pm8550vs.dtsi"
 #include "pmk8550.dtsi"
 #include "pmr735d_a.dtsi"
-#include "pmr735d_b.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. QCS8550 RB5Gen2";

-- 
2.47.3

