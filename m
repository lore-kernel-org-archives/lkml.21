Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193014;
	b=Qd05nkxNqcd2cX0Fgd4OG7je7ejMt+qCI9mB5szZXUowDUiXnDHFwnRzuhKZ4GwZdXKX
	 o/WPPoP/F4C9AfY3jjJDOQm0Y+xulm63fMFSUaBzCCyCtOtOFtOF4dNm8HMXqQyaF1y1A
	 UblNp9ZPCJcgvzdVtRWaQDn/SEuJ8HJPnMbzOHuNdC2Opwnm12vxwuJbahu86A/PpdGw4
	 hI8USgmWT3QfsuO4yeg1u2kNsegAeUOBMkL8tr/OIxKaVFgRpLeZOv8oM70fr58QAAjE3
	 xdsUWK1aIEzT3hzQ990GYzlztPGsGdi/65lS9CxvQ7cTpGzHb3EVM7v1wxRZqBDD5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193014;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=;
	b=eqy8pi+SRur6Llu11wTMI0AX0IR3Zejpb+lQX4Dq1xLrj9X3sDhCH7s7J+liyUGlmi+F
	 QfEP52UZL+neE9cQUVxde3tQIPoB+iU79UVcXPi//9SXImnn7x/H7Uvq74Vec7WJ7+oDY
	 BsHnbETSDRXmNE2qL8mgcvkqYXQnnHu5iUKh+lIAoAd8TMAX1OsYI0FWLhzX8nV2LcBNY
	 y9gmEjJvinPATh9W2HkoLM9882vmvE4OszZcMkGfIgKuvz1Edo3UmtRmYRcE68KenoEav
	 PQssESkmpBF1Q+b7kOJ13WzUNPkUxuqawTgtaZG0QjZ0jo+DadJjN84p1Asu+AK2UpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdZD3VzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ACA606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdZD3VzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD96E1F01563;
	Sun, 13 Dec 2026 20:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193014;
	bh=Gm2Us4Mh18rKdIbCrpyiu8dY3Z7oQx4Gj8dIcYEy9LA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdZD3VzMlCByFFi0RbgmTnnbJtVsPUWMytjJ2JNqNvNuICM5hMA8vEBYp+4rnb+c9
	 XkeQvg98WGxHiyy6FAQ5R2UF8KTVxX4XD1yUQwFVmR3EN/uDnGeX5PbYQfPpQjQ4ni
	 i4bkS/lBsMp5K5UkohByDEz/zQNduPoBcO3wovnii1+SDlbEvbwShekVULzORjdb4z
	 emlV+GRFr8S6D3TYaSZdHk9cq+YHzCr75WSoEvRueaq5/Byqt/jzzAo4wpVRt4UQ+0
	 m/SYnKUGWMV6U/PxbLNma5wHKJBSNXOuSnuEQDiveAeDH7xWNW7lbx6HS4ZATNPBI1
	 WslDgVGbuMXcQ==
Date: Sun, 13 Dec 2026 20:16:48 +0000
From: Will Deacon <will@kernel.org>
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	Ryan Roberts <ryan.roberts@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Linu Cherian <linu.cherian@arm.com>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, kasan-dev@googlegroups.com
Subject: Re: [PATCH V5 1/4] arm64/mm: Use pmdp_get() for PMD accesses
Message-ID: <ax79MEQT5E0VDNCm@willie-the-truck>
References: <20261117012758.3814093-1-anshuman.khandual@arm.com>
 <20261117012758.3814093-2-anshuman.khandual@arm.com>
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
In-Reply-To: <20261117012758.3814093-2-anshuman.khandual@arm.com>

On Tue, Nov 17, 2026 at 06:57:55AM +0530, Anshuman Khandual wrote:
> Replace READ_ONCE() with pmdp_get() for PMD accesses in preparation for
> supporting both D64 and D128 translation table formats.
> 
> READ_ONCE() cannot currently be used for 128-bit page table entries on
> arm64 because it does not provide the required 128-bit single-copy
> atomicity, causing builds to fail for accesses wider than 64 bits.
> 
> Although LDP/STP provide the required atomicity when FEAT_LSE is
> available (as required by FEAT_D128), extending READ_ONCE() to support
> 128-bit accesses is undesirable. READ_ONCE() is a general-purpose API,
> so doing so could encourage other 128-bit users that would either fail
> to build in configurations without D128 support or, if D128 becomes a
> runtime option, silently permit tearing on systems without the required
> hardware support.

I'm not entirely sure I buy this argument. How is it different from a
32-bit architecture without single-copy-atomic 64-bit access doing a
READ_ONCE() on a 64-bit scalar? It sounds pretty similar to me, and we
allow that so why should this be any different?

In fact, why not have architectures opt-in to 128-bit atomics? You'll
need to do some homework to figure out what the set of atomics looks
like, but we already have cmpxchg128 so that's a start. If an
architecture supports cmpxchg128, that's a pretty good hint that you
probably want READ_ONCE() to work (i.e. not fail to build). You could
even help s390 out by removing READ_ONCE_ALIGNED_128().

Making this all specific to page-tables seems to miss opportunities to
use larger atomics for other purposes which, frankly, is a lot more
interesting than wasting more memory on page-tables right now.

Will
