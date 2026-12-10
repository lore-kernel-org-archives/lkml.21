Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892767;
	b=JlGHNI1j0lk/WbQjhZrW2MNhXdbdT91NplDYdFyOsuB6+Oa03e1DguXue24nW4G+/J77
	 Fkm1H8qK/N4XgMc8gP8WkEYpEYw8mHxuDoh9gFR9VseUUbUtG6ettTHAJV3q108JiOQls
	 lpFL3MLNIzzAglj7JwfNIIB/JRI3mFFuRUPr8s+dpzwLGvRr0BYDkNcBn6ypODjkxzYfb
	 2rdZO+YmKA26hMOo2Uzv2nPWNlZBeWRhjH0eT4ykCleWhkB3bpLqs2A5CeyAafNhrEvTe
	 1Tads7S43d/S73J53TzUZ4qOQbz90GobvhbR28MG8CHiOHSKyzroFDOxKU0jWvOoBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892767;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rtDnNzpvmw75m4iSoJr2ycgavzDPfK5vCaqwyPXjPYY=;
	b=A92j/xWtc9ujYnDuJd6XPvKQijZXdeiqaWjaFvhiffvz7oqfdKonhF9D05PBmNZPMfdR
	 aN2YpC/k0iBqxZ3QNlJcSq3ON4zPe3tRZTmAHchMKQAL5pc54T0XmfjCMXgj3TRjmapot
	 NjQb9F1TXsb8l4xc2Dj7ruLzRM3yfiTBHopGILKwLYHruL5apretgGhMnHLVr4d8O21G3
	 Z9VTzBeY5hSFPz+hcGE9trEwsLYZAFlbS5JmwJxWLMLSkAX/AXU+rQDXsiq2V3PlZ4O6W
	 1UqEjyHC3eDoZwq//+FqY0Hfiwe3U6yA7ioGpNd92/YLI0w6PYO7Zlo8+ZMD+Iet6ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMztX6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9167C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMztX6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60511F0092B;
	Thu, 10 Dec 2026 08:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892767;
	bh=rtDnNzpvmw75m4iSoJr2ycgavzDPfK5vCaqwyPXjPYY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZLMztX6NNA+sEEJvmzKgpOFfL6XY51MOQG00b1DPB+7nVW/HBb/DyOWs+rEv01Syj
	 4AfbGSiJ4hC1mjrYSKVY6hV90WeuDZxtxpnY+Fk5y4QLPXH1KqlaEosgl4YCE3liL/
	 fnrIfmYxRwaS9oNV3hw1wj26xJ/8fKGO/25w5bMpRjVtsKh+aNZhzQ50wKrKhxiXN4
	 b13yASPADk7uDlZ4s1qccpGwLm4ZkI+2TF9TItKu4MBlYCFLlJSgz7kJnQ39rMDt7X
	 kBnd1hC5FEO6xcJ2P+H1n95HdJJCaOTwzWMG1jG3o3ZpOH24Yo26LMNCaWYTuW6bmY
	 y+oZh0wbY/riQ==
Message-ID: <b9af2969-574a-4a8a-a6cf-ac3b5bfe07f5@kernel.org>
Date: Thu, 10 Dec 2026 09:52:41 +0100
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
Subject: Re: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent
 faults
To: Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org
Cc: Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 04:25, Qi Wu wrote:
> secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
> allowance before adding it to the page cache.  The page cache only
> serialises the insertion itself, and filemap_invalidate_lock_shared() is
> a shared lock, so two faults on the same pgoff of the same inode can
> both find the offset empty and both try to charge.
> 
> When the remaining allowance covers one page but not two, the second
> fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
> while the first fault goes on to insert its folio.  Both faults only
> ever need a single page, so the second one is rejected spuriously; a
> retry afterwards succeeds, because the folio is in the cache by then
> and needs no further allowance.
> 
> Add a per-inode mutex covering allocation, charging and insertion, and
> re-check the page cache under it.  A fault that waited for the lock
> then finds the winner's folio and reuses it instead of charging again.
> Faults that find a folio already cached never take the lock, so
> re-faulting an existing offset stays parallel.
> 
> Accounting is unchanged: the allowance is still charged once per folio
> inserted and every error path still refunds.
> 
> A reproducer maps one memfd_secret fd MAP_SHARED into several
> processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
> and faults on the same offset simultaneously.  A control run faults
> distinct offsets, where no folio can be shared and a SIGBUS is a
> genuine over-limit failure.  64 children over 50 rounds for the shared
> case, 8 children over 5 rounds for the control:
> 
>                               faults   SIGBUS  retry_ok  retry_fail
>   before, shared pgoff          3200      939       939           0
>   before, distinct pgoff          40       35         0          35
>   after,  shared pgoff          3200        0         0           0
>   after,  distinct pgoff          40       35         0          35
> 
> All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
> which shows the folio was available and no extra allowance was needed.
> All 35 in the control rows failed on retry, which is what an over-limit
> fault looks like.
> 
> Disclosure: an AI coding assistant helped analyse the race, write the
> reproducer and draft this changelog.  The fix and all measurements were
> reviewed and run by the author.

Who cares about this races?

-- 
Cheers,

David
