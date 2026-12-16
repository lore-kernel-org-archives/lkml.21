Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433245;
	b=VZglZbS7DHDw2pstO1FG0oxGoJdzoiijYcquxa3IX1+bGvTJXfPYM3i4QX6+J3bExGL/
	 9v7B86cpgtlveL2FJ/ew3agqUnl6C9aHY+k8tpMmI0/hd3y4TBXlxOfYpxvqOHNI5y3NM
	 3o07lWUXS3+GTqyxkjiBJfcC0TklH4n3P5h7j9VLoRUyUjQEW1SjSjy4yU1tCBfH9KKoo
	 7S8567uN+O6p31fLKQKeFIHTh9lR/ot2TPdwfT2BddOXhgph2fKmX3M76CbsuTkU6KT6u
	 iTjLInQsCTzk+5IPljzi7EcuOySVKij3/ap72eeeYjAWSMZl4wh+FMj+3MFf5IgHWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=xGaoFtCHrWbJnYlPQuWp6Nbbmri1TeJamg4cQA4Ozg4=;
	b=J4/OhkfSM47zJzHZZd96QOA9xfBBHTh6u5Zao9YjFJcuniHvRz+493ZlfkmEN4ydJ2kI
	 ++vWLhw+uUwrKT5DTUCiODWGdUqayNlkbU/9zELzxhR6mGoWlR1+yWCcXhVsZ3Q7Yksco
	 ON227Q4E8y/jxZqRFnQIiJ3Eb6SywXNmo3hp2YrVwcvdpi7nwExAoTQh3mfOjlYNxzvkQ
	 toCPRAsN/HAZQPHB8J9j3cvo4u/er2JozAW4f/oPY4uv4eVvwUOBVWhDwZun6FIuX6f+U
	 CjqZE7KaeDacQUb6fqGgmEW1kpRyAximNWdg6Xzbq0z85L5mz7l4TN6Om1+5pgKx2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="cAYo/D4q";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8B4606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cAYo/D4q
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcUFx1769097
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:00:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xGaoFtCHrWbJnYlPQuWp6Nbbmri1TeJamg4cQ
	A4Ozg4=; b=cAYo/D4qP63IDByJxTSl1Eclj3cqtBaKaXlV+SpawKyln2S02R2WX
	0Oc7XpZEHVG/sNRMDapjYJXuBln0+w4ONY9HIVVGdbWejuufF/nRhZ3jl2n8s1Cb
	iGSBEXG0Jx7o7+a6mPr978YfbFm9D7Egw3vaA7AERD5IV5Cmy36CHtYdwjaD2BRS
	JYi3EoQYpWq9cQDbfb3s1SvvVGi98iqb4+QLT+t+CEYqvBN/6uTimZG7JuSNG7xA
	0PK481EclE/+FUctd6YYahaZ83UkRx3ZiNaax4NyA/qy4FB6nYhtLv5kEJ3rjnZ8
	33LejngDSrkdgmT6n1TMYxwWEoGqoHl8g==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk59g17hm-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:00:41 -0800 (PST)
Received: from twshared77365.15.frc2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:00:40 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3A50730C84F0D;
	Wed, 16 Dec 2026 07:00:32 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
        Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
        <linux-nvme@lists.infradead.org>, Chris Mason <mason@kernel.org>
CC: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
        Hannes
 Reinecke <hare@kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: Re: [PATCH v2 0/3] nvme-tcp: fix data corruption after a failed
 send
Message-ID: <179743323222.1641425.16970102512866919120.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:00:32 -0800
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
X-Authority-Analysis: v=2.4 cv=cdhHPXDM c=1 sm=1 tr=0 ts=6b22a799 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=5vfRE1vtkb8izFatAhQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: lUyAcWERZajWRLKCCft63UHuVEkwDAM6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX8Ivjqw1kiRZ7
 qCMsB3jJrC6Bx2fBwZXqVF3h8sTpyNF3/giVhKnKN5cEvdeACloWu4PvDd+PMmPzcUvmi2xHXhx
 o175qS1Cf+6eAmFy2AB1dYSULLgT0e3kasP2ALyPwE471IBkNo9ee45fMN0GTjHtAqI/jfqW8w8
 J56WKF5j+sfUyZZ1mT1TYYwYjsZmgzMBN5lQFNqUvIA4tpvU2eVSqrd/Beg8Da8eptx7yxWE3b5
 TzyrOoIEZJBIGnP14AersZ/w7l1yJIHAyTne6Xe/0g11vkXwopgGWo96x9UphGMqwhveWkjdZc/
 krjfOcdyaUT6UNQ9WdYKpvua4hzYoGa3OE1SD8rQxxseCXNSCuASAeWeZuyRBuLRyVJnfvLHtFB
 hRzEVmKOu3C/fRmSHB1YDQekULc2Soe8z4IUPC/dYGEX7Ygs6/11YgwL0fmbmxGkCx89dXPSepi
 h9zDgIcGwG9sL63t7Lw==
X-Proofpoint-GUID: lUyAcWERZajWRLKCCft63UHuVEkwDAM6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX8V995C/ITnef
 RMoN4dML5KXgOZdM1P/SfYggvvFBxKqg0jr/y8iyBRMpzdRoj9BdeCNrgyZk6fRm4g04OOO3vcW
 /1aJ62C7L1YALS4UnVd9OtN59DJPRPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01

On Mon, 14 Dec 2026 09:31:05 -0500, Chris Mason wrote:
> This is v2 of the AI generated fixes for data corruption in nvme-tcp.  If
> a send fails in the middle of a PDU, we move on to the next request, and
> the controller takes it for the rest of that PDU.
> 
> Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
> ("net: skbuff: limit folio refcount when splicing pages into skbs"), an
> unprivileged user can make the send fail.  Patch 1 alone is enough to
> stop that.  I've also sent a TCP fix for the same regression [1], and we
> can drop patch 1 if netdev takes it.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/3] nvme-tcp: copy data if splicing it fails
      commit: 53687f7582eb2a791989ed76e0599caf157ac4b2
[2/3] nvme-tcp: don't splice the header of a PDU with data
      commit: 37046699bbce6b1b1661bd4da8856899b6797f22
[3/3] nvme-tcp: stop sending after a truncated PDU
      commit: e7996e849940f649fa6a2f0d5bfd72749c24f536
--
Keith Busch <kbusch@kernel.org>


