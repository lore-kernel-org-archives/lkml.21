Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917327;
	b=EKn2I4ri1l7w0p/X07Yw9xEfeEH+YITFicSH5bjYrKbzp+YKcE/o3ETYGlB+lCu2kgSf
	 JxSiRzKVxg1OHcA513cXAXSQhDPInfMwxVR1vk8KOWhtVD/HGg4xZH+L6YLDre5CvCqA7
	 9P+zfN9vrCjMEc2ORY1cdg8rtABXF5qu2Av6ljOIRt8jnzWxL7xdmBinlP04ZTMu+PlVq
	 G5jxGt1naHTEQNQhRSkw2rx6rBQPGBuyOpF+IjzwA0BU5ELUvpAAwus5rIyJDSFpCoH6E
	 cG6FgaBKCQJath5xkYKsqzV/SWNZ8wJd1kfDfmo9hhorWuSevwlWM624QBHkif7d66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=uTigM1nFjhliEwhI81IUejKS9VP+NRffjhBZ9ZTWd+c=;
	b=BrwPBym0zxhcnOMImuKXvlVrZSUCJOINGqDfKoXCNCYu6pyHLVBP1hHosWfRtGz8d6pT
	 ivIyR0WHcKhuRXpW6Ia0bES9qgFtSRxZWVea9oNr1X5g94h8P0pnwWarIvRrEOIUtgQYa
	 al/EB8JEZowt1q0rx+Q50s3+JNSKm/ghqOhGTIcKwR7LCHH/vCVTek2UcRFLLwsnEZSkE
	 fa14QtVCLn9l+bwpy8eevBdNfkabcTXdOHlfUyl8ti9YGQuVSfHZzbOLAy3PQZwey1zYO
	 Z7P6V4IsJG8HvgI3cAU0KrTXZ6iD1vovxgkn3m1YT32JDkxlp79zOdSyuLe+x6ApqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=gGdxZjJp;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8793606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8793606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=gGdxZjJp
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46sid2895332
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uTigM1nFjhliEwhI81IUejKS9VP+NRffjhBZ9
	ZTWd+c=; b=gGdxZjJpGdr9msVBXfHeW4TyO1O/vLn7SgJB8YNr9ViWjx9XPJovz
	+hKhlAebVoVIjr5NNQVi1POt88A8Llu3NgoDGwQx4iBXGuRJLmV2LZh016KNiePs
	R8+aVuUMAImP3tXy8Wb947L49gG459OAmbD7Sj28D26G9NtMsf9HOvCMIckixx8g
	ocy6w36n7TzmfRSHF7eeMLhJ/lvSSc40uNGtLIH6ug7EOCoAA/3PS3tYaZ/4eXe0
	ZsiVqbaAicdnP85k0irrM6fJtqCmmAO5TW20ASSAeOMPohsYkn+BX/I4SU+N3g3v
	Y7kmjCy6Kz6qb39R+fvtKAim1EjzDjHDA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jer8m6p6e-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:05 -0800 (PST)
Received: from twshared109330.14.frc2.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:42:03 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 4A7BA3078B58B;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Prabhakar Kushwaha
	<pkushwaha@marvell.com>,
        Omkar Kulkarni <okulkarni@marvell.com>,
        Shai Malin
	<smalin@marvell.com>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, Lee Jones <lee@kernel.org>
CC: <stable@vger.kernel.org>
In-Reply-To: <20261210113055.2110235-1-lee@kernel.org>
References: <20261210113055.2110235-1-lee@kernel.org>
Subject: Re: [PATCH v2] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <179691719729.2441095.9874865780064450751.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:39:57 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX8YUdfndqKc/l
 sT5bfr+0r+Myd3YsUVlutPZYihdm657Rukuxh2kUAv4eD/6BxKKXusf+rPkmlyC1viey5w/fKUQ
 PtMzFFd4Ir4XSOM0tRbQpo3Vo0GGuZg=
X-Proofpoint-GUID: 3BlaRdimOkyX5dc731kDaoPNAOORMrXk
X-Proofpoint-ORIG-GUID: 3BlaRdimOkyX5dc731kDaoPNAOORMrXk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX5tudY7i+Uh18
 tdP8SFUZD0+jm0lFaFcyRxCN018GxaohTu5+YNLIgqSKD6hnO43s394qsH8KvZvUoXea7J4Ma5W
 o2/uMRkPMCltcj5BFrxwHQ0qQTyGfyFq/nrJ97X1y+fSgSaErfrisaYnJIL87IXeuh6KFReKQjY
 NhoYQHayF8reVa+GKhkqRAds1gfjjUV6IweA/qHrVyYzKjsXxnR1cVRJwwpg8Ra/pnL2IEWNOgy
 CLXJ8NankabBAttsDzuQ85B1zSbc+w1MiN2pcbSrhlIRRFsm14oGDaBo3M/H8xzyp4grchTwCHA
 JbgX3Iw7drSOEsEyu1oeikXO5qUSuGXM2YE75Nv1eDM6o+0XqPoUN/sLmecm/Rw72+YZtWnVrPI
 kFXL0rUtMC3clEJHXGisF6Yte9zCujY4eRSRsTO2aCCjr0ouaxu1zl1F5BHc233ORQSNHIHgvg3
 6vWthLxir57hTFXZ4Xw==
X-Authority-Analysis: v=2.4 cv=AI2nyfLt c=1 sm=1 tr=0 ts=6b1ac84d cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=VwQbUJbxAAAA:8 a=YbhGEqFyHPiuPEVDjbsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Thu, 10 Dec 2026 11:30:46 +0000, Lee Jones wrote:
> nvme_tcp_alloc_ctrl() calls __dev_get_by_name() without holding
> rtnl_lock(), racing with concurrent netdevice registration and removal
> and risking list corruption or use-after-free.
> 
> Use dev_get_by_name_rcu() under rcu_read_lock() instead.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
      commit: aaed3d4e89ac6c485dc36cae38a0ff796578a956
--
Keith Busch <kbusch@kernel.org>


