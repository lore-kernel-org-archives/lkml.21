Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746470;
	b=ry+C/jN+mlBFi5l9EP8tYDYDrCgSKaxTqCSMyPlb0qsCDZ/aWUd8UeBkxeLqkYRvZK1+
	 DBp+qpYV+8XK0nbnR1D1bbP7gEVpAp9qjxllu0YI1ljIVXjAas0wsn6D9wz7coaB6dI5w
	 vbk3aSTdZPQbvubiIXHuLxDwiBpqKKddvK22uFIc3BcM+RVJRd62h0lvPFCazGk7yFHwq
	 gO6wdTY9WiLA2cC6u0jsczI3R80EU4NVJPhRnhznI+ggk4yzoLpBZRupQZZvODVNU6Dmd
	 M0PB2h3C9kPLI03EyLgzbhLVCrKGGPfxGBgDO/u4OxGAhEaVygrvS7b2vlNGfm3vdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746470;
	h=DMARC-Filter:Received:Received:Received:X-ThriftRelayHost:Received:
	 From:To:CC:In-Reply-To:References:Subject:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=y7OevLEV6MMwveUXJUBBZrpjXA4GWC+6EcLv5MAP+AQ=;
	b=ZggtxNKPSp9MdZkBua99vmg35HeHr9lzzcehEV9mzwUyFyECuFrmDuWK1WBRdazNlUdT
	 /AG77NTj9aqt2yZez8ojn/jmu3oflXLtw01CSAPXkEc73ylE811N6QW/OihT5Sxpc/Cr8
	 9dgq3tfgy83veP0xshA0VvVRL8Rw5/lPVP1rF8lFTI+1phHCqR0XqJ1SwqM3YwYYBOZ7X
	 1WV7y8x/mDPseWfgB1124jVSUWP50BtuHAX6IylW3cyn8gyS7+91KOf+6dtJXFc6AMZO9
	 H16nllBvzNCiVErILBBalQhg9TXXSQhVfcASaZ8GHFTq180QRyTNdnplkRD6s3JtAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A575606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A575606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjtTq3958237
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 08:14:29 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeehgj9sj-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:14:29 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:24 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CCE73305D68A0;
	Tue,  8 Dec 2026 08:14:17 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Andrew
 Stellman <astellman@stellman-greene.com>
CC: Jens Axboe <axboe@kernel.dk>, Steve Wise <larrystevenwise@gmail.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261122233951.8912-1-astellman@stellman-greene.com>
References: <20261122233951.8912-1-astellman@stellman-greene.com>
Subject: Re: [PATCH] nvme-fabrics: limit nr_write_queues and nr_poll_queues
 when parsing
Message-ID: <179674645783.1809732.1881240144681452560.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:17 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX9mm6JsfHkswI
 JQrhTf4kl5iuwL40v2UzFrTk9+BOtLoWwAMRRvgyH1wdzio8a4by634LkQxCaMc47BMbKy9EOBd
 Evtp28WNoHPjVOSoMlZRuOomCzpFhVA=
X-Authority-Analysis: v=2.4 cv=Vapir1p9 c=1 sm=1 tr=0 ts=6b182ce5 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=fdhDoL_kFfNDt03xd_AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KxW91iKjBEDE6gQpm7m8suTy5wiS1CsT
X-Proofpoint-ORIG-GUID: KxW91iKjBEDE6gQpm7m8suTy5wiS1CsT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX+zdxypDUR620
 6g8VphzPRoMYTwiyFHzmGUcDnQB+CaBV67Qbtoduk1P4r72JX56UQzrfSpewgwjrHmxnwD1xVN2
 TlgZFpnT5H6/dKyegnnuTI7gHd4RRh+2cNXHfzefcMy8kZhBlBaxmBweMEX7wvIagjXQgJscQNX
 VNRS7FZebZ8hCDi34xCFtBteJCdGpvcQVjVLvKpgsPY8XWxUAWvsn/t3R1F258Yi/p97EgPI30T
 /23uWWPtN4G16EROmJxvQHRFfIoY8ry3IPls1O9sJweK67eAl8qugcg1I7UKhRZaLYpGpRqjVPq
 CjZ/geJ75CWuz/1tMlxOXOQm+52gcmX2CWwUB7YI0jT19Zx8QK+jttfy+4x1RndtYSdtqZ1kCwG
 0GCkpSpwPSjLZDWtu0YY+1pavcz1oxuRAOuF1QwT04IgrOY6dSHpGT9P1BAC3eRtlIM5iCUi7tp
 jwJpOADd76sNfcU8/Ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01

On Sun, 22 Nov 2026 18:39:51 -0500, Andrew Stellman wrote:
> nr_io_queues is limited to num_online_cpus() when the options are
> parsed, but nr_write_queues and nr_poll_queues are stored as given.
> nvme-tcp and nvme-rdma size the queue array with the unsigned int sum
> nr_io_queues + nr_write_queues + nr_poll_queues + 1, which wraps for
> large values, while nvmf_nr_io_queues() limits each term to the online
> CPUs and so asks for more I/O queues than were allocated.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-fabrics: limit nr_write_queues and nr_poll_queues when parsing
      commit: 279e98da85361810b38b04f37f0918f5c75e69f0
--
Keith Busch <kbusch@kernel.org>


