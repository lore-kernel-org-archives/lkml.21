Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874896;
	b=swtC+C8wAkPKq7mETVoDaMnxzo79VrWX2xxqK7ZnI6YtlnxSnZljFyHjsNiy1/AQy1Im
	 GfX2GkWkgdbz9CkLH8uwLVvKvqEBAKaYwQfegGt6O9IpdXkfx17M8htAHcIUu9Kr9mxHo
	 H9rkDFQoFsq9FQhQJf2Zf+2Yiy2g3ZveJ3fMhGxh/KKat2MxxDeBu2k73UiPG0QnE8BBf
	 QJBpOKWIqkdP5U1XC2KpMIC6JqgP1pamF2J63SZW+Jzfjg73RlQpir6hTTHiIwMOmm5Ke
	 I+QSuvSEIHpvLV3hS/cDEAILX59Pbz0U7CeUA0/gzorK8/EyOmZMVlTSS/e4uR1kUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
	b=FQ7tP/fIAmHdswolhEFQzGffnN1qEYN35XxDSO4jEaqzOwkFjw9s839GsiyYg+Pkms7y
	 2DKFVpzcjk5Ec8uIOb6IC6h5iwsm4u00GbLeUe+oENP4u2VGwxgpUBtwd8rEx7VTYVXoF
	 eTQoO4ch5ayXYO4QcWvptW8El2adNVus4B7KzkZyjQkHxpgN8WHjxiTpgvKfycPqwQhSQ
	 yD64Hqm2yOInIgb7AScyQtfAA5tdB6eC5/z3qZAA8Fnbw4z1MDnClPh7o0HvmitYc0Toq
	 pg8PI6uMQmER0EJW33zp1G4/9J79WX1Y/l/iCJH1Kkgm/3gjnajc1s8cXFo5qJLvC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFpBXWhD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3AD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFpBXWhD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LLSd62114847
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=O1ljJ3HwKCpvclHomhYdV+
	VYGXs/EVCVpO++kINH7eU=; b=kEdJLFNhAcsJIprbv39jWOc8AfPip7nWrlVdQ0
	1eCGBe8+WbanvckiMzpNW9PQL/0aD4ByKIapNK5xdZ4i3G/MQwdBloURNdPaQBx+
	AQkhp0egUHoYat0giKR+Mf60ocXZ4cxxk+nVYv9XqQBAtNsV9U24WU+Jw2qko/wJ
	jYT35nCaKram4iiyMcRgaQ5xYcFlPXU8w49FnAg1kwN5kxgBcFhCjW0ODbj+cqj+
	pdtRwmBZI9z06uo3VAOs7ysHsMIX0n9I4pIf/NhXywn8tB/Y9puDzuci6vI0MQaq
	C7jV1pNKEJ0fG+v4tsVZtJPKMfeS5lNivgEkhpJOoyJzXHfw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muk0ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so210903c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874894; x=1797479694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=LFpBXWhDy3D1bmRf7m+Pp5GZC/+VpheuMDoXhyApHAV2bbcJHRQ8YAZM+U4+3zujXC
         u5P4rt3XdPD7YRwck3QJ6kGSXrGzuPbY2unExHJpFoIM1CkD6QKehu/mWTBomAVctFBN
         b5EJoxyzGpQG/QsZB808D5pRO+Iy0sgBFXa9lRCidelaZFT2IMTCzFyWLNgm6LQ3wMEk
         SbUdU/wCg7IoFIovIe46XNwWsrvoyL1DGKJnZ85oIO/BhRT3qVTPbKqxNARrfS0LXuzm
         rfIVFTyo9FBqRq70bfdZ3Yrdf8S6Vng3MK89czvrjT6rb4vSs7A6ZIzWTpoHn/5XdBjA
         d4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874894; x=1797479694;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=MvY7Tu+ekXvSbZJQert85eyj53sRr+fxYmcFIu/eKEjZ6uJg5egHkGkyyXdtIGb9nJ
         GodJUDuytgZymyNQcsuKsfYRmemZCI0T/NyjwxliKPnwHNcEoKls+cWhchVS4p4TrBLM
         d5cbBPfwqMi4zOHADo8e+SEbyQuj1nvd2I3qGY7Ul47dyyDf3ZFqeXlCF0RimyXKOmnc
         97AF8hFTkLgD+R4DDKcrH2Q5UT0lZK68FVyLVtUXhMGalQw7vlilewr/ubvaKoXYwrS1
         jUA8qik8nHS4iTckMYKDiYcVqd1ddCSfoA4M3nodzkzyTzpr8LG6FuMT/l3JTY059HX7
         fUCQ==
