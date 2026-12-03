Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314925;
	b=CdBjReW1/Y6FdX9d1scvoK5AyoN7ZjPW7lUtb5sDWyRsibOxYMxIA8mEu/qepEgcInqe
	 z33AFtqY8xgGX7GUhtXCPv1PEp4+kyZZQKEbE8+8vG3GXFSFY41e3/Z9u8tJumUzWNvEY
	 mQ7LDczAuTW3cT6aJ+JhBXz3aB9GBHMbL7o4zVc8Qj2Tx4UcVZK6aliVfr7Rv2YuSZR8X
	 YgDJOh5UiUKn7pGdqzrkc4aF37Sf3/3IO1PdGsDYVjlhi2w34NTBgw6jEaWzxCf0UOG35
	 rsw47MUcXYbmfXSKV7p95rlF6C2TZKbZMedXJcq1ltoS74i6JLxr3kaKuzYHnSAehsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
	b=KxBKkOGh3moEVyu+RLzRYGKMljBQJtW7XIz5aQ0ZAroLnAbmRrzk9jR2ikZ96j7Fpnq1
	 TKqDnrMD7FOkgtld1AtOGlD8onJt6ebQlkoMk/V9yj2IQitVr94qAcyZ7amKOb18DEmSF
	 wsKRlP65lWSjVaBxDoKFzJ5miN9hKS4kzonmT+YFfj/rhZEDCOypp1ksJwakb2vQkY5s7
	 b6DekHsH7c8sm86NVSQqbRCoGl8btUeyQPDXI7NMmu2N1o/IzloE9uP1V3cBpveNa3Ujf
	 ZJmtRbpfGingW0vAuicUzaihxSaARXdJ8cqwYBhWIJaoIoNio8fCw3ZSxWINcmhwshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C45606A686
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C45606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmaqV264822
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=; b=gynpSEJ6e6cV0v39
	XqH+70bc1daAahJrk/D1dsg6uENdv64Ty20K1x+I6vpQ7iG92xa0Qv5K/W1GaJvj
	fdB6GzaDmWuxyxC1QlA02tMlmN4PA8b4sdMgXKZUHSzfsg9F/KJxducHeOnGbIv6
	THEyqzNIfkJCniGB0QAdmEfCqllG3Wzukc0/0S4lfrNRlBvaoaxjw9p9aNoDdVpn
	YMeqH9+ay7gqzZSPf2D1nk/EHOJm4/BpDqXQnniNXCf6DmRz5wOgTFjvwretcAlm
	n264tCL98Myrmm3ai4TYz7L/1MKiUHawipV7GUPMkv1Rt5osUYGrsnLdxuuT/as9
	VlQlIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5st5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:22:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so6728b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314921; x=1796919721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=Il8PK0v+v5nKVlUas0jfB8rj+a+FqxgJxS49G+n/9iDdcnJARQgFEIjrjg6oKG1vR3
         xFnV7VOxxQwpqNyTh6w9oo3htk+/+70Ipw/dTm7/vcw8WvCaJ0c5cmJAIoCqmx2/Vbi0
         xBuJU9c7dhW7uHQ/uM/MW2ttiDt0+n5uY9YdY4yvGOWKiP4pkpam1qT3d/mhLcl1QMw3
         vux5ZtairszoLTagWzyQqQkERkPsC7mtVlev21KRULj8zRtCHoPcK8nEqehfo8qUK0nJ
         pZdvLoW2J4UYRLKT+9To1v8CtOsIWXblT7BzOPnpWMKFL7ZWgZYMFfdf9JeWbdoeRD5h
         dmaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314921; x=1796919721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=oLJP0+mbvvbzLoMlWaZ0DNS/2tXdBXRK2dWsexZ+XXFAToXl4FXOKBF/W/eCToI6X4
         WZfB1aLbxpj+gBWsywsB368jirlvQGNPeOk1IztEGv3FA+4MK6DVZjCh/W/iJuijW6y0
         1fwkVD2atAGMukS7/vbjCj1a6StF1jQP55LQWh/rTRcMKD4EqvXqwc3DMRJj4ZydzXm0
         dlOWm+MAOSMTMBvH5SSK1RoqVGg5C9cnkwyKJc5IVu246mi7vB9jsZvK8EoA0TrFZJ1U
         s97SfoJ92OO4iIfNCZUsLJyt0HnhwMpn16hN9bDrh8bFMNre/3o0K1+j3ctUohCHwXjC
         KBxQ==
