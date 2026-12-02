Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215845;
	b=MEBjgi6pNZBfn8+zj4pvaRkCd5GcJg2uRDQtVf74ixPpcfbiGnUnmZeap86kXklAdU4d
	 vmQc/kGBLKLIAP0jKxHcdeHgQIE6IG6J6KniCGUF9dFBatPDOHL3JJf7isrszCDFpoJ9d
	 FYJmMw7MrATSGEkGa6K3CIY/JMFsOOaS2r4mu36xrTfEbNSkTlQdSWqD+vx9Cveo5Ffga
	 9SJbbh33MhNkJXN6t+VN6fyBCM0trXASc7rFaP6A4De8Nrjc+3n168GUw3bOfJmFUuygF
	 jdFWqXGEfuVtre+sPxiHbNeRtEaPDAhDCcQpNHDouXA4p8FQZTAvp/irpcAbE7uD7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
	b=0Vbk2blj40qeqxO3Us2pP5T6wK2aGcPh0uIUY6TCHaXxr2J2pbTKpanR7RqxWg9Xrcm0
	 TWwjAXwKyqJ30ud8mvyCHhbqc6jJqAtu/vWK94FvgqtfxHkb+N0+W4l3+cTq6+7bs4Bl9
	 PNWwRR/zyL3PS4Okkm+R3q5HaqeXe89xiMpawxpRoozlv8UyAvVPxZl3pMZyVR4ksjjiW
	 6IvzGOUfgJdHC7sUrEPlrI5rgQOHIQOI1MA8qlBIhATG7GbfBRUsrDQ1cDp0LnmAAgQ/U
	 l3+/CG5FllkxJ2azDSU4fr8z/ch266xr/mssJFWBN+oS7h63+qR2g4yvd6DN0Ek7GNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YNz8/UXA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22525606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22525606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNz8/UXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BrDcZ1543876
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3nhmQwU3iT8
	N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=; b=YNz8/UXAXW11ZgmVuyTnxAAriOR
	Z/eSkmotF+K9cXRTEqNUjyQlBFz38abSFdG0dEg4SRtJx9StA912XOpm1VsSZoil
	KEuIhNMst8j3sQ8wy/OsTITXm+E9CVdqyPJVy7vOG2oUOV5QVRmc0xnwbyDMim06
	as4824hDxcXlOQZNpIHupSLzkZo0k0bCaBTpxwYQb9TIgnSCKGhc6H+h9KwOd5sH
	jD4bN4PC6NGThtl0sxEGt2nZfdkBiuTLGSmx8YHB0bNx5R0RGspcSdXDbNTqV8KK
	bp/Vp+2LwmfzHjov0/VhfpMu6iDkiHJupfFUDEtMvc7VugJ4iB759hrrqeg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq06q9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:50:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so10449307b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215843; x=1796820643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=GmBJ6qT8TH5rSiiDNWk2r7lfVwlPLiPSntIJUyRKomJ18gRByRJkqE+1xpN5TcKQRK
         6crC98iP46uIZtYgPU8LIfJajXgSMwDqV92Oa+fI3OgWtpJPbwmsJj7H5uW3eEF1lMgO
         ea+Xfv+eRbGKOWNe7sz28rPag1QjcWqgg3dGL9Qgs1cSWPQHxiH6sUeUCm9ZGrsdseOD
         4LfwX1teGb4C3r5fbrw36AX6o6XJeEtmNksvgryUG4Jc8pCD5GjIGuayXxJSH3NS9Gr6
         hJE4ECpdGHsTo+vyqpbBO4tVrZS3jimvvsJtVONqSeIZlbQAhOBIxesya6/DvSJztPLG
         S+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215843; x=1796820643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=hUtrC8wr4k1VDNHEUJfpYzdv2rTaR6Z0g2rcCLoeTVcc/Ymq8mwBackz0HjlS4TcrG
         QF2t9ojfo3WyID97KeRCTQNZR6XhRAkWcLAAhM68oCOatTo1ZeLRsx2tMw2dGh+Ht/Jw
         jjI4/tyJOwjWqWMToKlvMQsWDCIeF/kBLOF4ZMGnz9SrxE8Gvq11XAhT6sfzYA1+wf6C
         pEwFMPXlB5m5abHD2eBSkTpH8LL38zyba+5IZ+xLfaYTdJ0H4g1jkfChHUkOnu2V65yi
         b8ODh6B/eN+jML95QdarBkWLTHlgXQQlS9IxstuUq1kDY1QDWHdsoJeqAw7zReZ7vM/i
         +sEw==