X-Forwarded-Encrypted: i=1; AL+hErEnTvvE2GJr1vlvwGDi+v7XFn+oV9oMx9+tQIohnx2b1sBjD4b+QZCesFuUzG9KKtREMg7SM2VcYa1JHUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WqNSRnbfMuzU0Qp3YVhpPSylO2f7N4Tl7dqbZj0ZbLojYkPfD
	Yz19Lo230c0NEWwJqKv9MXDnDzm5ldU3Mv/SYBeC+96whKFLR6fUlQHuCcITbHsgGdFoFXuimfE
	lrzWgPKWE8LI3kNfPU57MlNYHZWEE+ysXX3aF1i4cVqVdFIcuhrzm+tqy0gxWR9/tGrE=
X-Gm-Gg: AZFdTZf9wGsMdxqRnCWDnFcqc4ZZGz27xtL/4hSMvTYU/hSjuI6CyJFxd8HbgK22Ayw
	icFpefzsqb7wYR7D5XTumPOX0/5tnitEQmCpHqojVFKlpsVeyhrL7Q0QMWF20RB39NEfR/jZ7f2
	0fBf5RVWPg+9j8oM2WnCu4SlyaXfD03CEblCJGL4a6JDMgoXGas/H6pmBA6iAO+Jwa8a8nOGP5A
	advG5obBnp4KwaKBXabIdptFkiNDvzx0vXWh5i1E0dxp2uqrAOuXIgH2o5VIMHi58Kok8WQMWrm
	JLud2DrdptZtZOGYQ0vrI1fHq0r9p9rJU5rvBwztr3UEQEtIlZUyYy9d8sgTHBpzV21rH0FZxtS
	gOK/L5KvUkUWtfmsoP2tKhQwVCmb2QfOPLaA+SlCMuL6WgxcnDqZgezDiWM7nh6rCERclSj2SNZ
	rLAM6rAscLsTyJ9KaatZOjVeuux+rWktNz
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600696c88.30.1796874893520;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600682c88.30.1796874893042;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Thu, 10 Dec 2026 11:54:37 +0800
Message-ID: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a228e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cccT1mtDIcf74ZW_qZAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: SB8O2B16gcfkxAxjrzHWlDusaP3Nn957
X-Proofpoint-ORIG-GUID: SB8O2B16gcfkxAxjrzHWlDusaP3Nn957
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX9PPigYfp/zYb
 PQ42zDSdhaI9CaquWmGPbyeXV6yPKisr1CAjZTToCmMG19l47RFPXFxtBBgZiMWFZ3zBYDbz6ni
 yzeFXe2KwKEFaayvtn8GFPbuO6YupOM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX4ixL6wbV3W/P
 sfsbcahCWfXZX3OpRk/c0EsS2iPT9biyGWnFpRpRY3JISBtShYYRQRUxUJsqMaktdwRQGar2S6B
 jFd4c4af1A4EYK9cxybuFM9CbF/Df2+W3NpA00aSSKpsaOBQyoqjuoEKxiwGbfZ2S2QlksLPIp9
 /eYWJieWhNExQfAtoPZ96EtxXdNLpPvK0KcJ7Ov0gK1MLABnYTZCPdODgP21NYoooW8FON4DkCi
 qMXnpGGCQ+TiQ0mgNhtowdga4txbldjb2ovH7XTuac49zs4/UYa7HXRPaKtltN9F3FOBjvh2d1E
 kAT6wAsD06MxE3BT5kh1G5i+BK81A1PIP699mb0OLgaemn/u8EOqEj/Nok6E+qaATGAcw4Nc7y+
 QqUP4uGOjLmT7HMpsVwgTiPaglsYX1Mhl9wpflmn89gVH4NiaMZnnggXfV5+x3RX35qGXZbVzZ9
 aSofVzAIc2V1ibti3bA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100015

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes in v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

