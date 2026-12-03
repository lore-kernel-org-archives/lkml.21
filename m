Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286753;
	b=sht9yT+Q3hAOi/l1JaKOqoJcDEJZQdrvNrZtWZ6SS/kRdC/ip9lxba5jIWZkOHNCszI3
	 3lOFeyJPnlWe90PJXUmF7xhXkpToUu0smPub2ls9jbhXHMG/2KjHP3hhf/SHy9kqFtgqB
	 tcURFI2TFSIs/a8TwODCskcl+D2l9Ws7IIuLbz8fVz5NFenDd2mqvx+KpKZSRHhUg9BJ4
	 wkH+EMN40jiXNiOTt0BKYmxJ39DRdvmLNJiXuztTMtc5qzXWCeOy53Btft82OTSvO4CRQ
	 Wsj4i7iP2S/HSzAf2GojSaVh7fd6IwGdhox0xw8c5IoMs6mpxeVAIIY8Wox2Anb8zsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286753;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:X-CPGS-Detection:X-Drm-Type:X-Msg-Generator:
	 X-Msg-Type:X-Reply-Demand:Message-ID:Date:X-CMS-MailID:
	 Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 X-CPGSPASS:X-CPGSPASS:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=564LcB7PSVAteYO45C7DxWM6VYcAka1LssAdPm2v6zI=;
	b=VZlXa53A957x7I4HgjvSD3OX1nrSz7ZTYcLjPBitG6VcC9B6E1DNIdxX7avgK0IC6Z6E
	 20smh3gifw4jZKFbzB6WXnAYkIUHbMXC2nwC+0eSuYJl7dXTZdME6GvbEwBrUBcMGvT/b
	 12g6hnhgjrzMnhVsMic03advoZ6PDQ6fPc8GvkbvJOZKZJYb28btgSNUz9moblNNXsHXf
	 3VaWMR5/aZy2Sc5za1ipiqx3J2a+YF9igyCXqQ1CyWeyPJfIDTtCmdecrkAYdIs8Ta7wi
	 DMwyB++oSkN9gRdeJAsbI1dOoi/V767wyghOixrcdKHIE30BEpBwLM/OTkyVK+r2znw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="eZpFoXq/";
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18167606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18167606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eZpFoXq/
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203083229epoutp040ada453310bd279e7959097307251fe7~tsUglGFmN1593515935epoutp04B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:32:29 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203083229epoutp040ada453310bd279e7959097307251fe7~tsUglGFmN1593515935epoutp04B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796286749;
	bh=564LcB7PSVAteYO45C7DxWM6VYcAka1LssAdPm2v6zI=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=eZpFoXq/GFS9VXhczm0oDM1I44M3/wx48TIjOV+KMB1q64zLlGcs6o+KUWKTKdzqM
	 cYVH4ajq+qHGR8U77473XSS3h6IT1a/7wuLC7TX1MIGmIZ7pelgD67xdCa5reF7PLr
	 7HaRFQsPeKfBlKOjI5RExuuGp8MURWeSJKzIsnlc=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas2p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203083229epcas2p2d51ad3e59d9d9785744483e2a44d7d95~tsUf7WwMi0786007860epcas2p2a;
	Thu,  3 Dec 2026 08:32:29 +0000 (GMT)
Received: from epcas2p4.samsung.com (unknown [182.195.38.212]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jg7Cw5Rzqz2SSKY; Thu,  3 Dec
	2026 08:32:28 +0000 (GMT)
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
To: "axboe@kernel.dk" <axboe@kernel.dk>, "hch@lst.de" <hch@lst.de>,
	"kbusch@kernel.org" <kbusch@kernel.org>, "hare@suse.de" <hare@suse.de>,
	Kanchan Joshi <joshi.k@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>
CC: Keoseong Park <keosung.park@samsung.com>, Jinyoung Choi
	<j-young.choi@samsung.com>, Jeuk Kim <jeuk20.kim@samsung.com>, Yunjae Jo
	<yunjae00.jo@samsung.com>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, SSDR Gost Dev <gost.dev@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>
Date: Thu, 03 Dec 2026 17:32:28 +0900
X-CMS-MailID: 20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d
References: <CGME20261203083228epcms2p2bd8ded692377baa9f3116da00b2d085d@epcms2p2>

Hi,

Gentle ping on this series.

Some context on why I'd like to get this moving: commit e6c8140bd06d
("f2fs: map data writes to FDP streams"), merged in v7.2, makes f2fs
tag its data writes with write streams. But bdev_max_write_streams()
returns 0 for partitions, so this never takes effect when f2fs is
mounted on a partition of an FDP-enabled NVMe namespace.

The series still applies cleanly to for-7.5/block.

Jens, Christoph, any comments on the approach? In particular, I'd
appreciate feedback on whether a per-partition sysfs attribute is an
acceptable interface for reserving streams, or if you'd prefer it to
be configured some other way.

Thanks,
Keoseong
