Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040588;
	b=RS1ERYPsmHfMNumMyy04BoYT5vErV2UZTdxGvu5wzVzHtjxTyyDIHbgcdI+WnaPffzeV
	 mBoxz64Bqnqs3dyObn8F9onHzYbIrvY7ay4eeOE2clNwaN0ygQ7W/5/oH+SW0SQql/+zI
	 b5PZYEObANEglV67lb4/XCnpjJTkObk+4pWFcyqRyTyPSoiWiJP7hQJOJ/z6do85wJ/s+
	 llQ+ricfASlEfc7QYzWg0BbVVkxSlF2YGFSUWKYZxGzH6FTSSSCoXrBhl1v8wQmL5q9GX
	 AmO7n/PUmk59/n5aXmyindbpqqzJC7XgEGT3Ye0FX8AJ4CiHKZ9FOUT89+TMZU6TbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040588;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3UWhjIYnwstTyVdcN9tX7UFW0sGzBnt9w0rCBIkrBiA=;
	b=o2+4ApN+fiKa1+tpKSp0OzLTTlvs+fXv7R84lAKJgOookgY3N1zoXs7yxZBhgspD96xB
	 tuHLmAnkJdHy1TGAZ4BLrqZ5UDkkhWT8YPX2qEKskYkvIJP/hCRimrs1B6cTY1RMk9Kv5
	 OV1gowKTjqLw0vBP+R1yu24Y8SqIrxi+vZzXp6qoNFGhlqbGBWXtyrznITavQq4P9X+wK
	 UXh2NRECB/Gv5RhKkmDcL4iShOYUIWK6E4qiWPVrMG3rNgqb0+3KLZm2f2HopimBhJyqg
	 5k4xzQ2Zs8GpowZY9DNX+fUcTwQh4OrF0I0uP2TvVaIpB8IddpU2UEAwcprnSUGFPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R4eKz+J+;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2083606A320;
	Mon, 30 Nov 2026 12:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2083606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R4eKz+J+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=3UWhjIYnwstTyVdcN9tX7UFW0sGzBnt9w0rCBIkrBiA=; b=R4eKz+J+kdm6BqMl2CdADLPq67
	7dVB9Y1hr7gDcHwLXMiC7Y85FZmcw8c39Cm5F5EBCL6u4sxm32A1VlhByf45cAMrefRMbWBe88qkn
	2ILh2NuExddNxq21UI1ISKy1/rKxv1l/GyeIrM2998LhRH7sQR3Luv8UHL0VjlDwmF9wIE8WNgqLj
	N3gouCJccYS5uPJRB/uCzkdPLpRtWTDibVFtBZZrxkYjogpkn8xmKhN9veuzdzNFApxjYbEgC4+NM
	V4ZL1/BoT2BZttjRmHJCmFv7qsFd/iHHmJrAh97eYOOagBBH5lUUsRE9VhZPdT/8RgDoM/KRtqkKt
	GJsV5zwA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0CX-00000009rBY-00j9;
	Mon, 30 Nov 2026 12:09:45 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D64A43011E4; Mon, 30 Nov 2026 13:09:43 +0100 (CET)
Date: Mon, 30 Nov 2026 13:09:43 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Ingo Molnar <mingo@kernel.org>
Cc: Fernand Sieber <sieberf@amazon.com>, linux-tip-commits@vger.kernel.org,
	x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [tip: sched/urgent] selftests/sched: Add a core-sched
 forced-idle DL server test
Message-ID: <20261130120943.GN2668804@noisy.programming.kicks-ass.net>
References: <20261112161548.78189-6-sieberf@amazon.com>
 <179538776573.92412.6375274230600382710.tip-bot2@tip-bot2>
 <20261123153725.33870-1-sieberf@amazon.com>
 <awwwe-xwrom2dc-K@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awwwe-xwrom2dc-K@gmail.com>

On Sun, Nov 29, 2026 at 03:02:35PM +0100, Ingo Molnar wrote:
> 
> * Fernand Sieber <sieberf@amazon.com> wrote:
> 
> > Hi Peter,
> > 
> > Thanks for picking these up. I think there's an issue with the split:
> > sched/urgent has the two fixes and the new selftest:
> > 
> >   d2583cb03113 ("sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick")
> >   f4626e1c3c14 ("sched/deadline: Don't charge core-sched forced idle to the DL servers")
> >   6d6fca38f51f ("selftests/sched: Add a core-sched forced-idle DL server test")
> > 
> > but the ranking patch went to sched/core:
> > 
> >   87a825f3c680 ("sched/core: Rank DL server picks as deadline in the core-wide pick")
> >   https://lore.kernel.org/all/179542773720.92412.4774760214632371644.tip-bot2@tip-bot2/
> > 
> > Without it the selftest fails on sched/urgent (8/8 in QEMU, the CFS
> > task gets 0-1% against the 2.5% floor), and passes with it.
> > 
> > Could you move 87a825f3c680 to sched/urgent too? If you would rather
> > keep it for the merge window, the selftest should go to sched/core with
> > it.
> 
> I've done this, thanks Fernand!

D'0h, I think I meant to keep the selftest in /core and have all the
others in /urgent. Must've fat fingered that.

Thanks for sorting it out.