X-Forwarded-Encrypted: i=1; AL+hErE4vyHGh53UcuVquqZnx6fRG5m2Z7e1YFgvD2i3gHw3ZuVwo/NEDpReisXxQXrLLwZkm10WZ69RXfOmoDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+hnohcluO7AIr5JsQ8ZiBCv2MITjSFxijZVoxMlyMhxw82zEy
	Gi70VAKK8th6ErZ0AejDK/7xMXF3QGApccr+R5qJXfDeT5nTX5GbDweB3S45fCe4mFr/dcE9QJZ
	5dIqZp1u9BKTawUfR1tKw+lCo6YtwRSGiGSJgiIRj6Z6WHZmkcdMo/y+3YHthODNyyTY=
X-Gm-Gg: AZFdTZdhcrjCdTaF9c5VUe2vOeN5jvzzTXE7jA7azsSrgZSkrupGU4N/aIHbGdmiL+2
	XJ9jGDNsz5Ptitc/E8wZ4OQaHyc8FBWFAicCcWVjvB7WJbjb9knhd7E8GhbW5PEIFc7To/4bGlU
	/wPv5u8RAj+wXnQLM0ktMirH7UfrdQ/KbvXyuRu79ChqhTiwHqpDgR7H5VQsuKIERFPCVHHQpo8
	HeEysaiWG7IcLYBxBezfCA/7GYuIt8QNiP0reNQHPvlO71VzyYzkyC6QZ6WfVuQ07Thf1mw9Gmp
	QAf6jgKq0Rin/+uRmEReMATlM7qsZYh9a+y5aE2mdogHjI88aweeBQvnSpVdmjRGXHUHAfvtl9B
	54evioFNItHEHpphMwCiQ4fe8qVU5sbZC+jZwThf4h8CE4A+daerErjWv6HWbfeKmpVAa5AdDjt
	Mw0t0EcZJYLAmSuH6liuHl+Pr9P2VsGEWs39OThWijXsIsAIGWYESILhA=
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884988b3a.47.1796215842665;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884961b3a.47.1796215842212;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:41 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox
Date: Wed,  2 Dec 2026 18:20:30 +0530
Message-ID: <22cdc4bbc51d3d00d6b04c765a988a9d324801bc.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b101423 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=eNB0ysC8f4Ey8ez0YwgA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX8uCHRj9UCPJM
 Gl2cMmigOYPOqwQI5SwUhk0BLDuFZ3wj59khszWmRc12tpNoX/tq5+rPamWe4ABXHQPSwz2tdZM
 /gUIXnwMbRLw4lDbKAXuK/I5FpClCr8=
X-Proofpoint-ORIG-GUID: ZixaTh1-M9JS8cDhQ6LlF1stwQvQDF22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+0CP8R71/Ybj
 kaJJBNRKZOrlisVxfcO1zIOT2aeLXhf1+S0v+s1dJralkBtKYc6TV/av/SKdXwGmDnNhw8oKgEr
 dL3g2zZJXOr3p8SflEj+pkY9usrT7hKU0Vmn+jrQSGsuniE+Exnae/tNvmd1AnGj2gty3gKNZPu
 wt5mVsdET2DicASPUhOg2OXCvXrO2asHZsqbRodhDoauh1+q3RjKqcT6FGJBVWdyksEbJeAgA9l
 iuuSIm8bzyocavdLHMgRVqWR3zZ1xBfQsxEXxo8RTafzWmZ04vSjYrGHw/ucoElvmpVHD4ogMEa
 SpfToGSF16vAJybhoBDsggJ7oypll7N8Cd019/9EODcqjnkKOhho+EfLGhgEDt0dR2JSm6MTmAg
 C+suNDLoPDseAvVpqdSwv2YwamAHBtEfBgpw75xCtRFGgaLnQHeeYDWCj1bAI72PuVretf11RoD
 GkerFcFKd0CUhrI57Ng==
X-Proofpoint-GUID: ZixaTh1-M9JS8cDhQ6LlF1stwQvQDF22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Add qcom,seca-cpucp-mbox compatible for the CPUSS Control Processor
(CPUCP) mailbox on the Qualcomm Seca SoC. The Seca CPUCP mailbox is
programming compatible with the Nord one, including its channel count,
so describe it with qcom,nord-cpucp-mbox as its fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..4e0527203e5b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: qcom,seca-cpucp-mbox
+          - const: qcom,nord-cpucp-mbox
       - items:
           - enum:
               - qcom,glymur-cpucp-mbox
-- 
2.43.0

