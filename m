Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117897;
	b=O6QzQCg01HGJEiluAVdgIeB1VHTfEptmj4EPC4TDb1VGMmp0EJ5cb9BN6SjWHtJkTC4P
	 pZdAGa9cEANnq2ysDK7skUux30aU/FQFi/+JceG8nZlO89tgz3vaZVzvrpgR/DxKR9A0m
	 FVVf49LukmY+ytm/NLV2z0OG7H1PT1Lrag7uXQVVT1r8fe/IdUtgPkco3Xo86pfwraEAP
	 QRn7Q4bMGQ2g4b+0ssx0ka+j1n0xbvc/ju8eoS2jzzlWmGZKmZpMeZLELDRhDaUGZ3eRH
	 ZX/pvYQWg6dCO1kigwvUGzvqKDrvKbZtAZrU43y6Hr45quCf08HXF21kGh4L+OQ9W9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
	b=AARSrGgZA4hGmAyOF6N4Tw5ecoLFT355slj+/Y/5hIl/0CGkYyvcrsiUbVnVqtPICOGl
	 Sj9zZpSB12IeESNxllrErg3SCdGl4+Hemfcfcw1vm9F05QKw5rSBVnGtU60dqkAN3v/26
	 TjLALhG4slwB81RTlUgrnVOw6ovpejaTHbd9nUgfHCjFBYvbIBEHO6uqrLwoQsJYUD0H0
	 57/OOd9hvZlKMsk8UXApxs8Maeb5w3v2tCGIZ42gXfCUDBBczGHfgImbUBPvgqoSYWbfs
	 yNrFJKQPHMB1nPjR0zRfma8wILep7AMPc/2R31r6JLY76KCNVaxfNE7nixPNAmIalqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRE1lznq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4EC606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRE1lznq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14ttqF742412
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=; b=KAiKfgUpQSrKe8mX
	KwVQ0qjA82GLIFJMqVnqVVF0oiUScnSz6tOMiJD7TEw7T77OWHJ9F+FXijHb+DfT
	AZR1mSM+I5bIGBakIQA6kAYjteXvzVv2I81fSJfcnCL6S+NpCrx8CeRQ0sfsYdD3
	wZuRUtwMWfQSH7hxaBvWJp+JStYZlH9MhD6knr54TRYwnt2Qyo0dgK9P59BS/csC
	3oTf602nIKqPQ/2Tb7FcntwGaDIm/w8uB/sw8Lcy1rqoAvQ3vxCFpClqW6KLUvmW
	npqQ5CAR8fXYwIXD3D3lsqJYQR9L6oBdmRVuh+iVMTc9+r82XGMnWUymL+3Mkn2e
	6n1IEA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4s4h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:38:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3574434a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117895; x=1796722695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=SRE1lznqw8YMpi/M08mCGJ02z0FDG5oWFT0Kxttrk5Wjt+qRjUwt0ReWxlMrBpUijZ
         R2YkguCNJK+kkwwo3xyQma313pwah0Rd+8Rd5WUYuiED4FBXsdjquo5nunNFXsYtG78g
         C3WMXc1TDi8MOTiO8g99Q1crD0yxw+mY6dVtKT8YdvLWXf3PssNYsuX2yIDatkA6pKmE
         NuZ4JfQUI8QBJ3FzDPTO2ohCTn4a+TGJGCuQyZDnkbIN0JtWe7j+EUhhhUiZaR8RZzHD
         bU+/tsJbGFf1arYN+LM7JaMJamL79zYvkw/+XhDCkpLxPWsmmxYTMBLQ+feiXrkRIB1t
         sfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117895; x=1796722695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=XX1wywL2VCfuEc2p1J0ibDaAxgbcs9T4a1yuQCUtN2weO9svfd6xqUlsQgZKUk2DJD
         LhAfOD5l6JmZKHAsakYOKnrkIUETr7GjG4dy8PQ2piRo3rYRKxuTRHC3AX+NxChXnXV6
         tDgw64TB0TUgy+L9yZzGwOgvK8noi7u7by/1meNf4qE8lhCybgBmQiUthnx+jOsSXIsx
         H/rcPe5FcqMYeJWbH1BC1S2+HB8398+ZatlbVm62Bi9vYIJ1/xGDX6rcBLOlzTykd1+Y
         Nv0azTUyMMoEVoX9X1El40676eSV9PnLymBHKeaG3H5mhTVRCYJnlLxosoDfXbS+0S6P
         5umQ==
