Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148512;
	b=cWxGl43Hg1M7KLRvjNZhM/8u+Kkfn44bfeA5T+NSucjQ3Or1EvT//6NUdhXld7fQxmKd
	 XgBTjbDzp3Qr5eaKbZnOuwmbxNHg31UkU8z9XA2T57Cfi3iySOmKAxDqjCtno+D8xJ9Za
	 42yV79BeZ9w3kbGu+IMfmXy5q0TLWVz86J3CQCFiVaC2aTBLwLEEQ92SZi3SE4DShZLMn
	 o+94rdJRmHLQmN/nzKmyvrWoo/IEVmGKjHofNBKqTQwNJ+7zAz7IIxnrCzy0PJcIHt0pB
	 xhpTxYt5T23o8zTlkVwwFEDkJFtlXbWBDY3RkIifivspNH0oNUeQmBjo9uu7ZW4avgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
	b=wwshKURcsQXiixtxUg2dN+y1qYrWThf8ViRwGajQf2uLM7MFHB2G0t64V1P1B8vkX6c4
	 NFcbLeV3TR6skIqaYYV1/hikJ4vsoe33bz5zq8tHwMjkxZ9i6aUzMAQAnIFhhECwxxjze
	 OdwSuhp6RRUQJ4SkEJaJKSuWaZaR/yuO/HbVHA70fFvaUzfsQ9dOOBDPiLjgTS25LrEPp
	 pCbaNhc6Az3wgtuFWR1HJZwY6FWnRv65DvqXhp8MzRRRw6/MN9iyO5Qxv1Wp4Q+Bef2Jc
	 HEcA5opLWAsdFNyye4YxySfK1fvjCuiBaU3rGMW8SMWRJujO2dptyK/3qW+hsXipLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85590606A338
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85590606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pw0XKcdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LTHFrqtu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaLgu826106
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FAY41Ff6LUx
	LNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=; b=pw0XKcdgF5w9ZIiOd3KVNeAgwC/
	FPmNhU0tSCY/vH7FBEWooshj8OFuc7Xn4E5SUUtRr26B3Yjs+gdbTy53bOIGpSrr
	9Wh04L7DoanJ5wBusrgEGSyWKpyk8rWNKA35XqhDLv/YifjG2JmM2RYfqOQQA2om
	1wPnTiTLoY4RW+pbJM1OamLWl5wrhbG2oYi8tQqwkR0G3VtakPmqqa+l6HCuycud
	JTqi5DSTFX5r95RIqKLmtGIdX8J4quZz95Dja2rIG+atGQ2gqUZfqDmJeL4vNFhf
	CKG5zACULHe7gtphleSXXJ2dPgsLdPW+KfyMwskFkq8RYv5SdcXU06cmbPw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfha9y5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so3219895eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148509; x=1797753309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=LTHFrqtuvRlYvXirs09hQ3FA5gcgFytKdUymZO4tNHsKL+z5ini+nqEUDZtebIWQtS
         5aqxgp96eJm2CnvIF9ZA3pNvXFajQ2scstrszaUWy33ZY8ICJIk9pGAsl1uwPoXDEuKc
         mcg6xdjWLTV+Hsv89ju8VngWcYgpGOW+p0jvxLaKpK3cgkbEkut9jJ0zuZVCgyG9Xb8l
         xKqSjGiPrdr2rUC6Zf1NUUVXxWBBJkVWrhOrrLFnae85q+cHCSPR7mGAyUH6VxV8VVch
         o59L5xT9pXLJ3y7sI8uK5PA7tmbHp86sQPM0ObCY8YZiUiDHmOHeHh1RfFE7hIfyYNwZ
         02MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148509; x=1797753309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAY41Ff6LUxLNXVq1EwaPf7HtRJ55igHZvV92V3mGYQ=;
        b=qR1SxwIL2UadLLECIP3W2sdu2mnBDoI9KQrHeXIrny/zOSfPNU2fOcUD6k/3Uq6isD
         spKOTyX7dsCn5MwqB5FUIXbkG2twe3WeRh9IiJkzL8hv5aQeb1N4ObGuLOffa/8nC/PA
         KVLYN/M/33Rfe5542jx785pUwuub7YKEIr98LLZtWxZxid/5ZABGlGmtHDRbxNeWKLnd
         aicKILNY/VGWtEG0LxwgjekhlRMLPzfZUwVtOGxny75gGv6gCCLQKjg5nAz8rsKQg88N
         0yS/lvH9wsxaHVELpwuqY+jOYKOgOCGQCV5cKC5MuFWETmaT0odc7yxyhS3JFf25P/6G
         xLTw==
X-Forwarded-Encrypted: i=1; AL+hErHylZzgDO0Kc2Kco7CohOuUogP1vnpiRWV70M+xhSyD1uRTKz7DDMPz7xH4kHwRoi/up75zd4iAur/232I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhWiWAtRPjuUeiSa7baByc3+dKBZDeaPFykouDm7fad+nWmOAS
	d/uwftF9PjWIKo0depM1SA5MlT+7IrzShoK/6iHh2XJ4Jon35oenHiqI7Qp4UaOqXNAgEnggEcj
	snNtIRr7NlwgCMpxVuqnDVhNrhb9GTZXeWw6i8ZC3ojVv50xJu1HY65bIrQSO0i68K4I=
