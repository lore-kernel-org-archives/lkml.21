Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215841;
	b=cFlNEbSONReSPELVHFXpbOPflrX7VtVabVzZPT8QSa6bs+AtaA0h48IPanUlQlaCUmrz
	 +9SC5iQhKa22pRBSS5g6HBYnuUatkHNlftj5/tjq1PQf+e6LHNep50/+4VDLrWsxfKMy6
	 IPNxVCMOHO6Us41qEfS26/9hDeWTNZz5jUQ+MGmPeFTaiwfvUDj7M9iLgPAJFYvWixdkq
	 3Pi/mAD2d892+JPyO7UkSRTAtYi8o+PKPtvUMdvJIdI/z8JYJXJJOhPw5he+0nblnqICF
	 lSgS/TiYCiByqN6ENGIAOXY/D3bpKvhQZ3ykC2LAaG+hjM+ZXJoSfZqBV0RM83M97yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
	b=cS/dYc0v2Lu08pRBNLBYqQ+t4kejWrrtjrE5EUzDWcMYtBbbeeSn04Bw0znwLEMsMhVJ
	 JZoTNhpgmGWhd68rUxD2u49agZ5QbPwt+lCg8BF/mFZdctS7cXdtoudGrDqX/OdJ/yoyM
	 mclaWky1Gm/1x+KPUw+F1c4Gl2gvDIOCqw8XtCxtkTcDiJqZWTcx91tsNpprsLpxxjlD9
	 pdBkUjUK+d7OEhZPgZovdpQ/BiE9uQGHx5eYlCIJ1XNwYCdbTf0piC+oeRWtX23HLdxzL
	 5WUow5KPRgFG/SwzlZ14MYxCb59rkr2mjttfc26S9O1HuwuEe47HrsBtcQWVJdCKInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53999606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53999606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C5fte672432
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:50:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PR4L/5Qn8ea
	xaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=; b=Fu8Skx79PI5bokiviu+bqgVXuo1
	di2+eI5eRaRyq0fH+G/IMtoJOXQFp3dDGcxmPCLMPOTnTU4FaHUxcmNfCcQ1V8tG
	DszZ4gssOzMvMOe9ALtUazH8OtRisisYsjVzfCBeBzDuuDksAyJL23UbRhuOiO44
	yeu8KU4bVEmWEOOhJxVrIEdDlpgFj6o5lxvhdXVEO44PhxWrDN6Urs6vhY8/gG1x
	GwthMLPb5LCVdLsQJUmZKypzEqF+O54xhU4BUqA2a/kqiCn/tzOw6o/sdYuAzuOk
	ibSzM5aMfmwJCCYSGfidewTQWCZuE39nWPQZIn2fMElcr5mANwgwt8FuB5w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3m6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:50:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8aa185840bdso9750659b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215839; x=1796820639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=UTMy1mtGVEfPuGp1usx7P2YKr9E42iu6QtSgQ9T2Eg7DxkpKUdTdEsKI3LI1GHZvRp
         qkog24du6kbvMqOftX4rOnkgFcAgX1RJUfblp1mHOsyNQRIFX+PIJeHntEm5GRVlZmol
         Nhs5VNPdCOJAOyU/0J9oerrNnLx+5/LZ2WUSPMfjWDpYoHHXuPR+nHAvYVEgkzM8lR3v
         iQggaFOjFaMlfe3xrLVsZubK/q7ph+LDiGE+LaRdCFfE8keRFtQ0lFmoGDsz3Y2bDD/4
         dBpzuOtHhAKXfPlqKfXz8i1gCE8fcT4lNjbU1whIQuolHZRvXWIigk0/XGI7lmIRfXXL
         vPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215839; x=1796820639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=Mwu/I+6vqdlYju1BFyGkdAlNVEVol9WBYhGVi9QaJh7FkR9uHhZLGY5+MbKVmpUosc
         eTsxVC2PBu8IfchAIdi6rxGgFkOgbQImR/fh8KMOYRhwAMxXg8Kux/DWWb+R6j5t66zH
         7IAtKWWhN9/EMsyP4RoNdkgNzh8k1kuVHfBWRnCVoJmiYOmq0dHMMOKISMAZKC63MzhY
         V00Kl76BzbQQreJDB8/vMvjLJDd7553+z5SGqZfoUPHqRrh7tHdGDKFRz8zY4d9+3B8F
         ThLcj0M3D5cwaFR1T3aoz+AOK095lM9pa07T9oP6qGi9ANfsQ3QFevcCxLvxssk/NDOZ
         h4cg==
