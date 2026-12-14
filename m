Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267383;
	b=Kmnc43tb3IhGRwvQ6cwvFjMmvcQTqwUYNez/4CP6ID+8orNsWQMY1kanL20k/OslmNT7
	 IUyhD9oJvGd//IqvJp9ECTBCJssLTOXkYNJaqjr5FAQ5LFRn/bjUgoI7ZwYF9hDyvbLST
	 d306ArZZvO797b8Cfvf45gDzJVb2W1IBLL8AS06yLZyVzRueyCvmiYusE34rxR9miW2bJ
	 VShuqYRxrgWUdqPU4zEysiyqXOzPAYV4Bt5/4kfXSmwaJKdptLv0bC2VtKhV0Yilr7W9o
	 xYccGSdBpv+Ap0vsa0xbCUllOm9uZQkmo/F59cDjIakb6JE2QE3tfRR/Pp+1fwThIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=c8RRVq+Nr9+Plreck0TNLKHLz01+bvjukfpKUB0kEj4=;
	b=wcvsq1Fdqwtgsme+JIbZyITSSw4mOLiCOoNYQDFIgV+1sgtWPnXzYRVIlqxiyYT6PkbL
	 VT2hyHOEfey2TSejOchxJWdfKN2EJB2TdDUD7FawI9eCqP0aNAAfSxLebqG8KcMnZK12u
	 cHG/uVv+9f01Kw/vnu565K9Paz/Cl0e7jagN3n/JfSjtU7tyAe0yhndJhEaeVJtJvjXYP
	 X5ehd4waWkZq8M+5cCqWoeT+plQZGFQThjfDPzZF5g/oKnP6THYtZVRqGbFLiO/G/SWei
	 RSHqqrr4uV7Z2g4mBc/Q0lWZ6JhLsJnuLpiYceJYVt4ei9O4b+m++OOjHHVJ+oI9yNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Au3/M6ij";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13FD606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Au3/M6ij
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA3qa2978970
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:56:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=c8RRVq+Nr9+Plreck0TNLKHLz01+bvjukfpKU
	B0kEj4=; b=Au3/M6ij2NWlv//9GYLRhHFKBqBG5Az4sf4hOdr9hCD2/ZLXMUKL+
	ddEpu1+8nZjNdGevLWz40VSgHLLIULXyR1CNYjhSX4FlSM1HiE7b4hg9DXs7sfKX
	xkQ5qNiiMS1VESGMJs86SMsmnrJFAAAVy/vXwn5VouTPYeLoLjZz+zKv7v57YRxN
	AOqgEehHfSrq1KdWQJdA7snSE11VkMh5nXfn79SKqvP5lUp7mCx7iU6npAF6i6e5
	ojqQuBerjeOd4Y4ds2A1tJ+Bgpq+ZqNT7/l0ikk7YtAoF2awN+dqVmn4LlsHpec1
	BbEGF6wWZHv4+G3Ii187y391bVaJPw5Ug==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhu5veauf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:56:21 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:56:20 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 4345330AA4AA9;
	Mon, 14 Dec 2026 08:33:47 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261211184454.74089-1-bugs@stellman-greene.com>
References: <20261211184454.74089-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
Message-ID: <179726602727.2108814.6251388066781646322.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:47 -0800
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
X-Proofpoint-ORIG-GUID: OTkoLyIrDKS4Q9CWclbjexewnYetaQYT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXzWEOp6qqk4NL
 6iidE3jQqNpxXjr62xVQeYJcqUdaBtGqhQCaayMkP9M3VZCFS0Jx1j1tItbEVs2dhra9TjrDmvh
 zMACqB7j0MBnwneHKZRj04/zIHFBleg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXwx6lJuHFlrbM
 CVcx93ztFwN9WYC1GkwJKhxedNc47gGh3ua9pK29QHRShzE2jJPBw4eNBWKB0RntmMSGWmVTMF/
 yGwgYplpVQwzDSbHeG2GFLQajVwI5yN56+FWzi15DfdCBBhFqfonX1Ji9qXNShRXYTWEiVeb9sn
 9BeurUp7qv6hEpZ6d/HyI/HwUe1JolqXCrWbic3p/GoedumCZ/F+FRqf7rS6CpVfyFMrej3O/fK
 LXl9KZuNL337HptL4P1+FipA+jOLQbCw+81l7Cxwnq+Ruu+I6y+vKh42Vq9Rr34EVTXqf+FFztG
 MZvctkJBV0wypu+vwxk9QRCn2aiQIpwsglbxijiFY58ouYlelVKuuF7e37boHMG9R+LEbffO+Zo
 TXDnLVEDlU7upoe9QJMTmFgmDoIy3tVpkoOmiCaMPx3JVLlWb91u2KDQiy7Yr8EMEQodKyMk2RQ
 SQffaqTxIKubIR8m/pA==
X-Proofpoint-GUID: OTkoLyIrDKS4Q9CWclbjexewnYetaQYT
X-Authority-Analysis: v=2.4 cv=TYUDJhQh c=1 sm=1 tr=0 ts=6b201fb5 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=B0U2yt9DQcSyU_zVC2AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 13:44:54 -0500, Andrew Stellman wrote:
> nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
> queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
> to max_qid. A host can then send a Create I/O SQ or CQ command that
> indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
> also lowers the Number of Queues reported to the host to the number of
> I/O queues allocated.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: pci-epf: cap queue IDs to the allocated queues
      commit: 3e77599ab27830de8254ae9cb5ef6baea7553e88
--
Keith Busch <kbusch@kernel.org>


