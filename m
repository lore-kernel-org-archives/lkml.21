Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527977;
	b=ku+D7QfB5W8P3pm7yxFeB/w6oxC/M3kV/5I+fEIzFEejsSG0Fu9pP6Fy9ZOikmm3t+X3
	 1dsFtp2i2cekTpIpW7tl8Je60rV4DsY4IBm9LFzgAIJjxLxyD/tePw/QiSp2dmZais3nP
	 uRWK41BxBLby79AjdHyDBfymXdkkx26DN/mSA2ihxLoFj1VaZ0DaCpN1iWS8RVNb1H4WJ
	 6FaskmkpBn3qp15etVop70KNSjMBoweSBqgTAbpmj/SxY21D21QHreGouiXbGNcxYEkye
	 OVIGWSO/xTswtKuACK6N/5YvkS6o+Cwbbzvy0uM2ZUdDyCmwxuNnrbnQkw7pEhVQWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=qf4MvSEfJ4qqo143WDmjhs6xBSDlA3IcDyz/a0FAiro=;
	b=tKBjtr7lRYIWPF3MyvgjBz2jcqq9eRX9Tm9XjYkuIe90Rsm8/IieyyN2LLKIIcP0ta5L
	 g4zvsORhNdAFzSDUzNfUMW6mUWzz+5idRBgQDPVhurJEAPb4jsgyzWsiPmnf22vCdbZFS
	 6dblugCTUpjufTNsTk9v9SBviKVMpsunyw13cViodM/dq3Pu1mq3fsfmLN3+93ASxl61f
	 vEsCiF+3dG3Acl1I3jNA9YUqTY23XIgQKm1j2jz1fXOyHnSZHmolC9AwgtkAMA334KWoA
	 OsyjH+LUjuqNHCqMKKQ+n/i0kGquTFqrFDBG9K3uZtuUGwfryLPuORzjHfY9JcGjTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiyvWL42;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B3E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiyvWL42
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4Mno4096635
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:19:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=qf4MvSEfJ4qqo143WDmjhs6xBSDlA3IcDyz/a
	0FAiro=; b=TiyvWL425va+zqpBr/ynwsbew+gZtRD1wJfnDZTvIaQRRDRJOq/zC
	LHe7a32qydHpxSipK+/PpVpzePZEWU8Di8EAtZR7Su5xwWk24Z0mk5lgNsjQ9mSM
	XxgDp7riBO4ZqrtPUDoF1xa8B9sCIT7g6c1hpvQ97d9/wDHz7KOODAZS+YTQmzW5
	U+eQtpBY9xvIotNVy4xix1LJwGnegGUnc8p3PqoJQgDD4xOYpK7/F5Wcrl0m+tsQ
	eChevq1dl7o00AiZVt7CGKrY2NsZxiSddODlFaIj0zRPwKXkaARUrqycvGrDGfqL
	aj/YMv92W8FAOMaYYdD9m6pqDmzX853NA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jkpxd36se-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:19:35 -0800 (PST)
Received: from twshared14484.01.snb2.facebook.com (2620:10d:c0a9:76::2153) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 17:19:34 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 0021430D7C009;
	Thu, 17 Dec 2026 09:19:28 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>,
        Hang Zhengyang
	<hang.zhengyang1010@gmail.com>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Pavel Begunkov <asml.silence@gmail.com>,
        Chris
 Mason <mason@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
References: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] nvme-pci: charge dma-buf map memory to memcg
Message-ID: <179752796898.3691346.17050211524756261289.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 09:19:28 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NyBTYWx0ZWRfXzvKcFOPtxgz/
 q0zkhBwgoMXAofvCcRJDQ5/GYXSkUNt3SseXLu0dv4vU/zflFM238mRLtEFsYX97jZMn2+hCLiI
 HoKH1qFQugnETVmPcw2wdgPp6Qk7AMriGSqJnKbXQ0Xb4jNewQ7ekupkzFfGiuLmRWAwpMpzcEx
 Luc8kJznALxBx+XI0ZgUTi20MG801sDLY5Dj5pP/lwm3KUybRXAOCk7IbanNGZvIabkhmt0fTvb
 T5FsGnRFzQRnHJyW4/CXwNu804Ic48r+PSJvKTcW3Gct27KoCK3uw2YcY+R048rqXU5o22j+Iuc
 b1DPUMemYlr9cPAn4wMCZyJ66rYxuiqV5d6i8BVRfM80/mt02rBSyOKgheR2PO6D3J9O7iTysPh
 u7T2H+047Y1YnP1i11UOkhEqjvAz84BjzAadhtQ+ZdN0vfPL/io7MmOGHmU8DytiOJNZVc3374i
 9wIsafbI/NwpNEbYpSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NyBTYWx0ZWRfX3/D0GvfgzLfq
 SUOSZeOXCamfjgSxGvKXA7TbE+ucejrOMbmqZj4HqYFdLidGcQS9SF9vlucsrEDhzBmKSIjSh7R
 a96WDbzRkN2XBDlJT9O8AxBXV4yW568=
X-Authority-Analysis: v=2.4 cv=a9+lZkSF c=1 sm=1 tr=0 ts=6b2419a7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=6xqKMgoj_1s5vwRuh5QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: SDec3fhwBDB80tDC7JiaJcbesA_kLGL7
X-Proofpoint-ORIG-GUID: SDec3fhwBDB80tDC7JiaJcbesA_kLGL7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

On Mon, 7 Dec 2026 00:52:19 +0000, Hang Zhengyang wrote:
> nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
> of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
> own map on its first I/O, and io_uring creates a context for every
> registered buffer slot, so a dma-buf registered in many slots gets as
> many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
> map takes 1MiB with the struct header. Registering one in 2000 slots
> and reading once through each took almost 2GiB, while the cgroup, with
> a 64MiB memory.max, was charged only 5.7MiB.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvme-pci: charge dma-buf map memory to memcg
      commit: 51eeae9c13d686c90cde96159302b5c8b959b523
--
Keith Busch <kbusch@kernel.org>


