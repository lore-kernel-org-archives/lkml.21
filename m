Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917210;
	b=ScmZLBwuChHlDS0sLmdi1xBLCsoa9BloYHi3M5zRcLBKqtBnreRLQFuo4LHkb1xvcSHn
	 nfsQDg0W+n6UVp53UhBLR97OxciQ8PqrS1hHNPlKadb5XyRJRHfgE1SzsQaAsqQrb8RYX
	 UBE4fT6U18qSndnDLblHv+CB2J82qxP7PglAZorXDPISL57yTA4BXXh0CqkngbNc55/um
	 UItJJ6HY1lpzfjZG7JiTyWoVXTBUzX6m4qOVFVz9mNI6A+xONMEGU9GLJa7YvsCQM4Jp1
	 41wC6jSAN+xJ9YFcq8pIz3mGl3HEtDehBBsrTso99PvEVL9ROB+VTwBkh9lHVdPjhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=xTwdvlvwZR3pgROEFBV8hBzcAYDgk6sGWik0oenmvL0=;
	b=eqlQgKfrgfOxNXx462fc1NRMf08U8tMEM23doC2hBNWtC5sTbS+YnFd/LB0a3RqZXZ9e
	 /b2Xr7d7so7WFAGVEssLq2BQ/oeNKnF6EJ9qkt3VUcgxBIe2kloHv9P16/eRqyFTWG411
	 6oDxtqBophKjSBhgGdi9sqBOFSNhre9WpKXVxMU/buUusqsrcw0d35lntmCQDjwK3LO7R
	 ZfTw/pBhjRn9UUijETE37aH+B1et9NqZ/WmJPqU+PSp2Klud7ggHuEhoLb17WHl5I21P5
	 /LP1KkpYMDztp7beryVzJE0V6h2orTAqWdQwlsIEO2n9EBhedqBVLJEmm4PD1/O5/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ldlZRAaH;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A65606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A65606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ldlZRAaH
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA47RGW1029936
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:40:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xTwdvlvwZR3pgROEFBV8hBzcAYDgk6sGWik0o
	enmvL0=; b=ldlZRAaHFtBcvadg1ix2cE3JfH8mIOWZ7j2mXupzX85l41U4PAm7L
	rjzrw4ZsC172JpZa/KHPqxBwLQINEzmGFJqsaJ7xUHDHUVzskn2W6flzyN/T+fHf
	qkRbWec0/IB8h+axT+5mJmW40hi+1XNZqyzVMXf3m0NnLYe76tY/p30mZx3fqs8E
	dJQbeykd/Wz9CuZ4DiX0lIh2QBpC0gRMIjCuq3ivWY0Su1KrZkK1TiMJ/mUJSEQV
	9e8R23XbzFkv7CSwCNPC8HRTsdgg2fYn3YqoDcPH2wNkvTBfO1/w1wnHomZLxjPE
	rzN83txU1bJDuMc01v5Ki15PF5GcUEU6w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kbah-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:40:08 -0800 (PST)
Received: from twshared2552.02.snb2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:40:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 80CAE3078B5D7;
	Thu, 10 Dec 2026 07:40:05 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Bin Luo <luob87709@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210073533.497-1-luob87709@gmail.com>
References: <20261210073533.497-1-luob87709@gmail.com>
Subject: Re: [PATCH] nvmet: serialize ctrl->sqs access to fix UAF in
 debugfs
Message-ID: <179691720552.2442132.15156854513129409194.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:40:05 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX27BrGRTWMQ6O
 cnezkexLYha9lFKIwaRDH/ZkvFmE1wOziJg/8Zeycrub86gI4b10HBN6vHFUyZA5krdx9HMtLLo
 yNqKgKYS0ilehMGakR8Uwrt3ppa4e/6e/czZktxhs2EAPG9mBu5BdylNgZPmPr8EpbRR+cZYWrL
 xscYW5XtuYGYugERjh1z3cep++zAE1ieH6PQfHV6UwUVw/zeW7t3YR28BYeimhsNro8fPvVAmQk
 N5yRRZgPi+E4klZlJn9C+BiffZ9y98cOzcqvGmldQ8Jtu3SDIVZSLMzgcA4EXmadYGugQnOHQd2
 r0FCuzy26eJ7lGC8cX3bp8f+N3DgG+A6ujbmckIp74deczmpmzOP2eL8ZTsRkMHhmVsMoeXkwVe
 Oj4VFABu+tYdE2gBIDJZZw4Ot2yCF+9FyFzlgJusJX3X9C4DX37kWccDd03sWdy7DMM5ZTkfUG8
 qSbTCVnfGrXoNna/rAA==
X-Proofpoint-ORIG-GUID: MLJu3TofraD0KXvmPvBkD547u4layeZb
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1ac7d8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=x7s2OjImhwJd4jsGjIQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: MLJu3TofraD0KXvmPvBkD547u4layeZb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX3acUb7ySONl0
 IPMI+mlfA7gIOEo7pOgIjyRFodFXmV0uxg0iBsH80k/Sn61OFqdhgILh6iN65BSCmcU+DIgDmWo
 yUqicQN6y1exhKJAMdYm7yftMbFfrBs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Thu, 10 Dec 2026 15:35:33 +0800, Bin Luo wrote:
> Reading a controller's debugfs host_traddr or tls_key file accesses
> ctrl->sqs[0] without any locking or queue lifetime protection:
> 
>   nvmet_ctrl_host_traddr_show()
>     nvmet_ctrl_host_traddr()           /* checks !ctrl->sqs[0] unlocked */
>       nvmet_tcp_host_port_addr()       /* re-reads ctrl->sqs[0] */
>         snprintf(..., &queue->sockaddr_peer)
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvmet: serialize ctrl->sqs access to fix UAF in debugfs
      commit: c2bc2cade9c538f955ccf72c530f3bb9cb0d0abe
--
Keith Busch <kbusch@kernel.org>


