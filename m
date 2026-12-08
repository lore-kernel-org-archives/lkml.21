Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703839;
	b=Tl6PCsNsXugAIqpu08LxBqV+QOAessafBoX3Wv9BjyykSioVYmO7fKBE5x9DDkwvVkaz
	 DMkm7poixco874ef/149bb2nzfd3WuV+4MLURbjKnmANwjXDvbHtI+guFSGb5hKPFPoPE
	 i9fN1fCdbUfKMV07FNFnnBTulW/KxX9Yqsvs5wwASHCehgRtR8PYKDjn/Uo1f8OcadzqZ
	 GP/waESCmPWsieCpxuJs0V36Ue3Yy52rBRRPJJGgJWdSBHnXr/+mrUVddNfRrkEO4umE6
	 CSsNZx8t2VKCzA48krtXlmpNet3JuwKweCs6qdVUjfdV8RagWt34yK3ycJjc8urCYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703839;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
	b=fCkLKvnEqZx+AU0rx0Y76vr4TBLJzM1VvQ4jQlLcTVzhJr4mCkEJYevLkh7faFY8trA9
	 4hWKnl9aw8y2gSdDE1a1BBxZcMpg42HVeb3wY8WDftB4fRFxK2fHHa/2tXOIaKV3OGNzv
	 m9szjUFvMZx9R6CM2OOP6PDGfBSD3SUrdgQ7H3zoJ5OWpBuP4DfwXxTzil9BZoT5jm+JM
	 +j5q88GK8tNqbhAgvRN7wuOp+STNf60ikM0dvegtvIQXEDR4QUPxerppC3CTYahSqjdlQ
	 8ufxJ+A2dqt3ih5mupeYLDfvyilIXcMkJsnkdHUMKdvzblCVlvssCUuUTRF4YqtKg+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=MKqZIs2q;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F25606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=MKqZIs2q
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261208042356epoutp02830c71f04a90fa34d2ec043b22cb0455~vLJ6u1TQl2610126101epoutp02v
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:23:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261208042356epoutp02830c71f04a90fa34d2ec043b22cb0455~vLJ6u1TQl2610126101epoutp02v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796703836;
	bh=gm1y3HjSbfjetP2qj6SkQ/PvAerOiP935sq/jHQIUpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MKqZIs2qfavQEMev5eeLHzM6X87AGI+O7wumiagDRjL+nKMWZ5jn8kHluCKUHJRvX
	 iG+k/k0HNJJ2eUvE2+I1rdeynbezb009eNo1A1siWiw782JQB/aZALybB1ckDlCx7P
	 lD6+4D2kVHcCu9ehu4ng3mgSKywiJgVjU8u5k7K4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261208042356epcas5p32791ce2085c0b1629f0c9a8f1f72b7c2~vLJ6f-uGw1484414844epcas5p3O;
	Tue,  8 Dec 2026 04:23:56 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.91]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jk5Sq2wH7z3hhTD; Tue,  8 Dec
	2026 04:23:55 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261208032755epcas5p18ca210457b07bdc49cc6b510a3f3e4ca~vKZBFPFJk2533225332epcas5p1W;
	Tue,  8 Dec 2026 03:27:55 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208032751epsmtip125876a2fae4489372979a41b69cc83f6~vKY9HesPU1490214902epsmtip1C;
	Tue,  8 Dec 2026 03:27:51 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
	Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>,
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] io_uring/rw: don't reissue requests that were
 issued blocking
Date: Tue,  8 Dec 2026 08:56:47 +0530
Message-Id: <20261208032647.2872717-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207112821.1026630-2-arsenova@a7snv.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261208032755epcas5p18ca210457b07bdc49cc6b510a3f3e4ca
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208032755epcas5p18ca210457b07bdc49cc6b510a3f3e4ca
References: <20261207112821.1026630-1-arsenova@a7snv.com>
	<20261207112821.1026630-2-arsenova@a7snv.com>
	<CGME20261208032755epcas5p18ca210457b07bdc49cc6b510a3f3e4ca@epcas5p1.samsung.com>

Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
