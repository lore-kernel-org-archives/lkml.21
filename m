Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708570;
	b=fs7iyPW7geiv7rVjvOwk4ttyUqJri4dMBcuNQitPx3jgJGJrZ/TdWkH7qtk06RIjJpGU
	 h7/t7N5qG6zMXGJCypwXUrRoSpc0KwJ0Kk0TjKNOQGJZ/dpkTCIiBEOp3ShAZdiIklebJ
	 mU9KQGcTZIFBkyzp2IOLX0FaLDxXd3pjx/rv31O6wPV8cRWOku05B2LiiS2xLOAN+xfb1
	 fkplunDNGCXluHoAgquo77iWSZzCwodw33e/ACxJK6gEE5oWkjxhlsGmtJ2FnbM29mt4x
	 hoobFGF4ShM1ERYg1Hb9fTANJSyL+NNMcDGklYU+hgMhhMfrVCsN0RHNal/gn7vSYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708570;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JkieLTEbctuhvTXXa20wjfNmy3VYuuAkDLNjpQmlsXk=;
	b=xEsFvC6JGiGQ3bdv7eyFi6GjHd+UdZymoyllLdB0wQEkyH9SouO37R8Hgb1yERyjMlxv
	 PrDmoH6nZOeUSH9L1YYvnfMqeKGOgh2JcSHCUAiuOVK0t+ORzh9sbxj7kV9qJFmFXSLJp
	 pujUVBkEp4uEkUqHexFIZ+XvvqjSiyURDFr1WZ1dy6YjsIOtY2Rr6mmsRGdltWoL7RxMF
	 RPoawLlxjWZyUO8x6O929NB0oA/fpVZKP5XLJbdTFyaUE+KUnAlUBgOZ+Ae9vY5NZhU9V
	 jip3kZYK5N4ALd+//YRqI/YwMS1B4p93RDSmxQmbgonnX4xnP3TdsKZk3tQyMKbIknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.53
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241BF606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.53 with ESMTP; 8 Dec 2026 14:42:40 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.126 with ESMTP; 8 Dec 2026 14:42:40 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Tue, 8 Dec 2026 14:42:40 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: lianux.mm@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
Message-ID: <axeY0OUHGZzyslSa@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>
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
In-Reply-To: <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>

On Mon, Dec 07, 2026 at 06:54:05PM -0800, lianux.mm@gmail.com wrote:
> Hi Youngjun,
> 
> On Wed, Dec 02, 2026 at 05:48:23PM +0900, Youngjun Park wrote:
> > The swap queue of the per-priority allocation series [6] is such a
> > per-priority group. I think that concept could become the swap tier, if
> > the discussion goes that way. Kairui, Chris, Lian, what do you think?
> 
> I like the idea of treating devices at the same priority as one swap
> tier.

Hi Lian 

Thanks for the review :)

Yeah IMHO, I think multiple priorities does not need to live in a single tier.

> Chris has put together an initial array implementation. I'll follow up
> with him soon and rework the queue for v6. Chris, Kairui, I'd like to
> hear your thoughts on how the two series fit together.
> > Whichever lands first, I can rebase on the other.
> 
> That works for me. I'll follow your revisions and help with the rebase
> whichever series lands first.

Thanks for consideration also.

Youngjun
