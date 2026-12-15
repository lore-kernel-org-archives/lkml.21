Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362773;
	b=2vaM0VT4a38uyi6bxlQKS5iuzW1e86JOkEsRLllZ33408u66imrxZLhg261zi4CZZz7Q
	 4oJqU62Hcj1YiL+SCQsiUk9CgAviPkkfCR3qD+kUAMrQ/BCs4pnKfo/+BWsFzIotosKXj
	 XyE4LPd5AeGuVhoi7T0euLilppYikV/VIk4P5/8oF/bwN78Sk4xw7EPNmNGh6aH6R/tdw
	 F+NxjN68Wsi6ZRjqsNSZ9hxTbtGdViY71oaCHsMIoAlDSgwmFMj1ZJEW/EuV8cLHtKYF7
	 g/43brPYNTVGO1Kh/TmIhgkVA6BwJ5q4eSLkOESzvRLdfY8g5pg7tawY32kLMjQRSJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362773;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fW23JPgov4VFjPPMQTA8+G1McmI8MysYTmy2LOjJfBA=;
	b=Y3PhEJ8b5QUSPOytn3BabiZVbMRTXZWUQEQjwOlIgTrEWP7KYlLeyFyW2BnzrrbHzRj+
	 NkYeXeYoHszHyDnpF+cFXIQGIjaijU9U7IZ/7pT1Nglwau3vMgEHDsdo8HF/wjjdVY096
	 mS5mFGfUYw6SeSa/qJN0VdA1Ox+VwaxmLTBNMPrJysMiqTgNtexfrx9UVOwuqGV9fPymm
	 g/+pw1BRw3CuK3BsIydgxxmqBIhBRLWIoCFr1WY0xAmiVCF+htagIO3xHHrlNMdLGfkmi
	 ipLQWWjKHFH31dTxJrfdDhis0Vd8p4i841+P4kevVCqItKV+fkboz92FomGDr+6JjeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FD6/x7nP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE15A606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD6/x7nP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F43A1F00936;
	Tue, 15 Dec 2026 19:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362773;
	bh=fW23JPgov4VFjPPMQTA8+G1McmI8MysYTmy2LOjJfBA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FD6/x7nPgOCZ5dfvUkj1WBwSyd7GEYFFjoAmzfywQP+5+ire3Zh9fye6huVx7KotM
	 8OUVY5DCcqVk297slMpA0P2rbaUY5/LskXWTmM91S3BLRrQt7Tnan8mVHsyT0fn783
	 4mkfI3f+xxPVkZ/ezm+eQnW8wk09XJ1Yju16aZMR/mRrMFeSjQvaWyWI4gQMFAKGIj
	 1G/rDwgVlxG5Iq6bfvUlP1BHA+jFrDmSvthBWkIUQ1DmTzeLygTP65GlgKMyeuAFu0
	 vfgMUTCLIOZdX1lDfnnMINY4AkxN/Kp89Yw4loHGOrIX4z+wyE5CRpQIexslnuhmK+
	 RQLVbmJR1dOOg==
Message-ID: <6f21eadb-9045-4244-b2ea-ae0c80d1aa13@kernel.org>
Date: Tue, 15 Dec 2026 20:26:06 +0100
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
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
 <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
 <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 13:50, Linu Cherian wrote:
> On Tue, Dec 15, 2026 at 01:08:48PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/15/26 07:56, Linu Cherian wrote:
>>> A file fault racing with an invalidate would normally find the
>>> folio in page cache. But then, an overlapping invalidate could
>>> remove the now-unmapped folio from the page cache while the
>>> first invalidation's TLB flush is still pending. A fault can then
>>> install a new folio before the pending TLB flush gets completed.
>>
>> Isn't this the problem I reported in my series?
>>
>> https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org
> 
> Yes, it's the same issue.  I missed it. Thanks for pointing out.
> 
>>
>> "
>> Remaining Problem
>> -----------------
>>
>> There is one remaining known problem that is not handled by this
>> series:
>>
>> Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
>> page-cache folios before performing the deferred TLB flush. If the
>> mapcount drops to 0, a concurrent invalidation (e.g.,
>> invalidate_inode_pages2_range()) will skip the unmapped folio and can
>> remove it from the page-cache before the pending TLB flush.
>>
>> A page fault (except a CoW fault, see patch #1) can then map a new folio,
>> or write() can modify it, while other CPUs still read the old folio through
>> stale TLB entries.
>>
>> I think that this is low priority: it requires two concurrent invalidations
>> of the same file range while another process has the file mapped, and CPUs
>> can only read stale data until the zapper flushes the TLB; writes are never
>> lost.
>>
>> It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
>> the i_mmap_rwsem in read mode until it flushed the TLB, so
>> folio_unmap_invalidate() could briefly take it in write mode iff the folio
>> has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
>> folios on writeback completion while holding an additional reference, where
>> we must not sleep on the i_mmap_rwsem, so that would need some care.
>>
>> Something for the future :)
>> "
>>
>> I don't want us to flush in random hot paths simply because of some corner case
>> thing that never happens in practice.
>>
>> There must be a better way than this.
> 
> Ack.

In particular the write() case I spelled out needs to be covered by a proper
fix. The real problem seems to be the invalidate_inode_pages2_range() skipping
and not waiting for the flushes I think, but that's a harder nut to crack :(

-- 
Cheers,

David
