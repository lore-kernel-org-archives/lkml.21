Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139196;
	b=FeZE/5Xh1WKP7Tygw5kjKcFpdwPWATBdDydK+j5aiA8cxcV9B9ZLKSwf4QxW/ACGC5Jk
	 tzRtgvfWXoJGQsrnj9OmYLFdRj7WTULQMjWH6d5cRJPoPtKNPfcrZq6kJThQJznHLQ6qW
	 dV0oYLK6CnoVbTm11mUBkO1VveKRUohWHynG2Q/4veKyZWCKk+dF5IfzFiohXFO8vtCL2
	 BZ79WG2IElIIjtfke7f5EliZFVD/5rj0VCDHWd6ToMGy9xq8Q4ofq3+lFTvNnAJQJGmkL
	 tTh7TqRcECpLpno2ccbcvvYzhQdky5wqcmX+FU2iTfegA6erGcjIZkkEAfFfN7QaIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
	b=10xrO1Axcu5vZXYKWpabm0sJAAWM9Ty98ty+0ig2ljolTLSMOW4hLklSCLUbVkw0l8dN
	 NU4z/RffFMPOZioVHN36i1dcjBZ9U7pjWIPNpQH1Ng4RAybS8i+slbPX7eSelygxJOnXD
	 jhWhotHmIBaHqkAbFI7C30LdjyYSpwyj2N+Skd4Lc94R9FqWJvDwZhCzlfMBGyJYUoNPT
	 Nr0X8OH8brZi1sWZ2OhinBlh21TuxRADQwHUoBBIXIy6WrPILhqa9pjigN+aL5UwA47mq
	 xHxZO1B8pjFC6pwbXu1Aul+AexFCczmckVZpdVfV2+CtQgJ/CfoftAGErO4QZ8yeX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0300606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0300606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pKt1079492
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=f9qaT1NbMyUszmF7
	T69kxPzZPN+1WT4m2DQr3gfV5xFffD2Tr91/sW/x4fPbA/K3Og+VU31ibQIER6p5
	zIMpf2cGV80BlOS+SZcdfbBghczYp0k6MBHU3PoCPG0lS8Nwskocl9KffCq6SX+X
	FZpKYklvxJWIQyTHpiNGbpqdxWMwTkds1ClbkLMBLQH4QYWWTUjdDDgD4zAs4SeN
	EbATo/tbP0hhViUITiwNgBalgDIB+7B/3cwaVVpcHtBBSdo+9HT9u+5Yma66G+o3
	fEpA4lmjYCQGhHEPbojT94uI3lmWJOBLUj1+TwlCaaGSdPTSYePwWLJyRQmMtZO6
	lINQIQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:33:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so7282836eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139195; x=1796743995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=aR8BoSLsgHNsnO8pJbXwbkFvKLOkEL/rkQoq/rNS8AdE3uPSXALbuP0XjkAZk9crJ1
         JoFwAGLQa5hlbQzTAlx1iAaGc3rtQDwqLrKCIAL7APxmrSSZ5DCekn9eONxef17hST5k
         H7V5gLBnBbxTmH6R2s/I7Fhzdh8s0waq2viUIRAfwz7ONbCfWgJRrefcX8AMJUJmGXJz
         MB7tVVa1BSoIBqqjYJf6iDXs3Ga70S/nCJrNpbVHlcApYzd3NAgC/L0LN+IB9hFJNHmS
         KP0oKmLXcr5Mw6j+AMqFtAXvgNkPK2A3ikbm/r9w+iNRYJctJrIFsbVyn+TbrkrX6b21
         8H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139195; x=1796743995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=V8CahBdHQ0hDkHVISl2SmaMhQ4zkQAy372ZvimXodGlVarPSG8RnFUvT0u1PVKE61F
         d4ZfmKbHJ7DJTVoh/M9gzFEDCPR/LuLrVGhuKL82ygvvshMxnG6/bcJ7ybB3h6trRIXW
         mzfIYe9MVAZE9J3grhXtSjcwOjU9YX5EUhu8kKhC0wT6uYpCo8/+RAxMexLs6jlsUwAd
         bJC/sl/P5fYcIVKXcWzg+2Zl9VWcL9AXp0apr3RxHKRSYMRD7RjYLXCFkSZlLdfoh4kh
         EuCOUjD7yLISAzZK6UyRVrh1WCWaLrSLNAQTZPOcruGRENsAAP6ITJH6bpd8NJj6cNVR
         kTTg==
