Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706921;
	b=JUwuXcjxjaWWo7HEbxEFFea52v4UngmP1/wrk7iZFywb8uxzW24NAWRn83nnJXgpdI1I
	 xQ3cH+l8XkWD4KEUFVC2QBe2fHjr45c3XMwSbk/1rwMmZzvYeS6U244SkfHpn3eNsubqA
	 pYMx0loYZmaE7jK6bbtVvWHRhRs2oMsmhu9s0fvlfzeHIP725k43EyP1MeEATgYbDQfT4
	 wnbJs3UrXRlbnZsbG2qP+gXYKh07vww0Z0DDEB9RSKY+oyDzOFSEHlJRoXGe1OyQEPJGg
	 Bo5vPItI0yQZcPtNyhIU8Fys435zXF0/DrADRBzKTUqJG9PEeNBktzKigsrzc1xTiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706921;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:X-CPGSPASS:X-CPGSPASS:cpgsPolicy:X-CFilter-Loop:
	 X-CMS-RootMailID:References;
	bh=6GSYkwJ1ohGwo+tqInh0LMQbDtJArGAgJ3keLPETKBE=;
	b=VJFtU6JYFgA/LO1hkJSc1T0DsKMZ5Uh71iIsr9tdJFON47yIDG0OXm0fWWwoRlfxoRyL
	 L319IWYGYj3mvKsxwAIdX4L/mHwcry2GjQkXv2O28mw8mUADHiSB6pU3AReG6pHot98TP
	 QLrscTebLZ7OTLbguylthBFmbx1acHRYGin016ch3MWJE1GQyUNRdrXB3Dlige92z080C
	 t5qwy8DyQPkusWJ0suZXJcIPu9uOMagIbmYv+chieMr9ei/lsnF0EzxJ4BzS9yiN2TK/o
	 4myl1txy93q40e0Fe2qDVkrP5JiTv6RByJkkF8qMnmYeyIBmZfBwrNDg+x7vgl4DHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ED9NgY1Q;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6A2606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ED9NgY1Q
Received: from epcas2p3.samsung.com (unknown [182.195.41.55])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261208051512epoutp0465cbabbb7d1f0b304432df5ec6348bd4~vL2rMzGMf3049230492epoutp04M
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:15:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261208051512epoutp0465cbabbb7d1f0b304432df5ec6348bd4~vL2rMzGMf3049230492epoutp04M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796706912;
	bh=6GSYkwJ1ohGwo+tqInh0LMQbDtJArGAgJ3keLPETKBE=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=ED9NgY1QdxG41Wnz9DbeoEVFIo6fNdiMX3ISV3eznND/XxsT9GJQvHZB9nLgaLZUa
	 bVeV0pC96LfiUQQjQ2HFluh7DHNnKQE1bxHTKMmwblj2ATbwEbkB5qRykThfi4dXPX
	 SAsL6HwskqmTDf+aRHEJxg98UjKwEbxAXPpdgPhg=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas2p4.samsung.com (KnoxPortal) with ESMTPS id
	20261208051511epcas2p43ad7887804cd5f5a8c9d3c0d67d66296~vL2qq3rMj2508125081epcas2p4S;
	Tue,  8 Dec 2026 05:15:11 +0000 (GMT)
Received: from epcas2p3.samsung.com (unknown [182.195.38.211]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jk6bz0ryZz6B9m7; Tue,  8 Dec
	2026 05:15:11 +0000 (GMT)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: RE: [PATCH 0/2] block: write streams on partitions
Reply-To: keosung.park@samsung.com
Sender: Keoseong Park <keosung.park@samsung.com>
From: Keoseong Park <keosung.park@samsung.com>
To: "hch@lst.de" <hch@lst.de>
CC: "axboe@kernel.dk" <axboe@kernel.dk>, "kbusch@kernel.org"
	<kbusch@kernel.org>, "hare@suse.de" <hare@suse.de>, Kanchan Joshi
	<joshi.k@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>, Jinyoung Choi
	<j-young.choi@samsung.com>, Jeuk Kim <jeuk20.kim@samsung.com>, Yunjae Jo
	<yunjae00.jo@samsung.com>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, SSDR Gost Dev <gost.dev@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <20261203095228.GA5091@lst.de>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261208051510epcms2p3cc9930de7918d064f3d10465bfbc14be@epcms2p3>
Date: Tue, 08 Dec 2026 14:15:10 +0900
X-CMS-MailID: 20261208051510epcms2p3cc9930de7918d064f3d10465bfbc14be
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d
References: <20261203095228.GA5091@lst.de>
	<20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>
	<CGME20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p3>

On Thu, Dec 03, 2026 at 10:52:29AM +0100, Christoph Hellwig wrote:
> Please revert that broken f2fs patch now.  The proper API to implement
> streams is still beeing discussed, and the above commit is very
> broken.

Thanks for the reply.  This series only covers the partition side: a
partition can reserve its own subset of the disk's streams through
sysfs and sees them as streams 1..N, and the block layer translates
them when it remaps the bio to the disk.

Does that look like the right direction to you?

Thanks,
Keoseong
