Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554945;
	b=XiHCworj03f5Z4cQQdUuzhhNtAJgESdCLfR2YXGi8gk1PNRk/jhPtXIMw4ngvoYizBX4
	 2+8o5Jl6OSLuX/smG+KWcrbMkWYtPQUkKiLLgoi0O8nEbUStWGQlWzQaOgqBnppF/fSfi
	 7FoQNxH97X83yMSE1HGrKYAYMvtrLStxKAwNkwhcdkcJuwJ+tLobD637cT2Jt77ssriMV
	 wsjNcrbSM0ueV5F8wigMSJK9fdy3OvM2KjUplhIWeUDB17CfP0IAphVKLkytSe1/5ZO94
	 iVLv0fCLLOBoYzr+XGWiMepQwuUxTizWpEidNFdS3k7kFTrbTgDr+V6YACtuiNuNHMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554945;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RvA/G8sFxUzKlJb9DKhUDb5o1MGS2Rh4Uqm4me0MT8g=;
	b=SuzekTpEaEBaxhDgHyGW1wgB9uIZwrrkGlzBt5F8HRWsCVsbf7M2DV0Vs1CbNVTVPGn0
	 o9ydIoBU59DUClDzRBbsRWq0d+4G6bxnAhz/A3YYnYM6GSFc1vVt/PemsrG0rpqBvjUQO
	 vq6dAL+sobf+QHqpA0lYFQ9Vy3viihrWHP/oyDijRD++qoQ+kvH1cZ+IMJK+VVfF1BtCx
	 k2uWPLbqdYPUHgPwno6kJ9eKgx0aczW7rIId6/BauBFOU9mixUDddaYlaS/1qbR00Prwp
	 1q4umM6pLW2Cmd73mnZWKK0A36zJe5kOYq44gn5tZ6xWY/mJQqI3/SD5A5TUMXSSMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=buTY6i6i;
	arc=none smtp.remote-ip=95.215.58.154
Received: from mta1.migadu.com (out-154.mta1.migadu.com [95.215.58.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54FD606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=buTY6i6i
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3WwDovZTV0hrNE0TvgE7mC8v/noMse6Nl404zJl01Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797554942; v=1; x=1798159742;
 b=buTY6i6ic6n9KCMHkQzYGaGawgnw/n0JB6YOnkyJGlZXaCMzibP1UmS6TlWeUNP8xnKOkFiR
 awR97qBL0QFXMdeIUXAMnLgLPjT2aJ1UA+5fypZ8okHoDgndvOa+dOfrtVBt22nlPiy7cy7iLc2
 fgf0cZkiXpoPdFf8MEHubcmM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0bba6098072f899b;
	Fri, 18 Dec 2026 00:49:02 +0000
X-Mizu-Trace-ID: 0bba6098072f899b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 16:49:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Thomas Andersson <thomas.andersson@gmail.com>, 
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayRzxyb-gbLgaFDN@linux.dev>
References: <cover.1797540904.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>

On Thu, Dec 17, 2026 at 09:01:20PM +0000, Chris Down wrote:
> memory.low is supposed to be respected unless reclaim has failed without
> breaching it. But that's not what happens in MGLRU today -- memory.low is
> basically not functional there right now and we are misleading users into
> believing it works.
> 
> For example, in my tests with a cgroup with memory.low set to 300M and
> holding 200M of page cache while a task in an unprotected cgroup reads a 6G
> file twice, this is what ends up happening:

What's the memory size of the VM/system here?

> 
>                                     THP              no THP
>                               left  low events  left  low events
>     classic LRU               200M           0  200M           0
>     MGLRU                     0.6M         508   17M       10919
>     MGLRU with this series    200M           0  200M           0
> 

I assume this is global reclaim scenario. BTW does memory.low works for MGLRU
when limit is hit of some ancestor as memcg-LRU is not used there?

> Patch 1 makes root reclaim visit every memcg with mem_cgroup_iter() once
> do_try_to_free_pages() has set memcg_full_walk, as shrink_node_memcgs()
> does. Under MGLRU that flag seems to have been missed.
> 
> Patch 2 makes shrink_one() skip memcgs below low and set memcg_low_skipped
> unless memcg_low_reclaim is set, as shrink_node_memcgs() does.
> 
> Chris Down (2):
>   mm/mglru: actually full walk on memcg_full_walk
>   mm/mglru: fix memory.low under MGLRU
> 
>  include/linux/mmzone.h |  4 ++--
>  mm/vmscan.c            | 20 ++++++++++++++++++--
>  2 files changed, 20 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
> -- 
> 2.56.1
> 