X-Forwarded-Encrypted: i=1; AL+hErEJMwFuuxWftAg4UmFlHizkzQK/M0jWsy8s1dIwUP8aOtrNR5F3okQQm39KHb9k8owLAI5LeMyKNGhv2As=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3bS7vkMBRIYd4gVjN491FVSl5RKfqMfDVU5A153eLbA32phoZ
	lBnlQvJUY8drBD1ecDfWnMltUkkIKUgSh34bWrCIEuCunVRE1LNM7jvmo/T4WCRH4tnBqEJyew3
	BPOxuv1dTO1IULKKhTzHN/1fuBmwa41U1tkXSrfIIniu6NT5QWfnh/8/OWBB/UMFR9+xR8gTLhD
	I=
X-Gm-Gg: AZFdTZdYUzNYtM2iswZl50G5gdefvoM3pZTAz62TvlW8J1G9JhAC/g3PvurRtUmg8ik
	HNDcRIgCurEJelim4droqhj9hHaWE9WSMRP1vpq3YQKqQ557Hp4ojGZaYN+l4TA4eLrvD8RQeUw
	KasP6bWF0NNRnoVfReyG4qHf9rhGukLy9U69E7QgWz0JEPEUqRfTgwAj1bVygd1ogkEvd/ToSu+
	nCU9SUKV6O4BCTSqiIAV7aUU1v/vSAjWKR9qYfxRmzNGZSXpk/lz4Ov4+rTQzsaLTXAk5wj5BQL
	QRt43TuubGAWUuxiZbDYpYQ996Pl0JJWnTXX3C/k6aGzO/cFLCy7DszIDbfaFooaRfEGESxPz0t
	g5id5btYW3yZReXz8kX1y78W107ih98DoEXm87bUsVpA1xd3HM5Au0cxboEvVTcQzuvQYu9PwdF
	QLK+32
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884293eec.5.1796139194400;
        Tue, 01 Dec 2026 07:33:14 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884243eec.5.1796139193693;
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:41 +0530
Subject: [PATCH v5 11/21] arm64: dts: qcom: sc8280xp: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-11-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=0bx5H9jEw5Va8kQnIGRQh5k3xU3zKqE0kMtfKcSXGxo=;
 b=D2G1jXuU576NtZGpFVDs/kjpcDslZy5t3QL+I7oT/7VDffO5nW7QM5AH5xthSdEKcmF9n347i
 wX60rHAVT0jBaD6roATb+pERWdh2lso0AWuVRFSuMuZX21eUo2+CZs6
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: kMprgigYjrvY-nL6QPzLwEBj05AwE1Gs
X-Proofpoint-GUID: kMprgigYjrvY-nL6QPzLwEBj05AwE1Gs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/fKyJD3cpkl/
 fXE10YLsSZLdW06aR7LvoN7GrENfzcQL9vK+qlmrdPRuSQxcHwJqzBFIATYO6OjsB05wBpx88+A
 G/D+TM4aZC2evsZUJ9D1ZV1OQyIxE0M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3KrF0PWO+e4I
 HInn3qq3pdnjg4nCG85KGYG2rPP+PfiyST74iK62ruCYaGGphbsHRWKfFegvG6SErnqrZoIaUlJ
 b6bZYhvGv0Ve7KOxwbf1mH27EuYUQB0nVVWsjCjjoLrSNB5MnrtyFglN/QONDEUGHxIUP/7GZln
 gRx5mvUG5vp+UMQl+pz+uUmJKbYvUwVo0zjfekvwAFm9jEKwIS89zWLVsujEJAqmrbfMr7olUrk
 plrvBjihlhXe2hJFV6Ti8ygczDPmt7q0F1pVA2hAw52nGK4Q8TSDaOJa7Oh70o2SVTybfEH36ZZ
 mxsMx0lZ8ZNdfhaxoN8Lwen4nO9Wpwa2rRvmfN5qWah6pr6AhvG92yPPAJfckaSB5o2ZuXnXcmy
 xX0gVBrnfjSCDZWiBdFAzrU/OURoWf4aYbZj8bqKn/Vgp5PALy4xnJAvhWjiCMGnJvNDkX8duxK
 Db5deZBW2SWDgUvLmZQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8bb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=gJkqCKp5Tu2al1pXNpwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 703b4f4e2059..74c53e70f0ba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3564,6 +3564,8 @@ gpu_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		sdc2: mmc@8804000 {

-- 
2.34.1