X-Forwarded-Encrypted: i=1; AL+hErEJnapXh7C1tEi4tYgjzYPgBHmi44KlrRX35C6duUK261wAMwnMuu7IDr/dcHTkxoEzG/8orbcG/k0apEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d11oL4XPwickDBHG4uiLB5Qfbl6WavCX9aN54jA+MhT5f0qAg
	EACtfYQIKcUVYY66R7eKsrbpgCoNvrsoeS1hJ8ZiF2gs8ykH2nIUsQhznmcukYzfwbhHxhJSZKR
	EPyPnXxjC6isgSj+x/LBt6cUTJFysclGr8lIK1Q2mVv0n/22pSlFyAp9ZoSZY0+oekj4=
X-Gm-Gg: AZFdTZf2dw2noZ58vp+bt6LDTpuDXRgDgVh92w01uUXI2gOJcuUrSIkWkitFV0dNLCV
	8n2QaSt4dsgxL1TPVKNnGZwAxg7ge1dWwl7bAYy1u7rqAU02M4GM4vp6f7aC4EM7rgXD0ucgsI6
	adyNVS4QlM2OsGLThcXdWxtNYjavmN3bC3nEM6+b2WWJMArLKl2acaO2KVEfQOmOeRI/NvBxnVt
	2nZYj7vGBcslicVnq1Mt5m5jIJpiSZv+wTO7SxscHZGlj+HYmLNGcuhr5ZNAgVOMv3F5L1LYpM3
	RjDpqz2qaRAhRgRaakmTPfQbcvvo+vsioZza0zSazzu1B5NA0jrWv73LT5adhsMESv19UYkx7Qc
	xE9w57488C566MjJP4poYpQDho3hAKG1rJsNQ6vNKq67sIXvqF7lGTkCzenLlJF6Y30rGaAfmH3
	bx/FoQdo/JrLdWopoqCYjTtcetEUESlIVoNid7ckL6mNrTQ5JXTrY+gzU=
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550656b3a.17.1796215839271;
        Wed, 02 Dec 2026 04:50:39 -0800 (PST)
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550633b3a.17.1796215838834;
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
Date: Wed,  2 Dec 2026 18:20:29 +0530
Message-ID: <b0ca11ef304c284dff73c28c0a4078f666e41fe5.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX08j3xWjjrv4+
 VTZo3cNYGuXTn82lX8RlysVwHB18ud0VXESvZB5UappYHiwBonLZFp2Oea41lWY7eSHQV/GzLjY
 7pItUyblJe+nA+raF0LKxsZoqfSb4ns=
X-Proofpoint-ORIG-GUID: SCLuVEOcE4D99363YtYirQCrFfpGqF62
X-Proofpoint-GUID: SCLuVEOcE4D99363YtYirQCrFfpGqF62
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfXztwdPVyDZp55
 4gWiL1EM88TRJvF31UVLRjkNXDCDtyX//PzX+Pe3J4oXPHwwRl2yZxWVLvkIdwacWVxqa4bRPcV
 0CVSfJ1XOsHx+TamWP+75HL4iJaHoX1M8KkJexzg46w70cfgG+0XxfsoIFtkfwZekU5E3E9dwKw
 wtUQnw1IrHgF30roGxmXDMKtsIGblRftGYmX2jgG+6uea2zcjMXvVdc8yUcynlMUlX/8usJBPBn
 xzLyyexF5gqEL2ntxbuzvUSy96lm7N6gOqi0k3I4dLE3VaQbpxVIcILoS17K/DNB2GIotAD1SU+
 rCRXp2HEJfSIdYr9i+VTqx29W3vtD9BtBuOaMEz4XyQDR2vt1bE6iDcO+ZtM5Hgd9aUN8Qk7m/+
 EFM2+FkHtbKR1zlFKkgEtEkMKSvwv+0L7jFm2oLwPBmm/UOiWptw4RK8mnlYa4VQUxAuSfOgKaH
 ZKBNXpDi2Fl45eKFT1A==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b101420 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=xYG_7k4BddAoolkOkWQA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Add qcom,seca-ipcc compatible string for the Inter-Processor
Communication Controller in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
index a378fe8c7148..5734ac79024b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
@@ -39,6 +39,7 @@ properties:
           - qcom,sc7280-ipcc
           - qcom,sc8280xp-ipcc
           - qcom,sdx75-ipcc
+          - qcom,seca-ipcc
           - qcom,sm6350-ipcc
           - qcom,sm6375-ipcc
           - qcom,sm8250-ipcc
-- 
2.43.0

