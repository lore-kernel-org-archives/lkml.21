Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048384;
	b=HiuGG4vQ5FK1agWHxNnfWKYnWc5KiZovEocVq9qHvwrW/IR8QC9ehps61C7NNApRPYJf
	 wFhxjUAsE383kjhtA9eWAr8uQIAw92B673MDeoODvVYCyzo+XcxfDMJWWl56g8WMzD6Uc
	 gpKZcZ9Tu9mF7aWUZoiCdafJvRa9Jj8bbVvRDleoBf298bsRnluuw/sTP/oBM+OBoFt1q
	 kUX9TrsbO4OB4oO8dPxuL9PUFCU2G3FPjlSgiIfSm0EiDjRpm0jZ8nQPauPQfXov1Y3wt
	 alhrmemjxtWJlGeEasnyGCvAu5UF0LAZaZpd85UmSJGSaBpyki/RYg3eY1Czxx1gPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=ovtM8HrxAtoawr3l67fU0AABvm7atFGsKy0+iBPJoERJm/y7iSCd8v5BiBsTW52Ani/f
	 UkbxruVcyE+W9w7yThsK/AXskXpd0ND2rMdXp3SjBeOMVcI0nagZ58ojqkdCzvcxQbTsu
	 m7L26MOeSdiIWz2I2g+BMB3NEdWSePx6Prkpf9VldQ4gWSgMR4BGGajtpSoU0zbHX1V/N
	 1BKwSBefXAFuqUgtLGVd1hjeEtzjn628gxvhc9KHBrNUhyRw9cIrC6VPUblajm++jnV+n
	 kpTR29zRfLfCWumqROmkYRTWcXgRYOF4Au6eTMlfoocytD2Dp2Jczw5bRQzA8EPVyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kp/qrnTN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq10mMkL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286CA606A686
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286CA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kp/qrnTN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq10mMkL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CBM1056827
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=Kp/qrnTNbTOtYpCdF7aPyuzXtu7
	6329uPJwxpDOsDtA3GzKCBq91Hz3kKEayUp9Yj4TUgp15ST1IbWOdN8+iYRCJ3PS
	GyQF5k2nzf+Qq6U3MSys7oPvHdpAJvxR3c2H4tacKPrQGUowOkbJiNqJ0C4wnmCB
	m588wNiIW1kckPPALfzVxeB1SQDeRYXOQimNg94rvaDR5KLBDbwrUCVvYMYmbgAf
	UNo11n6slIeOLPsnTtDJVHntP+nQr9UIW2ei8L0AnSdgYIBc1IaNgV2tKpKLy/GV
	2bxAuH6UhJlaRDp73acnxlbUsYsWmjR4HkpogMaDtu3d1fqUaHX+ED8a0/A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhn9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so15362453eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796048383; x=1796653183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=Aq10mMkLoxajtOtPjP/6Gb+9mSlCZukdeC2hwqf/zwh25H9WTQNCo1S9BNYosA/sjQ
         Pf8llPeeYq6Z2gcjwoLwwZxS1MBBISfrJyS+wiDoO/hAnhZ+pzs33aVIl0lLHfvsy33O
         TtIk3EW/q6/4uRlvThF2DJroTCx23qg+3vL/a2FHHMwOepPpSkDnFKPlCrVD+zNXakzP
         gjz5FzfSwpHBssk84/lp8ygEc5yJieXSpvec2GNOkGbdp4+FXHo/gE6Sax5bzqM/Z6qW
         zTnQ9Wh3x0ABV2l9fP3GLjXYFmUldqanBbf/zSdnCw58M/qG6lE1Z/vcvWIllKgT+hJo
         r74Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048383; x=1796653183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=xkK9Q8yMfDAUHbZcM4qPqaxSH0UPSaWu3olEWRq3G8O6h4p60bBu+sPZVkfzoCRBi7
         1immmvboWI3oEKH9jLaKd3rk5l3NNvM1ZGQ1Gtctrw4uzgG9B4KAleJ6k72Qry1hlXf5
         qb9J3F+sHb0x8LdmGDuzXWWdLylRGeraQP3/CORqmT3buVat25EdBYgsUprsCkgztRdk
         dGBxXYvqjrLzoUJj7h7Ir74C8Tcej7HupT1Z/isD+ZVpxc7MOjogZVjmo/omSzNhocf1
         D+glNf5vun/ryqdY/1FO7WRXL9S88RDTszrQdkRlcXq9Wismx8OQ53XpYv76HvPbKeem
         JvKA==
