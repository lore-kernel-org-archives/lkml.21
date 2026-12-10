Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869214;
	b=iOn0DUs04Po9g2p0idXlABxurb3iEcYkPo6IoY1oCmbIcptsYm2thNsEevna8ZKhXvt+
	 /8uRp7T+piGv2p0z+4SBytUBZd+PkhCWKhjy1G99VsuPqblI3bEr0gLYBhhg5QxsP5YPh
	 FilSCkYo/wYHEfngNxB01mAuBRGUKLZeLsyiFFnq0bmee+qH9kmHSD1JvLuETqNQtXjNE
	 fp6lKIIWHTbq6j5jW/FQbMM0lS+FgDqEq453oTM1y2qj99O8UXasfGh9DgFU/azuXV5Qg
	 Lw9nkXso8Z4cfeJCSuXJUSdZUACCZXz3YKDaCm8R8qFFafviiSY169Z64Uz/98zG2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869214;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=P36REhipl6x1JojBzA5YDWkLW2zRIiRkRx6imRB1E9A=;
	b=iXRyYxGG6qbR6iJ7pj6SCNHkdZ7shooW76v4OAhaucnXyHCDZEGPktzPJm9hvB5Ua9IJ
	 Pq1frAq0vCgAFTIn/gwluaTyP2l+/sd7QIxZDu8jJyKIxEsUFIrr7iKhHrb8x7XOfkK1S
	 L3Y3cfeR1O/0eqQi0sZ/Zfc7BTXkpE6Jsuc+EUNdCyLY4Y8Ynv2TT2QyMaXBJkh7dLg8q
	 khmfPierjEaPPcLmwkXpsHWW45p4vXlc58ASss0OSfgkpogrSI3/HyIHcJx05xa8UpbT9
	 Zb4M2bPAs5ghbuTeDFeIw4yFbjCZPL/QkGWI05hxKf5v30tuaX4t0Dff+y9Qg/N+EGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=opYH7p2L;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AED606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=opYH7p2L
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796869211; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=P36REhipl6x1JojBzA5YDWkLW2zRIiRkRx6imRB1E9A=;
	b=opYH7p2Lv3HDaEuYHunGxXj+IlO67DNxsWivYCssp0OLEzmQJtjg55ho/t16iNMyY2eMC8ReX3aD1rUgaHYy/mc9kcHs70ozsgwmPqCOhT2r+qZE0taNQhVJRa+ChfVniESevzPuMnsKC3MaQdOG8EQC51YabPNlWVifGpCWr1s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGv0zH6_1796869200;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGv0zH6_1796869200 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 10:20:09 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
In-Reply-To: <179685715286.3270528.5148457030069405213.b4-reply@b4> (Gregory
	Price's message of "Wed, 09 Dec 2026 17:59:12 -0500")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-3-joshua.hahnjy@gmail.com>
	<87qzg1yv12.fsf@DESKTOP-5N7EMDA>
	<20261201155714.294531-1-joshua.hahnjy@gmail.com>
	<87fqwgzau0.fsf@DESKTOP-5N7EMDA>
	<20261202150538.294531-6-joshua.hahnjy@gmail.com>
	<871p7zxaxb.fsf@DESKTOP-5N7EMDA>
	<20261203200426.3155944-2-joshua.hahnjy@gmail.com>
	<179685715286.3270528.5148457030069405213.b4-reply@b4>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Thu, 10 Dec 2026 10:19:59 +0800
Message-ID: <87a4md98s0.fsf@DESKTOP-5N7EMDA>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii

"Gregory Price (Meta)" <gourry@gourry.net> writes:

> On 2026-12-03 12:05 -0800, Joshua Hahn wrote:
>> On Thu, Dec 03, 2026 at 12:09:20PM +0800, Huang, Ying wrote:
>> > Joshua Hahn <joshua.hahnjy@gmail.com> writes:
>> > 
>> > [snip]
>> > 
>> > IIUC, if memory usage < DRAM size, we want reclaiming; if memory usage >
>> > DRAM + CXL size, we want demotion to create DRAM -> CXL -> swap memory
>> > hotness tiers.  And we demote in between as well.
>> > 
>> > If so, I think it's better to use WMARK_PROMO + drift margin, to avoid
>> > missing the second situation.
>> 
>> Ah yeah, that makes sesne. In that case I'll go ahead and send a new
>> version out that uses a step size as the drift margin? So it would check
>> for promo + (promo - high) for the zones.
>> 
>> Thanks for explaining this to me, Ying. Have a great day!!
>> Joshua
>> 
>
> I was also a bit confused by the existing code, because the limits seem
> completely arbitrary (magical 1GB number, arbitrary >> 4).  Would be
> nice to know whether we could do something smarter here.

Yes.  It's kind of a magic number, and we could definitely improve it.
IIUC, tuning it based on a set of workloads may be needed.

---
Best Regards,
Huang, Ying
