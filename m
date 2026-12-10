Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917326;
	b=39UhCwSSkCCdCLvBDEoH+eUhiy/6IonPKsUM8aWaGzatlVfgSfAEbyvPidn3/2nE2wE0
	 BUprqPQ8S/6ZWty+HTpY6goUEJFgbOoPEonTvR2KTOPqvF5T4WxXvk/HJQsjeQauGKwGs
	 LzRntggAGelKLrF2ldWO1jJ6ojzR3vfJ7JFI6aNWTXujHez1to1+lGFm7HgFbPxzSB2d2
	 Z7UejrOIUP54/Q7Doyc9XyRcbQSZ+J8IpSfelFxGeC8+eK/ZT+lbQGrQDJgB7pHc7HNSw
	 KydD9jrA8GtU+YKdX8Sre7ANPnFUm0S2M+LDjSz7h9dJaTO5KK7xGxr7E1GqKSrktpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=uwSeWS+55lrRPz4QwW2gTUCdcYy6Ql9slqzebzX7XcE=;
	b=Le7PP1a9Mr65c7po/QUUUnnpG9Lqwxlctn6CHHAEaJWU3cWe/9qLXdf+PAChvAvr3Dkz
	 G+xA0Y5PojcPh1eXdig7MlL9iVJq+wjIvxqpdw7BnjWJWeEwxHiKx1KMElA1K+MVkHfG3
	 1pR/X6BYnYQmwfkE8ddBrsrUew5fQpLlODyBaNoq0IHx6QsonYnpRDED+NmWk6M6iG/77
	 /rx2cUOF2xdTVxLOLHkb+H+bLlsilWJ133YDMevh1fIe1zf7KO3E7qhLfo1MRRRwDVrn9
	 dIexvwqcEXBNGNgxdOr3VWIMIRRMkBJslRiUIOYHIDauBj2lykMtgERKKGhWZzcIWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=N6HGaPXi;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E670606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=N6HGaPXi
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9htER3484288
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uwSeWS+55lrRPz4QwW2gTUCdcYy6Ql9slqzeb
	zX7XcE=; b=N6HGaPXiJNRx4tsPnRvBKafuiqFWe80arFZQs8XKDjmVkYn6e4sC0
	hZQfmq3EK0Dua4OIwKs1CHyzXwzg3kaqf49pIgRP6TRq5J+IqRKeThc4u3zLAPei
	xkdYDT/kEj+fRR0QHDu9TWq7rbGUJ9ZWlAPzmFaIVhzMJTjL9efyUzhEiv6K3Qan
	tPCjtWTDPKBowljezNVfJVuyXpQL/fxsl6mEcZMTg9Mk1q4OTSGjKEoJRjyHP+8D
	Mr2rg3MNqPgkfLSrsvXTKff+1Un5RPwmyX4Xvt9M9510UA3/f+KyFYZ7ZkAUajJf
	y9TdePSJNSz/Emhg3P1asNoakLPD/CVcw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq51u0k-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:04 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:42:03 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A5BEB3078B58F;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov
	<security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>,
        Kenta Akagi
	<kenta.akagi@linecorp.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <gerencia@idkmanager.com>, <mlombard@arkamax.eu>,
        <stable@vger.kernel.org>
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
Message-ID: <179691719767.2441095.4906558663468609055.b4-ty@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX8+tdDuss5CTS
 VUXeMAEUJYj4m80IUslNDMgVYgNdZoMiCOE+17hVTf3TZtcUzxBxyJQR+mYae3CPuttjDyqiGR1
 BQbD6cyF27LKZ3DM1fI/q78MfY5fr30=
X-Proofpoint-GUID: E62uJpyz-TBzlYn8KA5K7Zf3BQDqlLuZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXyOEy7s8I5/nn
 t1JQmlSebKRCXH/f2ShRZVE2a3s2G8GgEBhVOcBIgd1srsdbFroXpdOTF5KLnybxEqWQxQaeBs9
 gSeMqEJWBHPG4BSWSRHn0ZeBTlxBlWMIo1r/JhceXQgwOZL1YWhfPjL+zgCQjclRQi04KwY6Nts
 NdRctV/lObVW9OczIoLK1oBLfP3vBInBFPlbTKQbaW15TXzaSMxOVfcmrQt2onQe8HMwhPymh7f
 OHKNjfyRqmpaxVbEmND8y9/ZWd+UQAJVQd6fRTa+PAFlU+VKWY6SFOZBDKQuSwSUnHVJj2fXiSP
 IqjTM+0O1DTsfUIoFtxjHjD9HJp51umtDxwOJh9P68KT+vbOF97KqadUfEyPFIsTJPfpP/RSalP
 y7itIud7ajg4rbgw5yLFayHj6L7KKAyPWkwxIGxmLkP2+4GqSxRXEzjnrMDazL2ABQLVlZuHxr6
 RjZxy1Kav50AAQ6tlyw==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1ac84c cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=CBFZwF10tlfuKXHu7fMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: E62uJpyz-TBzlYn8KA5K7Zf3BQDqlLuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Wed, 9 Dec 2026 01:47:12 +0900, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.
> 
> The limit is unchanged at 4 MiB.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
      commit: 088397ab85321d5b0711a2173e5788833d712d2a
[2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
      commit: b87eb5cdc59979211a5d3047a7bf066f46a42110
--
Keith Busch <kbusch@kernel.org>


