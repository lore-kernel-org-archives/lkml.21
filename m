Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903249;
	b=WepuIHuFuBlrFwAk0TLyFcf4LbLjfjicWJUbJGCOgXCQoVlyxlQFAna6xJGE0O72evYO
	 FVbCP4xZ3UNIIr+LvRzGFb1H6QhgumNrr8CFKjkrOLYZfepVdQkiJMKZgqDVHecr+Hao6
	 4/kroA9zdiEOJbSSC7Qh5rY7/E4KzVPNlrtuwmNVXp3RtTYyVh9HdHWrCollUrw1+blVr
	 juAHAZ1ejcQf0VyTgeAxNbMF/FqsUfVjpJbEFHJs+5sPa0s4PWq4MAOtdynU4QF8zlr3w
	 6jeoQWaggGSSGXy9EvWXpx0+ZQRmjgOOFY8pWmgeR9zjDVP1BUvn5R93/mUhgCYWp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903249;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oQzpS5PqxAllnQg5wGAUt6vUfPoPf546xi2rBX+D0Kk=;
	b=2CmaNp1u6+U6OzddqRTRMEB4SpvI0UkBHEwVJ7gQtJ/KtgfFuY461BOsBWF++PZfsF+Z
	 pjImFYEa7rl3495p/IyZH4MwLY3hnZREll7WRbwlD1yT0+srCnGWolfTSkvs3lWryP4sE
	 A7yalcleuV4aZJYsoM+f9Nk9eAjK+guktBI8ROzQ5uoQKEoZuX4K+gdcKXjvagP6EQYeG
	 06GC6mqSl6ZdaS+EHutWSe4D794L0CrVZ/v83m/ytHHWH/lnyn6rUBW1xoXW+sqg1CQqz
	 r1tuz/yvQZ8ASqgMyjkM+IIpE0i7I65KKiguWL+PdMksLw7D/r6E0IPk8YGqzBLtfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4EYQyJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A2F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4EYQyJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702F91F0092B;
	Thu, 10 Dec 2026 11:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903248;
	bh=oQzpS5PqxAllnQg5wGAUt6vUfPoPf546xi2rBX+D0Kk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j4EYQyJjQxm8R10H1qjv5XgCoyeHqrN8WkTsFtsl5gbt78EgIBxeusXlRNg014bRm
	 TVrl1oGafv2HWRLGkHSuPq8rO7Dkxy17zYEX2KslFAW29Kq22DXFFvpVJggAKB5LaJ
	 P8NFM+bMkYb5k8kZtRS6cSrkiYwswYTu3Qa7EdfLJiV2u89k7BRWPac3J+C/EfeuDy
	 bkOmWR3nomV59P2WiZPOldBwzJsRBHNxuT24M5eDoIntj4HoUQHW9W6Rwod7Ps/ibb
	 LXRWEOcg8jRCLb/L7TbGWb+eWk2xgoQn0QGzsX1XLgU9oOo01yO8nIE6lxs5Vqs4le
	 ah7asYgvRjjJQ==
Date: Thu, 10 Dec 2026 11:47:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent
 faults
Message-ID: <axqQ9-DcA_ycS87h@gremlin>
References: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
 <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>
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
In-Reply-To: <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>

On Thu, Dec 10, 2026 at 09:52:41AM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 04:25, Qi Wu wrote:
> > secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
> > allowance before adding it to the page cache.  The page cache only
> > serialises the insertion itself, and filemap_invalidate_lock_shared() is
> > a shared lock, so two faults on the same pgoff of the same inode can
> > both find the offset empty and both try to charge.
> >
> > When the remaining allowance covers one page but not two, the second
> > fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
> > while the first fault goes on to insert its folio.  Both faults only
> > ever need a single page, so the second one is rejected spuriously; a
> > retry afterwards succeeds, because the folio is in the cache by then
> > and needs no further allowance.
> >
> > Add a per-inode mutex covering allocation, charging and insertion, and
> > re-check the page cache under it.  A fault that waited for the lock
> > then finds the winner's folio and reuses it instead of charging again.
> > Faults that find a folio already cached never take the lock, so
> > re-faulting an existing offset stays parallel.
> >
> > Accounting is unchanged: the allowance is still charged once per folio
> > inserted and every error path still refunds.
> >
> > A reproducer maps one memfd_secret fd MAP_SHARED into several
> > processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
> > and faults on the same offset simultaneously.  A control run faults
> > distinct offsets, where no folio can be shared and a SIGBUS is a
> > genuine over-limit failure.  64 children over 50 rounds for the shared
> > case, 8 children over 5 rounds for the control:
> >
> >                               faults   SIGBUS  retry_ok  retry_fail
> >   before, shared pgoff          3200      939       939           0
> >   before, distinct pgoff          40       35         0          35
> >   after,  shared pgoff          3200        0         0           0
> >   after,  distinct pgoff          40       35         0          35
> >
> > All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
> > which shows the folio was available and no extra allowance was needed.
> > All 35 in the control rows failed on retry, which is what an over-limit
> > fault looks like.
> >
> > Disclosure: an AI coding assistant helped analyse the race, write the
> > reproducer and draft this changelog.  The fix and all measurements were
> > reviewed and run by the author.

Firstly, thanks for disclosing that, it's always appreciated.

>
> Who cares about this races?

Agreed, this is just silly. If you're faulting stuff in right next to the limit
in parallel then you're just using secretmem wrong and tough luck.

Adding more complexity to this is unwarranted unless there is a GENUINE
use-case.

--
Cheers, Lorenzo