X-Forwarded-Encrypted: i=1; AL+hErHu6KjKhcl3kOZR9NGJg+1wSZ2EPp/CqmiaQ4+0p8v2MpbsetkiqYinheboP1Yh9RdXN2HPT+wphDiumdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oyvbG8Pv2v8eaEUF1xJbmcKUcsysAQCsrclW3xOooHnkgEDiB
	VRjDnLVOEwN+eWYp9da6BNnrjhhE+HyQR3kxWS+Z9i4sZ9RijtDdmaoVX+zCl2W6I/fUiHNSnB2
	rvEl7l+aX/ewDUmUYr0mtP86RYfZl9vhC2yMXfLXHUgb2RaAfp1GZk3O3Uv+dCbs/IDg=
X-Gm-Gg: AZFdTZfUi7qiQzIF2F3gsQIvHgk00pos4tEJkHB6xBCKa3ypKWdAs6aLe5ULk7+eOrl
	DdLtWqoQgei8bse76KcPOoT1ZxqZihnySlzUlSanW2wi+p2q5tBKM2M40tzSKIq35lA8JwtmEDB
	5+zVpsmu7AwhXUz1cZ5Xat6KDn002okpR5dfxKL968P9pU1N09Wihx1Oh+Q8Pa+H1z0TMKrENT2
	FPvk/SVUrPWYoWx/f6yNaO4llVD8LQTytVmtr/h0EWWFCcbDYu5YMM12D/RZa85+HXKvfD8Jg1q
	ooiuO9C83p7a4r0gYmKxpe785/eftCf2jOG64oBdUUdemtMDfpejtN9fF0W4+DSAoOI6wbCWi0S
	l22JEujbKGQ7Hx5Hmol9Z8wytZNeOrgAd0wlN8zyIUJ3GjzhKTao/Is5xaUHzdZGeoSHmogIqC8
	lCeEV6wsAtOBARY2x9/LD/RxXGs8rzebaR
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr36176051eec.38.1796048382550;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr36176007eec.38.1796048381657;
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100235157eec.23.2026.11.30.06.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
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
Subject: [PATCH RFC v4 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Mon, 30 Nov 2026 22:19:15 +0800
Message-ID: <20261130141919.105669-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX3wjTmVT5rKsX
 F1xm5J3SG/dqddPy6SXwyj53xHHBc87kLJSMwFKrQeILjTZiwPUDSPtQbnF2VLmfwCtMF9VY0Y7
 2lBf8piw7NhEDzUgJ1Mhj8o1wIsSI3WnvW3N+O/ZL7yeSTYez9YqjNhzLjlpXMUFNfPg/2s1+D4
 hBM5NXpc1N78FUF2kuYAAc20NEMYS1rTzbl2HQqWil4s6gw9BG875RRkSsa93BCENSIqv84anXn
 0OfFNnJkix4sxiWDTUYL0rYIiohbuYZ8lDMn2qcDSqk+ujyH1hI+znolfGOyO6yDjgij0RtTXsB
 fkaLh0J7I8qECN95XthGeG6Df4h+I8cW5zOxUzuHKIbkEwvptJqv8j7NReIxIetUeI7jdqZkFOh
 BoCkAqLyetYkPYb/5wRePrQhRJpA0opl7ziL0DI7AXtPN+8KYVzBmUsNUqwQpOD+9K/gQt/Ab+r
 li4IQxijb5ZsPFKD6zA==
X-Proofpoint-ORIG-GUID: -f54fyiefGAXs1DNaTmcI9IcmOR6HE1f
X-Proofpoint-GUID: -f54fyiefGAXs1DNaTmcI9IcmOR6HE1f
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d85ff cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX1iEcJI/D6X4z
 cEhZw0b5Zgy19m0i/bY8HURDGxvO93eSi8VVQkNjJ/q4iYIEC1FDVVBNnXyRRfWG165sxbitY+O
 xIrPxY4hP4VJv5qaChGVuLrxpExbTM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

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

