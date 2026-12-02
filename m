Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205958;
	b=LixwN99WWJ/Ua+Cvo3qndJrIlr9Irow8LIKsdd8TXNLWV+9MvToK1EaIGkuHbCdVBQR5
	 LbExgt7PSV0TqwZx8rwXzrbYghRneFHky83A+RN4ex5n8O6ZBhdUkQhNiim6OU/grgI+r
	 aCnaEZRkYSvMbcbI6VCTfsv58JMhOD46o2mEGh31HU5GLoxKpFnWzk5eYeFjlcPOlI8h2
	 cbcmskbmz8IfO44m/VrMh8yaqa5Qjxug1JTXMRS5GhaBKxGZxMJRZri3aRZlXaOfiKCRD
	 OzSZKdZltLSHItCRhlTvyc6mchc2vz1a45kAzNnwvzxwVOMewF2ScLkDM3K+Vv3VOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205958;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=6QO+qpBcy/do4QSvfj+4VsWebidcRLGC5SYYoaEsFfc=;
	b=HJ/OiJgwrBdjUC613oHzM8SD75vQeQ9b+02jwbmJ1c68cqN0+yzsF+C4IUIImHlUFyIw
	 8f+DQ5FqGo2U++cuoa9kM7OqvLLsbM1JIgsRPBsGZ9crPWxFkxEnQZHPoNdei8p6XIMVK
	 0IglYX54X09vadS590c5TwB7Jqys76jnraLFm3AlSDiV0cqgCdYwvf/mRiQQW6292ve0o
	 9ccQ7B3geK9x4gkbh8sdR4eSOGMEh42vLpdXFtR/Sae7uNmwVaN9glJ8jSZz2E8b+75QQ
	 ldMMr9Hx0HHVTf0wM1imGb47SuztEnuuIrKJT9Xl9c/ShgvQWRB35bOlcXroI80l78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b48pEQz2;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E46606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E46606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b48pEQz2
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202100548euoutp010329c895b7fa587239dd245dc97d5a6c~tZ8s0Ft280462404624euoutp01w
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:05:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202100548euoutp010329c895b7fa587239dd245dc97d5a6c~tZ8s0Ft280462404624euoutp01w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796205948;
	bh=6QO+qpBcy/do4QSvfj+4VsWebidcRLGC5SYYoaEsFfc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=b48pEQz2PxgzBmPtC1QSPTJvP0EQA0Xz97vVnjP/Q10b5K2zO0AV7NRyCPYpH7cLg
	 rgRD2tBfTUiEJKDDmiZ2B8+mv5fNd9q0EM/VnTaFxe4Kc4wq303HFGiE9K2AvHrMGN
	 V5EbBFqBWaSrfpiuDGFxQIWJvK7xioag+C5fqrtw=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202100548eucas1p2ec08b5dfd6f9afb0934f38fb048d25d6~tZ8sbWGFL0320503205eucas1p2U;
	Wed,  2 Dec 2026 10:05:48 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202100547eusmtip14a3ad1543bf1165199b150fbdb7ff8c2~tZ8sBfRaT0533505335eusmtip1E;
	Wed,  2 Dec 2026 10:05:47 +0000 (GMT)
Message-ID: <cb2dac17-c0c4-4667-9b69-ce4c77e3229a@samsung.com>
Date: Wed, 2 Dec 2026 11:05:47 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/lz4: add KUnit tests for compression and
 decompression
To: "S. Biplab Raut" <Biplab.Raut@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org, Brendan Higgins
	<brendan.higgins@linux.dev>, David Gow <david@davidgow.net>,
	kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261202035930.3881569-1-Biplab.Raut@amd.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261202100548eucas1p2ec08b5dfd6f9afb0934f38fb048d25d6
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe
X-EPHeader: CA
X-CMS-RootMailID: 20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe
References: <20261120122356.2801415-1-Biplab.Raut@amd.com>
	<CGME20261202035934eucas1p10c724b4489ed0abfed4f72d26d216dbe@eucas1p1.samsung.com>
	<20261202035930.3881569-1-Biplab.Raut@amd.com>



On 12/2/26 04:59, S. Biplab Raut wrote:
> Hi Michal,
> 
> Hope you're doing well. When you have a chance, could you please share
> an update on the overall status of the LZ4 vendor series, including
> whether v3 is still planned and any rough estimate for posting it?
> 
> I understand that review and merge timing depend on the maintainers and
> other factors. I'm happy to re-run the KUnit suite on v3 and provide
> updated Tested-by trailers when it is available.
> 
> Thanks,
> S. Biplab Raut
> 

Hi Biplab,

Thanks for checking in. Yes, v3 is still planned.

While testing I found that upstream lz4hc compresses 4 KB blocks
noticeably slower than the current in kernel fork which matters for
zram.

Correctness isn't affected, only lz4hc compression speed. I think the
fix belongs upstream rather than in the kernel copy, so I'm filing two
pull requests to lz4 first, and v3 will reference them.

I expect to post v3 this week hopefully, as I don't intend to wait for
the PR's to be merged but simply offer a way to solve the regression.

Thanks for offering to re-run the KUnit suite, that would be very
helpful. I'll Cc you on v3.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
