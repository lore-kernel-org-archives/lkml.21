Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339038;
	b=BsBRW8CDF+rS0pY5HUPVpwWNLOBottFQwU2KFVtuT37HnekcBwwKS8TTz/1PMJM9RYXu
	 wLNGDZ9GjSS9pXTcbKonx2qsTYT/5TOVFmTQmX3gSSFXqkqqAnkDOkde+I4li/t2oX2Qt
	 bqyhfDuSvzb47I6tqT3MztHxIIu1NDn2kSg78z42o/LLFHMj8jj89Sjq6b/tiC0DJL/Ql
	 CKxtHIVluUOX45lcIBRWJjPRCAzRdW/9cVSMJS87mrlYygSwG8kf1B6pw4ewtZvG2VXh4
	 NPT+QrvE1QIihkumYJiU++kJEwvW7iBmOHNxVl6WvyXBsM7PYiKkjDY4exmKQSncrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hQxuoVKoi4NgnUAycerWZOPOKVliFssCF/hGcOO4tic=;
	b=By7A/m5yiM5hSVfKBl94ao03yCOfjWDKWkVrTZKdYeCVY7C0rHolw1jwR1yUepWOfR3p
	 HCvmB8NXhCibvSTUUMwkFUvXfU36+KLL/Aiii1ClvUimzLdJyQ34N6MM13CJDuayZDDEF
	 +spVe69Wk0uo96C57j9esC+nCREs3KPObmVVeF44VsNopi7Oc9v4tZMXAnSqDlrFjWPeh
	 DRZHCLwzGg1fgjHZpGmstLNyUGrMH+rYj4A+zTjx1juIrY/N5q5YmkQlxsju9K3mVBveg
	 goG2B6xcHaar22JSGc+AcSriHtkJ2FdG30EbA6Y3OtlQwlL1u3QB3qBd3h5jJ07hhVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fyysh9Pg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 497D6606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fyysh9Pg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F289F143D;
	Tue, 15 Dec 2026 04:50:34 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2A353F86F;
	Tue, 15 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797339037; bh=KUjcyIxup2UuR9wjmF4cGKaMGbwxKpgeLB7z772Oo0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Fyysh9Pgmrbx20zpfcJlNfbYXSiNeUhLs1G9wN1KqkuaN9VzZ+c8/d0eox/4WcxSU
	 iwHKui/PBqi+hIAFWymaHbda+4s8MgAmdKrXMsmXYgwyKmXPir89VHAjV1+7wrbJrf
	 gW9iuMiBtfA1qzlA2jNuFUNhk9VUdBk47bCI/vAg=
Date: Tue, 15 Dec 2026 18:20:33 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
Message-ID: <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
 <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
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
In-Reply-To: <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>

On Tue, Dec 15, 2026 at 01:08:48PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 07:56, Linu Cherian wrote:
> > A file fault racing with an invalidate would normally find the
> > folio in page cache. But then, an overlapping invalidate could
> > remove the now-unmapped folio from the page cache while the
> > first invalidation's TLB flush is still pending. A fault can then
> > install a new folio before the pending TLB flush gets completed.
> 
> Isn't this the problem I reported in my series?
> 
> https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org

Yes, it's the same issue.  I missed it. Thanks for pointing out.

> 
> "
> Remaining Problem
> -----------------
> 
> There is one remaining known problem that is not handled by this
> series:
> 
> Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
> page-cache folios before performing the deferred TLB flush. If the
> mapcount drops to 0, a concurrent invalidation (e.g.,
> invalidate_inode_pages2_range()) will skip the unmapped folio and can
> remove it from the page-cache before the pending TLB flush.
> 
> A page fault (except a CoW fault, see patch #1) can then map a new folio,
> or write() can modify it, while other CPUs still read the old folio through
> stale TLB entries.
> 
> I think that this is low priority: it requires two concurrent invalidations
> of the same file range while another process has the file mapped, and CPUs
> can only read stale data until the zapper flushes the TLB; writes are never
> lost.
> 
> It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
> the i_mmap_rwsem in read mode until it flushed the TLB, so
> folio_unmap_invalidate() could briefly take it in write mode iff the folio
> has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
> folios on writeback completion while holding an additional reference, where
> we must not sleep on the i_mmap_rwsem, so that would need some care.
> 
> Something for the future :)
> "
> 
> I don't want us to flush in random hot paths simply because of some corner case
> thing that never happens in practice.
> 
> There must be a better way than this.

Ack.

> 
> -- 
> Cheers,
> 
> David

