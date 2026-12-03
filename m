Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300265;
	b=4nUwGGPk+ANyXB6IT3rk2m/nDOA7nZP36lVfnLdpuFXBSwFcyJIrlk0DeUUVYuc5q8a1
	 XVZCfDPvbqhBWkJhkmRrovNNYcy6472+RtELt9c1VRNafJXbosJkY0tDDAgNIpkON6JtP
	 PdLsaFLRF5tPIkHcrAhKmCu2fCJDtS3KdVojHIFcGQcvip0y/Ykg3tsSK7KsfSFQntMYw
	 os4+DUBKdRITHpnmgFWAH7ipT+mv92boMs21lqGg6P5ET4ud6m/IMi0Oc8rDv2z3w3Nmb
	 1+H316X0/wsbTARSpGZaBLuE/8HTUA74RCbQvS2TwjO46/ivJLmHlAa5MCADLiXH7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300265;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=LQrXc3LIvtY2ZLWnR16mUyHmdlscY8IcyrXSJM6ZBOY=;
	b=XNBr6gKGEWjs/I0CW/mU4FIq+/+eOjwZDPQik6PzLUtqiIYoUDuCQJAf5aRVmsWPgyOn
	 xoHg21PamDGAbSv0Mw6EKUW3NOKo7YUL1KU3F1Kch/2XhItPA/Es+gRN0Ue78Tof7UKDl
	 ac+OmY4CXiOO8BymqnA5HGSl8cpEHbP9eadMbOfR0fV+XCYcKdRSjORSHx5JhZYu8uj9v
	 EANUqJxAWCh3wBaXCCqBrEp8OvZIhxjIZHmVSKkPgEXLH2WD1ICSvm14CYppnyQclaTJf
	 j28ZOTtVQTcSOBaZvP1AEGkT6EXa3aW1D2Hc48YgKLNRANdcLaxhD6ICvKjgnfHGPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Lupickho;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD9B606A69B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD9B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Lupickho
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203121735euoutp01a75109ccbbd065ee02d2bfcdf7273cce~tvZDMw5AC0045900459euoutp01E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:17:35 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203121735euoutp01a75109ccbbd065ee02d2bfcdf7273cce~tvZDMw5AC0045900459euoutp01E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796300256;
	bh=LQrXc3LIvtY2ZLWnR16mUyHmdlscY8IcyrXSJM6ZBOY=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=LupickhorJUMpmygOli536LYFX5gbN07dFrQ0EvEkzPxzy0wJpxjorxQ9va0bfCKf
	 6cc/+CpS09ptpq0MQJ42LSTwLtmPD2P5d24m6qL875HWr3hBHM3Hm1+cmI9STC+2A/
	 gR0CZryDSgtiiYXx0GhHW/3QKuk+FWVMjV94LpIY=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203121735eucas1p1a13ee6a4ae29e6b858121e68631246d5~tvZC4yGIW1389413894eucas1p1X;
	Thu,  3 Dec 2026 12:17:35 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203121734eusmtip1433525f664582e1d6153e96e65a3ff3f~tvZB1rvyA2496724967eusmtip1D;
	Thu,  3 Dec 2026 12:17:34 +0000 (GMT)
Message-ID: <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>
Date: Thu, 3 Dec 2026 13:17:34 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 0/3] dma-debug: skip irrelevant buckets for partial
 syncs
To: Juanlu Herrero <juanlu@fastmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Jakub
	Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan
	<shuah@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Eric Dumazet
	<edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203121735eucas1p1a13ee6a4ae29e6b858121e68631246d5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f
X-EPHeader: CA
X-CMS-RootMailID: 20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f
References: <CGME20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f@eucas1p1.samsung.com>
	<20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>

On 10.11.2026 22:36, Juanlu Herrero wrote:
> Make the ZCRX area size configurable, skip DMA debug buckets that cannot
> contain a partial sync, and add KUnit coverage for bucket bounds.
>
> Earlier Fastio ZCRX registration means with DMA debug enabled:
>
>   driver   pages    before     after      time saved
>   mlx5      65536   4.720 s    0.942 s     3.778 s
>   bnxt_en  131072  10.658 s    0.556 s    10.102 s
>
> These runs used an earlier patch revision and workload. Later
> SG-controlled CX7 runs showed no overall registration gain.
>
> Validation: KUnit with KASAN/lockdep, W=1 build and checkpatch passed.
>
> Codex assisted with implementation, review and validation.
>
> Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>


It took me a while to understand this optimization and indeed it looks
correct. I would like to take the whole patchset to dma-mapping-for-next.
Any objections about taking also the first patch via my tree?

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

