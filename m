Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616845;
	b=m/Q99fGizch0RZFsXCCfuFr5rFmXQ66XXI4hctx+qJU11KChcaFGghE9ewwVfkbPa9re
	 qXUMq9nPBuMfLhuna42FZARQ5Z9cdDTSHgGynZ2aiuzst72b/P1jjPZ0E/52IfbcvJvlX
	 sbMPJW7XjQHeYp53lw6oiJmj0eSebUxCAzDIcDKwd0WGvur0FPMMI5ckozXQEp9r0v7Tc
	 vMqUGFjYtkFKulX5+4RKFvLO4Hudifh9xuY/mtMOKD3JlEAcxaPlt22ZkO0Woous2Ui6m
	 PgxFT3f+QUI62G5wbc7TkdHvOYH2lL7sY9Oh37ku5X/RM50yOnMlA4ua0irkBdfYeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D6a8n29MIH55z1+N/vXuFVY81Nu7nDFcVIKX54IbBUo=;
	b=UdwgDeTdaG4AiyDsk46ApUXgg2HE0wt57unubGkMrIpRvCW4wdkXxTSMEjmlBs/skHVp
	 ptNkLrbqjrHVJiADK/cT2CCGIh2HD82tCO5osX0L73Z+etR1qRS62N8ZlrUFrUrdTei3T
	 mzB4+zzjZQQDF53+78YlYobD4brPtATLGhgWCXQy3u/uLJCfQpV61JDW/m3pOBAbS0LPd
	 i6N/YwK2wfxdTdjYlpr3LITbGMR66A9cMHjjk0H7vkvG3IQN3ZItO9MDtNOPxaTTxC9s/
	 KGkKh4nrDK8Tt7pRbzNipQH0djbPI3IwpxiHO/T6h7Mbh+H/tYVJwuVq2jhe+KeF6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kXHNb2Da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BBE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kXHNb2Da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B76C1F000DE;
	Wed, 30 Dec 2026 07:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798616845;
	bh=D6a8n29MIH55z1+N/vXuFVY81Nu7nDFcVIKX54IbBUo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kXHNb2DaMOvBLVRPUDTHQLUj13S7b740ffPqUBVBzXv5rVFFfCN6DlfQLiu9l0lzp
	 AC7bUHYsFo8Cy9QuIKPc4cirzSlimtHi9XiutTxjL7JsWkBSyvghQaYzxrOi8bRGZa
	 TcWuGfCGI2f3eDwZEKyvD/D5LrGqXDlUXdezfjiM=
Date: Tue, 29 Dec 2026 23:47:23 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Matthias Goergens" <matthias.goergens@gmail.com>, "Ridong Chen"
 <ridong.chen@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>,
 "Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>,
 "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Qi Zheng"
 <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 "Kairui Song" <kasong@tencent.com>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Lian Wang"
 <lianux.mm@gmail.com>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
In-Reply-To: <20261230072251.1797227-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
	<20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
	<20261229070153.2580621-1-liuxiang.277@bytedance.com>
	<20261229131615.559130-1-matthias.goergens@gmail.com>
	<20261230031607.3230862-1-matthias.goergens@gmail.com>
	<20261230072251.1797227-1-liuxiang.277@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 15:22:51 +0800 "Xiang Liu" <liuxiang.277@bytedance.com> wrote:

> > Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
> > Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>
> 
> Sure, I will add Cc: stable@vger.kernel.org # 7.4, fold a brief summary
> of your OOM and khugepaged results into the changelog, and include your
> Reviewed-by and Tested-by tags in v2 once Andrew is happy with the
> direction.

Yes, please proceed that way.

Funny, I wrote this stuff back in, umm, 2002.  Since then a few people
made a few alterations, not all of them beneficial, but really nothing
much has changed.  And I could swear on a stack of bibles that at one
point I had fresh readahead pages starting at the tail of the inactive
list.  Rationale:

- if the speculation was wrong, the page gets reclaimed promptly

- if the speculation was right, a read's mark_page_accessed moves the
  page to the head.

But it seems I never upstreamed this.  I forget why, Perhaps I had a
local version and tossed it due to the reasons which people have
described in this thread (thanks).


It's ambitious but I'm thinking that what we could do here is to not
put readahead pages onto the LRU at all - don't add them until the
read-IO completion interrupt.  In there, prior to unlocking and after
inspecting the page state (is someone sitting in lock_page?) place the
page onto the appropriate end of the appropriate LRU.

Unfortunately reads don't really have an analog of
folio_end_writeback() (and some reads complete synchronously!) and
doing this would involve poking around in the internals of many
filesystems.

