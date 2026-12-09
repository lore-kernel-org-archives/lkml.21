Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837420;
	b=Lutsbak6UezFjpACtu+QrrEawxSE2LH7Eed7mtdoKU7CAgMHC2s8f9Eu601OwSs4BgiP
	 7VVSK4WJ5oth0T5Jgjzry9w98oz1Hd/qMPcOrpXHN2KtJmsc3n3hDrTQR3QonNdlmSwgH
	 tQeSYATXmPcw3t8mRX9P4dWKpuETAmn3ojeAcljt8qqEz8Q219MZjSsgdsItQlSf5UZsK
	 wMaHF9aCMWCIgXwaldQysQu17FGIjfjcHmoV9P2pZPYMQyCBSsuOxDdQWeyNcJ9Vtn9VH
	 7Wn494Bl7/ksP2/1E9DEebly8rfcdTtniwPdkcKPCOUdvib2s+VVQFbO4qu5S7yzYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=ATnBfz1hBOOAz9ZzbAbCLP+ZFThEymXF4mSbG/2LJCM=;
	b=UkLsIMt68V+dhDW16zS3FZL9IFUVEL/1C8FyitJYleb9+loTBHxOzamphs+djqoLA82W
	 N3jhy0IFlf3owRmWpsBAmwg2nBpDsDChFUbXA1m7RZjoaowMqpR0+dHgHLltGhJHbJ+jm
	 UnAPteO1RrHSyNHvy0fhksi4nvNBCFZZ8S/ZL0h8+wf5RQGsI4koy9ldtB3QUUfBD1i8l
	 CT1nFzoMxI7SKRBmb8K2ENvPTXafaYQcqkT/oFS6XfJUO6yykKhQucNr3GfErIKBILiZs
	 +PDX0SYl25NwQBGNO/rJNv3nQLD/X3HepbGvM5XZt8p0GXKJ8cn+0aS/mroQaxEo1RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ij0rp0sC;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0187606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0187606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ij0rp0sC
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FmUhB1098433
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:30:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ATnBfz1hBOOAz9ZzbAbCLP+ZFThEymXF4mSbG
	/2LJCM=; b=ij0rp0sCsEtz/xAXQYM2yzIBLnHwiSbSRhSOalXXN3GBUW6UeIZKW
	HlhUXV9GYkmWJ0oy7fvom2tVQwtUn8vehfjcVDIrwtYOVXVnAfPg0FPjlT3n2wJN
	tCb/2RfIQXhDInQFQUrAvi8Fy0ajnFbterKqTg9133BpwCZcHfhxCNGNsEP2zbCb
	Ef3A60L1jC0icnbF3/10n8j98WC+4/6ks13md1SwN7o5c6tMagSNj04rzH9XcdNL
	0qCj0QLHe9AMhibxSEaBJqZhlQXcAouOjHU1eIyvB8xb5OMMjqxng9X8L7BYKFAB
	VqyzmqbCzWCBnYLTaqt3k5/B8PfQWFaqQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6t4evp-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:30:19 -0800 (PST)
Received: from twshared25717.02.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 107C2306C806D;
	Wed,  9 Dec 2026 09:30:11 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Chengyuan He <channing1ne@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261105134526.95382-1-channing1ne@gmail.com>
References: <20261105134526.95382-1-channing1ne@gmail.com>
Subject: Re: [PATCH] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
Message-ID: <179683741105.2800798.17273015005820772068.b4-ty@meta.com>
Date: Wed, 9 Dec 2026 09:30:11 -0800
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
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: MAmR59viSDpPAQYy9zEFYY2sxvM8r8Pj
X-Proofpoint-ORIG-GUID: MAmR59viSDpPAQYy9zEFYY2sxvM8r8Pj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX/aHE4xa9KHif
 kablabqLOhg+oSYufSbSXF0KgmlQWzoK3kh9jozweZw+O0da2PfTBDcwQjFpZtQ1HlG16yKStuV
 ST9nkXPlt2LpgEhgFMYQCc4tR1C5kSg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX/RJof9YM0t4f
 Vj5fWhEiSJYsf/YYlew04pFq6AMrmMuJlMhEW0wUKu93J3lcXTcieABoFrkTNeXX2yd04+BrvE7
 d57b3tbu9QpmZLpG8xOpqES2FqpiTF6XI7ro5mzC7WKb1NS+gEkUQw9m1LF2AR3ci2opCIOpMfK
 seIMlU/kmrVprRVhvzKmPcsFsnGsIdcBNt627ZdBPqNaPpKTa2ftA/n01ID1JTUUTB6VAnnPjp6
 QqEIKxu2rKDy9VTUV//iMPyt3yQRA2NXYkezws+xIFytWypN5a/MUU3OOptKK1uonloLb+WK7di
 EZDUr2teZCe46v8q1LPzcDTMl6Qrt1ZyNoZNkXiYWTSTKDrmbqZCAgku9YJpJb++e/mN5hr3ZfN
 SSdrCYroxuPInbLVoKYlWbjv7gub5QTZhNivrm2l0IblKZALZEcJkDtO85WC+LG/LUwE/RRgZAW
 L9a2xLLuek+VkhJzorQ==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b19902b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=mHUUxlKURI-1Mq9GRicA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Thu, 5 Nov 2026 22:45:26 +0900, Chengyuan He wrote:
> The SSSTC CL1 series (PCI ID 1e95:9100, e.g. CL1-3D128-Q11, a Silicon
> Motion SM2263XT based OEM drive shipped in Dell laptops) reports NVMe
> version 1.3 but fails the Namespace Identification Descriptor list
> (CNS 03h) with Invalid Field in Command:
> 
>   nvme nvme1: Identify Descriptors failed (nsid=1, status=0x2)
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
      commit: dd4735120375a9720c07313d5f7f0b60ee2831e8
--
Keith Busch <kbusch@kernel.org>


