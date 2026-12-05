Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497357;
	b=QctyYUOkxrqnYClVY3a565PVGFmZSY4Cr9dENkeIaQy/9kYADTXsw9eHCnmiLDa5DvAE
	 52rM+lYg75WVyVQV4p/ka6deeLhcIcDUNTbODgOCzehJHLIwrAEkqDxjkROgcwIyjzP9m
	 5cNm1l93s3yxw/6ZZGwyfHRxOsIn4iPaowzNFv47MOvdivShyqvfuKdn+PKB+WZOQKRKK
	 eMUn4acProLAJyt+E5ERcNUToaSFO85kGpXf+7W+enT2hInA1RQRlBhR8DHrFVJ87bDLA
	 ByZoinlI/MP455Pupvn9m97qCdwsY8C3RPPKF4dyVXeNLhJyUEuN/lIWrs1qkLv+cpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9WTZjRPEEJXt6YbGHeH7zlUibtDDwOTPvu4jg/sWNOg=;
	b=ocwPdj6XWWI8114AEdgE29MoOa+r7UCdjvy/6leLCMQQe9aBki5ELAJi94bs2l5pYbPv
	 NJG+HZDTMvyHZoczWXyYj9UpBqQBXqTq8yZfLU5w9my1lNQp4H8MrsBmET7ck1tvPYkCb
	 B22tF0Tw38im/cRywr+y1R+xs2pG9Dj0ocY/HlxLBjZZPha/K+J4s9knok3f0ru4K9umv
	 +QkiRYlGWSbFhh9yPD/JTWc49AOWQHonpNG8aactc80BN6bqzU8jrO2GOA2xJPPeSz62P
	 pDc+gzo78zi8JoQmavrXpjH/e2uQZYoM13mkTRfaQolBKwzl79LpyqctXM6K8te2Dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqLAmv5N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0CC606A31F;
	Sat,  5 Dec 2026 19:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqLAmv5N
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmQ122653994;
	Sat, 5 Dec 2026 19:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=9WTZjRPEEJXt6YbGHeH7zlUibtDDwOTPvu4
	jg/sWNOg=; b=SqLAmv5Nmo7WRSi/x1t00RuvKqXuy6jlzRahAnN3/49Gzb+Jhs8
	bvRBQ1hNIitQMLq0fWh5jrKLaylAa9d/3UC8bHnTs50QGWV9rXu/3I9TLiSwm3Dy
	TaiqmGnI6JWnI/QwZV/z7j7mpW5vjioBh3EdnTEubYNwA78QtN1QM0GioGWK0t2f
	241gVvH235PjURpL2y+0Nu2U18cJlnZxVBBQH1FZP6so0c8m4BjEIgxusl4O2eFp
	Dkcr3E5fbU0MYEPTVHqwe0aAZhs1dYeUZIxCD4BpnqBkIdKh8t9nSII2BIfPOpcS
	v5yMoVk5ahBD+XSFiHram36nl3M02Uj4dtQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4suk1-376
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 19:02:34 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57S8uA3536814;
	Sat, 5 Dec 2026 07:28:08 GMT
Received: from hu-devc-hyd-u22-a.qualcomm.com ([10.213.103.158])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B57S8RQ3536798
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 07:28:08 +0000 (GMT)
Received: by hu-devc-hyd-u22-a.qualcomm.com (Postfix, from userid 4818662)
	id 0A0E96BA; Sat,  5 Dec 2026 12:58:08 +0530 (+0530)
From: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
Subject: [PATCH v1 0/2] arm64: dts: qcom: Add QPE170 PCIe switch iommu-map overlays
Date: Sat,  5 Dec 2026 12:58:05 +0530
Message-ID: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
X-Mailer: git-send-email @GIT_VERSION@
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: aQRCGKqN0yxk9YKB-e5pPR2htyTvAUm8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfXwu6s4s5o85Vj
 ytGWNVwlOYBn3ABkdkcg7BlOiH5WQj5XRkLMezGq9JT3c34HDAg8ezWWU2tLLwpGapPrhg5GpqM
 wyhmN3tKwHUpHMWmqhs7YpDsWyRJ9Ew=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b145fca cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=-ZRYs8NiaBgzjQh4hskA:9
X-Proofpoint-GUID: aQRCGKqN0yxk9YKB-e5pPR2htyTvAUm8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX//fHJbjPyFfL
 O9gNCMat8vU7nftABtHuh4VpYqMUvFMwVk1xl8y5rpTatQmuTaci54ZvjaEIxg9/gDlpJDqbCM2
 IxdRDbt5hAZuBMvZBPZSGib8r9QwVra4c9ay6b1ZkOd2ipnGZcILTJHfvJvK3QmEmfND9o0MfVp
 d04YFEqwOZT64s1YZf2FzE4V6GrB9/tQfdd79gdyGu9QairA10LtlDG0D1FvLrQeLxLudPlkdwp
 UX1uxMjL9hZ1rvp79OUbSP/LsQahvXJBqsw8kmWA3Mf22W920TKV2k0XGEBT/n3dYRyg0YPgxdd
 vqzVaEuRfvWCqvsKTOLSmLtririVJIqAnemp6rtzTT9cNm4hNCyW5tKANVJiwZDWH/asIJCw8i7
 R2gWsF3hxUhDdduU4VV20MA0ZbTWBuRHH1gUshcUt4yzMxBnXS71VcJ+nHEVQfwyHyFLebKyd9e
 fAUBhP485vVp74zeQSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The QPE170 is an IO expander add-on board that connects to the Lemans
and Monaco EVKs via their respective PCIe1 interfaces. It integrates a
PCIe switch with five downstream ports, each driving an expansion slot,
NVMe M.2, PCIe/SATA combo, xHCI USB, or AHCI SATA controller.

These overlays configure the iommu-map for all devices visible through
the switch (root port, upstream port, five DSPs, and five endpoints),
assigning each a unique SMMU stream ID (0x0080-0x008b) to enforce DMA
isolation per device.

Abhishek Reddy Sudugu (2):
  arm64: dts: qcom: lemans-evk-qep170: Add PCIe switch iommu-map overlay
  arm64: dts: qcom: monaco-evk-qep170: Add PCIe switch iommu-map overlay

 arch/arm64/boot/dts/qcom/Makefile             |  4 +++
 .../boot/dts/qcom/lemans-evk-qep170.dtso      | 26 +++++++++++++++++++
 .../boot/dts/qcom/monaco-evk-qep170.dtso      | 26 +++++++++++++++++++
 3 files changed, 56 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-qep170.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/monaco-evk-qep170.dtso

-- 
QUALCOMM INDIA, on behalf of Qualcomm Innovation Center, Inc. is a member 
of Code Aurora Forum, hosted by The Linux Foundation