X-Gm-Gg: AZFdTZcT+nZ4ipj7o/oFADVqmNg9pptt6qaMjbIKfp4A99kS2POCF6wy1N9F7oM1u6p
	XRe8xeBfzYLFpoq2vXosd1Voer7TSkq9oSMT/n+IoAnujTw51XvGX7v+ZPLoRX0l1AVC7eYvHax
	xdTnt0KXEWjk7gO7hi0DWDb4lnkQQg9PURMGx+hqjqfOqz29IdN5Q4Vt3GQMFTSAXb3eQsHMDgX
	9Sb1M5zLj87biYoJ5inHeKtAZn4KMil5tzeIJltsLudpgE/c/tMnIsCIT9wdltPhvAt3+XYSZBp
	OeW7Ofdy2Xqlqz8QSbtfEvNR7If8T4UCkeG3+fwL/Umo3szV/B3EOqbuAoVY97tPNv+fN0iliMN
	Pu4y8m8OShx3uY/CtNvEQ8tMUPsUP8MdGiH/cCHJST/UOuQTYtEMmOypjEtN5QGfMR1c+OaSooP
	gEoToJzb64eVD/59KhTKVvYUmvBKjtwzQwFkEzYzdk4fI=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335465eec.9.1797148509150;
        Sat, 12 Dec 2026 23:55:09 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3335426eec.9.1797148508582;
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:08 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb nodes for cdsp
Date: Sun, 13 Dec 2026 15:54:28 +0800
Message-ID: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwWFqCnNhCCfz
 iixzpP+gWoGMnFvmqrDPD4xPjoy6IAP9+EC5fIvTPt1ZAV5xzpJQmhf6scoiQkRPh8r/PqTnbj6
 eVi0LaN07TQowYePjdH8jPVGWPaHU1w1pqCRYFT6Rc7EbW5V/qeHSsbiWiS2xTYKaYAp+YYhs9q
 T+PBX3GkO/km4O7diUmVN1OY/+g4EF8r+M/mIRG2A5IalO2UHYhUYDwaByRyfATmZhiT6ehyrMP
 +0vC+jA3j0MJATeSdj9DlFZp8+0K2Ppw8hcDZuvPQRZ4Y7UDEiq4lG/x1mnLT1/q0K5hPwBQ7oI
 RWUJnWrf/9kaF4RMdCJpBJhsa0+ox5yEfaPKWA1qUVXOWVQVt8BGJ5i55hs3bQBeCEPEryoQyn/
 p3fc++WkFID09mUY/wRVQD/Tc0xCVE4C42uq8jseu+IZaVgGRiLLd30I+/Wj8F9GmGpsHkvCBPL
 zwpzHQrN8Ll3HB8OF5A==
X-Proofpoint-GUID: rn2_UfytBSSiCrKV1fJ7dRMBFFq_x9H8
X-Proofpoint-ORIG-GUID: rn2_UfytBSSiCrKV1fJ7dRMBFFq_x9H8
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e4f5e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CEVaGsWyL2Os9Q1K5KUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXynpDDnlt1p3O
 sarWg5+BpIJ+8+Da54QultpM5auyt8gMHKHxDx7fDZ2KrwgN5ZVmLfvlkAYm7ZT5lcAlgDMbr/2
 JdVd0VHtPsShdl1aMVz85lvAaUvu6Q4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
1 to 8 are application streams, 9 is content protection, 0xa does not
exist, and 0xb to 0xf are protected application streams owned by HLOS.

The cdsp fastrpc node instead describes compute-cb@9 with stream ID
0x318b, a duplicate of the next node's, and compute-cb@10 to
compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
0x318f, so each session SID is off by one from its context bank.

On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
sessions held open, to move it up through the context banks, shows the
breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
stream IDs 0x31ab and 0x31ae, following their reg values rather than
their iommus, and crash the CDSP:

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
  qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
  remoteproc remoteproc1: crash detected in cdsp: type fatal error

Remove compute-cb@9, as the content protection context bank is not for
HLOS use, and fix the reg values of the remaining nodes to match their
context banks 0xb to 0xf, renaming the nodes accordingly. With this
change, the same test passes on context banks 4 to 8 and 0xb to 0xf
without SMMU faults or CDSP crashes.

Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 29 +++++++++++---------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..cb196b016add 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -7410,44 +7410,39 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@9 {
+					/* note: compute-cb@9 is secure */
+
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x318b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
-						iommus = <&apps_smmu 0x318b 0x0420>;
-						dma-coherent;
-					};
-
-					compute-cb@11 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x318c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x318d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x318e 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x318f 0x0420>;
 						dma-coherent;
 					};
-- 
2.43.0