X-Forwarded-Encrypted: i=1; AL+hErFGAOcVQcVNfhkd2Zn8ktuhPQc6+KI/c2VuUdDaP1ZZjZ2xdjg3uAPvUhVqekdGSdTWzpgshqNMseIgB48=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1Q3aJ9fp7+zSgalMZuZ4phuxqASY3QCGEADClDR3GKRCM2b0Z
	lB3nE7jVqY/4upKvJHlC4RaMlsxirxeaXQ9v8KN7HEsorZyEK8/rqM339NfW8yWLUDmX0corIA6
	voig0VbA4BcFUj9meFDCrO5Ba7WJnm11SDomdT4YnHfba5PCuN1fCze8jdStv/6e3kws=
X-Gm-Gg: AZFdTZci6rEb3+OXgN6kr1SHITdmE4EXvjgT0fes7HPIaoc2el4znM4WC8Z6qzbbBGY
	SWdRRNCcebFYMIkZ0kYkeqyN9bz4NC8DUVJEUFoZ04Qf4r0EavElF+prNvPlVp0m4j4Xv2lkB01
	Rp4UU/QhT4t/vgqyjEGci+8f3tiCW0Y+56V9o33+QsJ7HWzvMKRKacXIJhJ1e0IfcootxMrEX71
	pWuiRclZ5nsHK4i+lbrvnAfjXX7kGpnPo0KmFzHVh3ZlwWAcahRLqzLqvsorAGndPi+lA5WjKHw
	TTzEpyDzFL3wbdfQ+r0gCTkv/7b7DPj6Av2hre7+pSm6x/wMVgowMnSsh1CzdYoq98ho8zSUvnf
	B4jG2tDEg+l1PEvm7fu0HasaG7bKxyz1JwKCAMTEHcrtNLLOAxvaAv9Uu0B2UdwLJKD1G8FFGUb
	/9/aA/mCA=
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364596a91.56.1796117894719;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364582a91.56.1796117894238;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:13 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:12 +0530
Subject: [PATCH v6 2/3] iommu/arm-smmu: Enable contiguous hints for LPAE
 page tables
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
Message-Id: <20261201-iommu_contig_hint-v6-2-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1087;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=0dTCZyn3KmGhOfTb/L9msZ3A7LqbRFYQK2yLu0PHZ+g=;
 b=8cA91RVWHcjPEdEU5BkdSF6+gmGF21UZfJl4aWsn5x3x09us3+zRKFjKSzSzaYQti/+r7C4Et
 Rl0XEHEDmxJCydNum1EDURm6IYsbcekwqNYHwjEKjUtDbnju3A6u9T2
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX8KxfDZXDQoea
 z26mMsQvQPZm1HfasnUWH1OKdRHvmWzc+2EsVbNYbOSd1Zkz9RDk7WDMolKqMKmnz/q6R2rk7GT
 o27LT3eEcVZyq7Nd135czDtLM+EmhMEhcgacJm7txc6Gq4eIW6xKdP+CpillFyMawafTgUbfY92
 1BnLRk8lI4Cm3UjAUuKMrZdHFyjl/4LMF+Ij/2oEsh/sVAC9P7nNXZePW/4AMvO0tSHnDjU+aZc
 YzL1zFbikKwPqnoOswIcXNnLuIZmOc8zJF0kmkVm8mXqVfsPYPCH5kXZAzz6J4MBdEmVI+hUT7U
 CqTzeJbT/Yjo9P8lfAWJ2OAcaLZuU91ufwGE2vzbFCbOpO4xuKy+mW0szyc+XF90CkL1DPkSs/+
 arFi8PE2Dmf2QQA6PbgEsG8mRZNZcfbw+uNhfELryvJDLKyOu8OwAyUGE+UY+cDx8kODZFnlRq4
 wnXGdw2T9fMJqp+T1Rg==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e9587 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=KX8Zrc-ST58giZvJJAAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX5pEACaf6oHvG
 oqmOevK7cFcaZqu7yehm8iPrXSdPKgM5TUyXHNPB4KLLbqAqyP8qIRql/ucc/qAQvT0UB46gHYd
 XH/AEC4E+pdelDCcXWIO8LxlB6Urr8Y=
X-Proofpoint-GUID: 4YHkst9_xDPqfjeojOWNgIHEtMZ-qANA
X-Proofpoint-ORIG-GUID: 4YHkst9_xDPqfjeojOWNgIHEtMZ-qANA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for page tables used by ARM SMMU
v2. The LPAE allocator derives the effective CONT mapping sizes and
publishes them in the domain page-size bitmap.

Restrict the opt-in to v2 LPAE page tables, leaving SMMUv1 and ARMv7s
formats unchanged.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 889a0966d36cd..070804139f8e7 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -822,6 +822,9 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 	if (smmu_domain->pgtbl_quirks)
 		pgtbl_cfg.quirks |= smmu_domain->pgtbl_quirks;
 
+	if (smmu->version == ARM_SMMU_V2 && fmt != ARM_V7S)
+		pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops) {
 		ret = -ENOMEM;

-- 
2.34.1

