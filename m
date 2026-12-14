Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266045;
	b=5N3ggoN/kACbn3pLekQsxHDRviHN4TenWcoekywcEqOBAtBiOE26HcDNYQQElFY/UbFT
	 NQ6FbRtG1Uv4Dg4g+1I/HAbn7Aa5OWJY9Z165mKpnozhsiopihLmStigPYparxmvt335g
	 2J2fTM/8RCwr1v7djO5gCI4JWZhnBICMoug0PchvQusJIogKUH/T1ktn/mrpxYsltnzDy
	 f3dqKAA6oHULThvTbJwQjBBBANlkS1ouHfAIDdJatFgl3ae8nCcvtv4/yuo2nl3ihoL9W
	 9LF+7Z/JLL105BWnY2UxpvoFmucC8cE2U8Wrn1JvV2Gv4ZSCEZCwK6ZLknUMd5sAJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=y4P2mqpKcKrr3aQygfRDDzT64mmyHG7WnXqjWcwXmns=;
	b=afqNPxUb7Af+IlBsle3/bX/EF+OagHRPWldYtxtuqGN5jAcNBDzJkYBQY+NHtOH67/pO
	 O74zGAsOpLHzhVYaYIgTtLT7LCKgTY+UHUzmBVl3Oo9EUzwpA7rlCZPexwWFKQGJXwO2A
	 jtOW9uyHIZmwI3JpGT5q4Jv++UMPRYMSiBIVm1+nG/b/O2Jx+ScqYca8CIc6SPjT+veju
	 ghzH2oKrZHlkctYlaOddRkvfJX2+PHqHK9fFovoZegYAa92F0SFDxTPrHDbrydQ/g8AH8
	 yO7JN3XaCoMqPwKE3Aa5XvLq8Rn6aWQBPYBDiooRdMHM/BRvT2bDa8zMWPkuP1Uxs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="C8/bO8A8";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E6B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C8/bO8A8
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA9lT938896
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=y4P2mqpKcKrr3aQygfRDDzT64mmyHG7WnXqjW
	cwXmns=; b=C8/bO8A8hj1ZxkSmxcUmnEl6dnGkT4YTtVJMiyyZ9WLmFcMOU1T9r
	L9dt5bFotlQKTnMFyXXP65zpAVa1/HU1suOYR1blC+HhCnFf5EXrx5zJmVgbwUKe
	fRTrDr1i1wn/+qc1J9fdhWkIW8ygowh/X5VUr9DmssFYREN+owhuQ7lUP8tBNFN6
	U2T7A8pHSGM/yypM9/wnY0RCTWivhqkcBsvpksbxbanJxkyVvCrBlE4KrD0KBv31
	wtRzX1S4a2q/7GXmiAh3+WER3k5roiQU5RJX0HuQK0CdmYFM0Xm7+YQda6QBpEll
	xgYroQ+Lk5L1ibVzyitSaXBHO21agX20A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jjd3ajndh-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:03 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8613830AA4AEF;
	Mon, 14 Dec 2026 08:33:50 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212175854.36801-1-bugs@stellman-greene.com>
References: <20261212175854.36801-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v2] nvmet: reject TCP ports with TREQ required and no
 TLS
Message-ID: <179726603054.2108814.2506372899158209107.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:50 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXw0B8li+FumIz
 mAVN1R/ZwHkO4Iq76o5r1RP5Abg0B+kMbvjLCobQfgkGjZdGsfMGEmBpEuqM6caosssTVvU82IM
 R6/92EyUoPf2ID+GlGXV7XJt1K49SMRXmtgBT8fUN7so3b8pf741+cG7F3IvYwAbt4hDFv7GuO9
 eXM6/8Lz7OL7QG66CN/v9aJy+7CtR0tevsBtcovIGKkRMTrAdbfqLaEOj2oIghGdynBD8NshSmt
 eUfB6bkKCmrA8Bw0UPc7828sDb5ABzQCYRCyGOUG75z/cIRPZFDV9PSEkfrXdObBI6eJx4nCjTX
 slLfEFZLObViMdfNi7YwKR7Xthg2Q4aVGmiIqRzMQDnZs4UTsLUwD5Zvr/YYumUMr1FMxFnzjUh
 imGAYx6YkWUnhXPOEt7lDjwaVLZFcSNqrNeWJ/+P3zULIREox88YoR2CaqDE4DxZ3fWjaw/lyns
 FPKFOszuwwC1aKaYLBg==
X-Authority-Analysis: v=2.4 cv=DL8acCNb c=1 sm=1 tr=0 ts=6b201a7b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=zKxffkLOm79bryNZ924A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: EuOP15n1MjspjDMm03p87UhIkKNCy0-0
X-Proofpoint-ORIG-GUID: EuOP15n1MjspjDMm03p87UhIkKNCy0-0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX7R4cMIUFStG3
 vPnktuosSd5ULM4Q5hifekGz0JD4OVEJgozXZIeq+WoDS1qqDyW2S6L9f3ByDtLrQbmogFzD16v
 KHY+tOM+C1kLu7hReWxMnqgKFJSYEU8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Sat, 12 Dec 2026 12:58:54 -0500, Andrew Stellman wrote:
> It's possible for a TCP port's configuration to have TREQ set to
> required and SECTYPE set to none. nvmet_enable_port() accepts this
> configuration, leaving the port accepting plaintext connections even
> though discovery tells hosts that they need to use TLS. Have
> nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
> doesn't have TLS 1.3 configured.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: reject TCP ports with TREQ required and no TLS
      commit: 8cc1b4cc02c8aa0e4af9d1f87bd64a31bf13ae39
--
Keith Busch <kbusch@kernel.org>


