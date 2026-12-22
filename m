Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954511;
	b=v4arrp519l+60kSPNGWWiHPL8LBA2T9GpcljguXRB0zJVjwjsc22bexMaGlxpX6L1cPI
	 wRCxmtxh7hMyEQgfJzdFBh3dZKH1cUI1YSaZwHfzc7l2g2h/RIV4lmV8/rj1MFNmJynzC
	 Q6JsWuBIdcqrwTQY/JGvYGd8tyEUK9l27OMWEijUNH5RQ81jAhnTiQL11B1/aobqPjaNa
	 s+YBdXfubjzgp3k4hn7GhrHxWSIaLCJGN3HDSoMXR8PZdiA53QCVGanjFwMWK8TaDHjr2
	 SRv7s0rxG1s2NmolsUdZ51qdLed0NVBsuofI/n7ynWT9FwTEBbHcGBZox9ImAPyzQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
	b=UzlOYwKdginIJxIyB8rf1/ROso+ej+Mie5L54zFe5h61+1ApxO2czKO2fEKi40crrKrd
	 kwUtgUzQ89pmiGTO6v0CpfPbaLfn67aVu8fhi+g5okmQ4rmGQx/WUBTwdQbnbhihaeRcU
	 GWj0uUUNgtvQNSCA+zK8LF/xAKyzz8z/SQnWR3aiUSyUEsgjzoeb+Sxqipg0vdUM/WnuF
	 I64mMwnX5ebia8IFF0pSEgJncJYlB50GRbH+H+sMpcVoYg4PzEMRiLvp2vZ3ZKgnEgHW4
	 LDwta7sSNsbW63PIx06/iiKMGHbmxwrzoUE4wD0TxEW1TE3mn4pOJrH4y5sxKagn4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uf6g1KL9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA9D606A6A2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA9D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uf6g1KL9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSft1303998
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=; b=bOn2qKDtvvImqL+i
	2gjPNHO6PsVN0RrqUBspUt4FaQn6MttLMf86uATfJNwQUIDWcObq0Ig8A0/8sg/H
	nJECf/eSv/loqIQj8gaTwTEF0OeJe01vLmpsN1AV3XqmfdkvGpaX5suo/78Nc6p6
	dLmoZLnoc/5LqgiNEzpdHWV+hrQrYilh8HzCHq5yZ0N0Zbtanq1PyAZZg/SqlsHT
	MQ+iB7zzVTO350merVXg2/5FsRpEEmPh+vcOt/7/a834TJhZ4RTr93WKMFrMncVi
	SGOW75644ImutCfybVt3pOWltiFX1xHQRH2Smzx368W9D/rKEQf2UpPSM71Vxdo9
	9EQQzw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta94d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so228772985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954508; x=1798559308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=Uf6g1KL97HZuqXPKGjX8ytt778eKIOb5LMM1UrpSiM3PhBzV01Bx6MCN8PIcOzzFIK
         ulD0i1+pFQV6FZpYLNVbyBg7j64AwOPV/Rj9qEoV8hsPg3cJ1GXVAr+5or0CHWqxKIPY
         2ZtBCSDpj4niiD/rjykaX2eAgI7UprMvrx4F+HZcnF7nsbMiuJujYCYfBxrcM7LKFWdr
         t6GrKrj2OMP33+XHwHGRqF89cmJttdlOf3SvbNZkwSdJXTq54Pi0Ow6b6DYVaEd4st1P
         MdEJ1tch/sWrRuLjeAbpyAvSmGHKY1Cf4VdGVzaG0xsMbcbsr2TNGBLMPydG7uyfuR4x
         oyFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954508; x=1798559308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=NpN6hF+LoPddB6ncMM0Ri4nXOLCqSWgHEtga2KYn3dQE/hhY+YjRHAMaQzT9OLTzXb
         esZQFCHJJNlIWbUBg7mRrRdZR5uPtBpSlJhfmZfqc6i4eogXrGMNE+oSRvkQ9Q3ljNNx
         4KZKqicYrpB61/d7BiTQY5i2HomMB2pJ3cuhxGFT2PBgbaqmwJd2OzpmsjnUqLnF9FTb
         JPXY7oCUkR2Oo97k4F+OcMHz+KgdKeM3hchO/FlHtvjDVN73DynFupbvsgkl7rznb6jA
         ezZGAvPDusWkP5Gr3mMc9VS+qxRqTmLwQ3EfzWl08q0iiFGxdxoEG8g/AxHo4umzKg/0
         xsMw==
