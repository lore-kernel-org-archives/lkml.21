Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407409;
	b=jUXpDrxMGkpY24KBkhQ5eDnsZrwOjhizHqB3GIGaYxSGVY5jfYyrkfYFGhx1JVneWH2S
	 v4Z1lBYiPcZE6tiZeY/hT+r3Qh1idfsh7q0tANjDOyMzLYQmDxaQQcYNrSh9VrLpLv/ml
	 4zJ7TJvphlYckIRFHbSYScf7BGncKBzDTUtZmcYA7TaPkvaibyR07P6GmGO8dQwizK5c9
	 zdMOnY9i/mBGZ27e4xKQLXUTa/VNUdOpxmu5HOjgeI4Bz4guw8SkUVvcBMjqAdnontuk/
	 xglmGDWYeUGBLb+esrTUwQi4vrH+fvUGsiUuzh9Tnl51UR/ZFBnSyb/tyuIki4RFu5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
	b=Vm20pPVYX0bO57lZ3nAHoYX7Div7cLkIhnWssrQox1XcoNzX47AlyoU8wwftSufXTdlA
	 x82RdxxofH0BhOBKfCKO/31SnO6VZMt6aVwKAliLm+Q1rTDC7NQfycp1uVmAU3d5i1VzS
	 0XKK6JjscM+yPPNhFIraRkCbSmKglk/lhlpi4RGXqlXOKAHXSx6LU1icHy4chc7dLg56n
	 svbOvkLH8ivSz0rOQ61nVSdKm+Ku4+6Zhw2W+WEsaBVYbLSpygXWnSVSjpje5FbEK+SFS
	 l9eAsKLMLk/kClRYtP+bhNLILHf/+49iEgCG61pterXm2nkUSCav4S7ICHxC1Rp7xng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B/VHa14l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE73606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B/VHa14l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7jJRR115235
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=; b=B/VHa14lNDZFyL/Z
	+o1R8WFn1jqp2phfZVTXGLtCTHk40rAerfl7raOtGZoV8p2iVyHIEUVELwQe+ZuL
	VeOSeTH2aA1MgrsAillI5/5P9aybvflYgYp6zFUUbU1puCfS/ok8/3NzA3yoHnOl
	zz7lTATyF8PNjDOcGE1TcSvQj2TXjDQIxUTUEP6wJIafGztP60bWM9HMCR+8Vwgf
	9zNlHdlBKX0iMXNhPRMpHZrDrx4I1MeR8lR6/UTsbC8EZqei8HfDH7Le+fRuMuOP
	XrOM/HR1AJHEmwC78SaOl6oC8XnOrhYdVdAEaUuZd/sl4NdWvdY5rw13RHzNyv9U
	euRiFQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjgth-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso38907a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407407; x=1798012207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=ESGw1XZSooA7JxR1b3+FeSQu05WwlA8fjcJjASXCiij6bWB6A84RsPOEB3RvnrNmjh
         MMJBiEcIGIpW6rVU+UTicAt/chy8asTNEo9r7kR/83CWoirDLZLWr5zI7ZCVnSlswu4U
         dfl+dD3nuqVxxNUjjF9BQBHEBsp7K32JMC6J6djZYau6gKWoEs7S4nempdSg3lIPcC8d
         kjaVYH9zgcq2yOVjuxLwbuOFk45ThixMOLnGO3yqcYHWuz4vxJoKyqLp81n98c6CH4lJ
         TRkhlskCYh0/VvzT6WpUXSKTpC6BLGX2lL4l2zC68vYmobd9gLdOBDEMDPYz4LnjpylR
         Qvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407407; x=1798012207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=yRg88+tKBL7REuiwGL9jx5GOnkj7QeOCQgS6ceWx9B4YWKxxpm4Xk7f6ZtLh+DE2C4
         1deDSL1YZVE0ZyfhaaljTE/s9sqB9ER+IzvrlIm8COuT9Rp574TpYs6hdhJTvCfj/6JP
         zG9qrJaIxjLI5xCEZq6ebROhwF2eByVK6yOq/aX1KRcZNggMiGGs+3sqg9s+9iNEg2XC
         3Itpz7TviicN9LQUaW2KvuHOQewXxxBCraKSTNRy1e+YvzlVejy3fE9Ma1MZib1gSjUY
         GAv0vff8Htpu4fSRDU2fvexygwlZ7k0WeLc1FXyX+Brw27mDfNv7IM/k/fHY4gPsJCri
         RLiw==