X-Forwarded-Encrypted: i=1; AL+hErE1CYhiK/6B5cFIKI9goae9uHEG5foUzCN0CPBdKLkrnDTxFKQPjEveq7x1c0aZQ5LCe7B/8s3iLc9UMvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z85DD68IWtzp795iylOjxNuSvxRDTAMBstOm7QgiN6CY4gSWxOJ
	L5VXi4AmPPleFK8Tp2GT6BM6z06s7XzC0fUUtxUP4duzhIeEx6Vxk8gW1tr/TyBn7rbxDpjhxAX
	l91ZyhCRkRqvSANX/y0vRaEOOl/teTecbbEnxzieO1kaMQ0Rmsjzzat4IrhtKocz2hHs=
X-Gm-Gg: AZFdTZcHy1cJQ2rWvhJbkCea/oofI0mgDweiYN4jwzga5wfJpZt6oFe/TkwfPSs01zY
	mYMYx9WqrahLeFy65JFxP3ueDBsTsbXyJW0yeRS6eP7f4uxnKyitKRv7CD6bTw31LENcLcp2ogT
	X6f8RR9eqvQawhmnaq5mkmLqINeocHWavnKXoxUDHZ07oFebYYZLQfhvp7GB6VLlb9V4zs91DQD
	aJG9culXwjwhSL9nitFTugIkHhs8DG+eKq24VO5ZpI1eaFGOQsvDqhiF9uQ+UVZ10Vy0ti7aCLe
	U91DdftNKa1Hn5KDrLnpsEwGtKovUDpnUPr7KKmH+d+BmF59uXWfB6wQ2DgMuqNcXxt1RNyAk9V
	DHjmG8w43N8sNVpJ6IWZSSdsyZ8wYI7CIHQwlbxLsThwz2VudUM3Toeuf6xNMuRUDI+aLT0nP/T
	j3jeQ8
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783280637.74.1796314921254;
        Thu, 03 Dec 2026 08:22:01 -0800 (PST)
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783250637.74.1796314920701;
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:51:49 +0530
Subject: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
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
Message-Id: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
In-Reply-To: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=1819;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=edgsMakPbb2qQS1x83HbqTU6wDkcRqrToBAa+4dQ1xw=;
 b=b6nu2BHG7BrJTox9zCMgCfClxKwDN/NgNe6/wsSmIK5VVGcJ/qAu+IQuHTldtuvvqYzU/H0a3
 MBhB4siHt+FAORronTfZyrRvE/eCQEHZ59kF8xnqG2ZNeO76RMW8CAz
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: N0kj4EJZca9v6E0GRsu_smsffsgeF92p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXwEmRzcL9DPnJ
 rT2eHEpy+k2gSvWf+xvHflr5t/uCiEquInjgIFhM9i020bJur2n0MWB7+vslMdfbR//6GmrMi7y
 KjDzWmxSwY6Z7Jwn5lAXKo9I9ZSQ8X20Jp66GJXpZgnhQohLMc65N4RYwV2NFunDWrKAuNZfH/7
 shSNNhN2X8qdzlMB1t6HXleYko4aD2XswMq0Sh4Oa2PjOwFN2FWPop90urnTWLF6LAfPGWocqBn
 hU2/tL0w/LM2hBN7Et5iGIUZQmWm3X2lHvvApaaZEpT/7XmhemRqV45HK2X+E0kKt4vWlNaUamX
 FaPLwQtTzGzToj7qKFcvBwEMNSgCT+6YETfB7zlpJFqB3Y/PXp+jynAFUnTR2HgZ+YHTLLj2inP
 duq6mxj4JXsrK08YMIddm2UWRC/JbfTj4FJnIXHloKGJXhfg0fbwnXi+s28AasjR4i8ICDf4C8A
 obXnXxS2WkdKNgF3drQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX9AYlNOsVNQFH
 iMLMECHfNxLzH19nLh/GX2R4S8cOpganbYCZB8jVvz+JMFNn+c0CJKZfdBrs3DvknsBgBJjZmtW
 VSQvQ92Jec+7+PmvvxF/nXSVDMAIkwA=
X-Proofpoint-ORIG-GUID: N0kj4EJZca9v6E0GRsu_smsffsgeF92p
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b11972a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=butnsgrUGOw-u3YEFNkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030065

Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
The binding documented CSIPHY4 as port@3 because the initial driver data
reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.

Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
port@3 with port@2 for the third CSI2 PHY connection. The matching
Glymur driver data maps port@2 to hardware PHY id 4.

Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
--- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
@@ -109,7 +109,7 @@ properties:
       CSI input ports.
 
     patternProperties:
-      "^port@[0-3]$":
+      "^port@[0-2]$":
         $ref: /schemas/graph.yaml#/$defs/port-base
         unevaluatedProperties: false
 
@@ -288,8 +288,8 @@ examples:
                     };
                 };
 
-                port@3 {
-                    reg = <3>;
+                port@2 {
+                    reg = <2>;
                     camss_csiphy4_ep: endpoint {
                         data-lanes = <1 2 3 4>;
                         remote-endpoint = <&csiphy4_out>;

-- 
2.34.1

