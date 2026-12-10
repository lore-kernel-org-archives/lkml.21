Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896854;
	b=Jjwo8t6XcvjmI94SU1r45AjF6KrokkENC2tO78RqUphOmMWD5l/6O30CwL1aSRtMWk0a
	 Ya/GkKWNTIVKbHudIHBtyW0yqQTI9QYFw8kBb+7lRQ0/thQwfLboRJulMbH2imO6NiO8V
	 6zXWsxqIR9/GBcXEVplaCFcHUIE0OVmaA7kEl/UB70Ravo1DgY9FZvCpqI/fjOa9VcF0z
	 rWtp2xEKIdJt31EFBYcQmE2hKDgzK0S9Nkv7eD15a3yzkH+8CRhW9wYJLZnEnT4fXwZNo
	 B26HngBCUbWkeBkw6OC7n4SDSBEVnlftjMxYKrqq/Vi0CVnte7Pa1mdBMoYPdbQPouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896854;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:In-Reply-To:X-CPGS-Detection:X-Drm-Type:
	 X-Msg-Generator:X-Msg-Type:X-Reply-Demand:Message-ID:Date:
	 X-CMS-MailID:Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:
	 CMS-TYPE:X-CPGSPASS:X-CPGSPASS:cpgsPolicy:X-CFilter-Loop:
	 X-CMS-RootMailID:References;
	bh=LrMs304GB/WbHAGCkx8XZspGWFNVHcskV6b+ktDO1J0=;
	b=TcDBdE6Nt5x70V3OCeYJWo1GQy6tjtuls9lOrFC8GHdgX3GzbiY6g5l44mkpxGZ1Ovrp
	 zyA0b3ImV4abh9utsoY3YfHipZde9CiDSEJUdLzrgOnR3B2kMLBMz7VVgNooRAbDphdrD
	 UOZDH1susSmxHhPzi8tLKQLtx9heIruT/I6yj3R8xcGYc8V8tu6XoIlRlfSsavlC6Aq+A
	 HF1cgJwaixbtPPPANbnaaX3SJq/O06F8lAq0usC7T/s6s/4VproKe/QfRyQkPz+Bm7dzu
	 SStp92QpY8YMpGfeKdIFw9t9GBHQMNwAvuQbsXYjzlrWY2Szs1cgyBecxMlMsooOl1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=P8OE9S4O;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9D7606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9D7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=P8OE9S4O
Received: from epcas2p3.samsung.com (unknown [182.195.41.55])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261210100050epoutp034811428514f87c6d859a1593abb8a081~v3Co2diLk1701417014epoutp03U
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261210100050epoutp034811428514f87c6d859a1593abb8a081~v3Co2diLk1701417014epoutp03U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796896850;
	bh=LrMs304GB/WbHAGCkx8XZspGWFNVHcskV6b+ktDO1J0=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=P8OE9S4OwHXK85aWbAhq7Y88BOad9Gj1Z9ty5/lVn6SUIH584/btwU3Uq0bDv+fql
	 d3OkrCb92iCYi4Zu4i2QzxBfE3IK+mGXacEcUlNghhvFgEenHdHLVcSq4E9j/i1H5+
	 3jsw1WNoAl7lFOIJT/pJ8Oxza2gpxLlHolyvwRIQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas2p1.samsung.com (KnoxPortal) with ESMTPS id
	20261210100049epcas2p1f8d39ff3a966869e2c0f8ecdb44559c3~v3CohvmHd0456404564epcas2p13;
	Thu, 10 Dec 2026 10:00:49 +0000 (GMT)
Received: from epcas2p2.samsung.com (unknown [182.195.38.203]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jlSrd4Zf3z6B9mF; Thu, 10 Dec
	2026 10:00:49 +0000 (GMT)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: RE: [PATCH] f2fs: fix to keep m_last_pblk across direct write
 mappings
Reply-To: keosung.park@samsung.com
Sender: Keoseong Park <keosung.park@samsung.com>
From: Keoseong Park <keosung.park@samsung.com>
To: Chao Yu <chao@kernel.org>, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
CC: "linux-f2fs-devel@lists.sourceforge.net"
	<linux-f2fs-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jinyoung Choi <j-young.choi@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261210100049epcms2p5103ad42327c7a3e7c62372669d167550@epcms2p5>
Date: Thu, 10 Dec 2026 19:00:49 +0900
X-CMS-MailID: 20261210100049epcms2p5103ad42327c7a3e7c62372669d167550
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6
References: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
	<20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
	<CGME20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p5>

On 12/10/26 17:08, Chao Yu wrote:
> 	if ((flags & dio_write) == dio_write)
>
> It needs to update type of map.m_last_pblk from unsigned long to block_t?

Thanks for the review. I'll fix both in v2. The mask will be named
dio_write_flags, since dio_write is already used for the pointer.

Thanks,
Keoseong