X-Forwarded-Encrypted: i=1; AL+hErG8NqeKNPnxD3VVcUaLBbKlOmgeIKsDsoHp/FmvX1EQfS+YV52cUaPRlhCJHK5Wm7Jou6EH+mVUWdwS/lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgE0MNFGp98YRirGkTdB/PpdZodr3yOBrgYYd5hJ27pc/yfeER
	0ovvmoWtpQaWt7pkcCD4rvjnZlQY0psWcE1NMVQqqUA4fIRV2ios25ZQt19q/oDcKfah+vVSlgo
	9MZ9OPNwLztYI96nDZkJoYmRHbMmZxmL9v3RSYbWRJzzvu2+NiKaYFNqx9spHTRjBSfI=
X-Gm-Gg: AZFdTZdSHUMoy2DaaPbCsP6fslcl/dOpAuH21uiAU0rLQAx2wQISuQxMxeRHnu0Xi1v
	1MmBFpyAGLI6JHosRnSCfv9nNVVinQSM3ncrb4X99gZq4KmaXTnjfouUzRnkjrAk4fvJHNMWDg2
	5h74K5u22fBkLXhN1JOY418gsxYox8r6rdSCqU4VbF6KgZB+lBfmv6JaVm+/KMbkHyhvg8dBMx3
	ULWEOs9SfVclb+bWOTXYR/jukKkEyb/Zkr2TSzP001gzAh6pf9oOI4L2LqmiNHgM1OGD8/9TyVn
	d6sqRlQUpOonUbK1alyT7UfRZ7CN8K+/2DKR0EyZ1WXC1w3iFX21+QbQxgalrxmglcuhkpUSh0P
	sdu6NdwI+2PzDnW0nrZ8GMSNRB/bZW9gAB6R02rNeQuJuiWEO2Zxr+eiultQaRTGx+4N3a6ll2M
	JjFhFkCTYfkLqAIZ5UMpP6Xuik+e3IWTB/wZHa8jp2wvoEpArL9fqqiHPpcGe1xiQYgttHtzLRy
	4YFPg==
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773876a91.6.1797407406412;
        Tue, 15 Dec 2026 23:50:06 -0800 (PST)
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773830a91.6.1797407405917;
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] dt-bindings: arm: qcom-soc: Allow SA7xxx SoC compatibles
Date: Wed, 16 Dec 2026 13:19:48 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-1-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXxQ1mqpTtEUTg
 DGFRxz1P/wRwBaP9OFpaAqfkZVX8g5lU0Y9VNtZE/sWEsJ6wk15nRjC5y9pWF8qIcjoW786P7Ct
 tSJNM/1gJkE2tBHdRxMevJIJg1AHxyQ=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2242af cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=OiKXe7W3Sk4siJuWcZIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: W90ygfzWuNka_jyPhEVJ6JVqBr9EiqNK
X-Proofpoint-GUID: W90ygfzWuNka_jyPhEVJ6JVqBr9EiqNK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/nmJfdDtcPOw
 jzGGzR+WIJsJRTwb2+yOffVZRuZ2SiPyx39hkjZnroa07uQKk++vfjAs2NWY2zQxmlSGnjRt0da
 K6WriBB8c5FX9BuRZH7e3SqjE7wIdfjY4610LaDMpDKrZjI57/FNhmf1U4izq+MUnqZO39MNcCb
 hmU/lTQIm0o+g6rMO7QmMxWvhmfM+TL1RnLT/m44M7Be1jb3x8+q+sBmZrJlK2P0kgHQ0KKyFQj
 IdcaGccAYU24q7k0ipC58YJnR30IVgVsgVTWGS4vdcZArb+8BNuLsxh6IKXpnyGecEe9tdRt53N
 LKRlWtrpc7wltYOm2gmWpRtbqnYHRlRvhybzYIARURFytEByXqNxpEheVsIndApPqZbBOmIiEbI
 G+6m+1Bsk8UTRZmb7BCvZPHZHrSErlam2rxfP70otTD29QanEyOxfLEKLicibdozfdU+ihMOQy4
 mvjzkDdt/lYQAz++gow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

The preferred naming pattern for SA/SC SoC component compatibles with a
letter suffix only covers 8xxx parts. Add a pattern for SA7xxx parts,
such as SA7255P.

Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..797b040bb4ff 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -41,6 +41,7 @@ properties:
         # Preferred naming style for compatibles of SoC components:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
+        - pattern: "^qcom,sa7[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
 

-- 
2.34.1