X-Forwarded-Encrypted: i=1; AL+hErGrLPuYdBU17NWshPcRMxjGPwica4ekMFHVETu7nTThIzzVsNXO0jb2CQCy1uE6604TmaoBQ3WzPAKsjUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnd9jqztipgrHiy+0YwZEm3SFaGvaRqQm91PpxjlqlkNNnweEn
	lmkBIGaGkt03CRXHy32zNJDlEsYuAYXkjHGBL3V8TW6x10yaxTWPbWWL1Qwavo+kvF0RXmDQzba
	rKg5tx/TFyhHOuAJkA3vRvDsr3USvzwCc7NTfmYpA0Y8ItvpLlmbsMDzVCsabSu9M6/4=
X-Gm-Gg: AZFdTZfp9Eqi2uWe0rfK4hdECFAZk7T78zvvQ5AYQIphgXfhLwnM78Fo9cagygTlih6
	RSM5J6+CXhx4vEbdoHBaKVdJ20HY5iFf33BLwkMipIFBp6Wrfw/58cg2mjHfmhG8rpS3utFLdvp
	JSXv4w8CaK1K2tPXUWnGMM4/UZPe0XQUUK8V5Vk88INgWYHyuyo/eQ3EnE97y1l9m7TaoZ7huYw
	mkPaX3A8Hj87w6x0mrqOGTlTO5d2hpBeCvVcuztg1Kx5rVqu9Qa1X7Wg7PIaxNRP88bTxSJifi7
	0xNKzP9WrUpWiG3XqG0/DTUqBZya9y4hcGi8Lf7rTo+tWEBceD0H9IlH6Kr5eJVRZmVXY6HQ1S7
	vRuLmUUfVmhAY1NqjzWpvZbUM0HBawxcaAoEFxttIIlMlGNG7mX1pT8zLg/nn5fZsKqAlmpatm2
	XHP9NLRCifcwPmKWaW1uB8p+8jPXl26wa/z8EWqleOTTctVkudnSEmU23WiKS6eUDwR30HiYUVO
	CO6c84YCtLq2g==
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682215785a.17.1797954508473;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682209485a.17.1797954508009;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:22 +0100
Subject: [PATCH v15 2/8] dt-bindings: media: qcom,qcm2290-camss-ope:
 Document shikra compatible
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
Message-Id: <20261222-camss-isp-ope-v15-2-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bcd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yPTVd8cUMD2GasGf7IAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: t_Qgit1HcAStPOqyv4fGKOoUu6wyvl_A
X-Proofpoint-ORIG-GUID: t_Qgit1HcAStPOqyv4fGKOoUu6wyvl_A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXz1wL0f/Y3Io8
 g5I3luHUvln6e3E/vivu8smoTzGtvOZdZXSUnNA8dGwXViGAocGQ2a6HOxcaXpDqpkeZPdvkhV2
 NZJqZO2hSEcSbxeveoPnxZBKQQCyTxY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX2cIfd56BhI3y
 4i9tlvStHcxYCB+DJ06PpSrpHaFQiUkvudEHc3vJm1eCOl74nxCCOLp4RbYD4Tnot6dEYpKLoI6
 OgJqAOhbwFNpne9Jfzc/mJDWDWs9auSdUTdAnyKaKeCxoN6CRzbigzk8+xRvPrJ4RFo52WZ/vmv
 yjoK+2+r08XP5fVijmRf1712yJHJ3A4uw+RvZijo9ZpIUMWClVwYkRrNaTHmnW7oyQgxznpHSWo
 0RWfJk4UZiyQ+AK5fB795vkljQPr0jfEQmlfLFBoEtg7ISHFQAallFN7dEZhOX/ucYFsAt2al1Q
 qoeE+pWZmmVdmfRQBcWZGGlAVE596PEDXChRw1kGI1pEZaSm3SCsfgN9EBaIRewabTPh2673+mA
 Nmes0yyOBLYtBmnVgVRpAGGlqWGlQQu4+T/oHCTHQTS1ukcnBtqFbH9qvMVga9lobQuYDyeCgvY
 221Tw1VnYlORN2PSkcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Shikra uses the same Offline Processing Engine hardware as QCM2290,
add qcom,shikra-camss-ope compatible string with qcom,qcm2290-camss-ope
as the fallback.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
index 97d37c06b0a5..16ab801c859f 100644
--- a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -19,7 +19,11 @@ description:
 
 properties:
   compatible:
-    const: qcom,qcm2290-camss-ope
+    oneOf:
+      - items:
+          - const: qcom,shikra-camss-ope
+          - const: qcom,qcm2290-camss-ope
+      - const: qcom,qcm2290-camss-ope
 
   reg:
     maxItems: 6

-- 
2.53.0

