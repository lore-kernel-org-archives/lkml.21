Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235954;
	b=1lqxHvP9Kk3ua+Sz5U64333Txi81d5xJQEPe9QzB7b2ejHMhs9wSXEkRq2ilgGUbIOoO
	 CXEah1qjW2PiZeGjPveKXodoCsckQnV9TOvFxVULOebPV5eUCCuIhA9z4f+iNaWGZdu9U
	 E2befOdaMvpc9/TxlnZFB+QYCG2H3cJvwWZJz4Y7YzXgf6jzA5RGaxg5O3xWNUoKVcWjK
	 +L6dOHA39vy61zJ7j1jNKcfecSkJEMTgIfNfv6sJNqqcwTx440FJ6JIttQD3Sp8gEPApS
	 B60neoQSW+8E72TJLGhnjuHQq3bapg9U/RmOn4aCSJXXpyM8ADScv0GyNlGS1/2SDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235954;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P6ibbFPr+LRR4mb6f7WoXbStXNas/GEXNun5muDv+Oo=;
	b=RFpgvy17bZOLA9H6gnF/t/NxrzpwDivDlEFS+SAaP4VRDr/pQXS8Sq73QKv0/83HA1NC
	 oORZzy2Pkq7iEfaCWCaDuPIP3SBFAOCqLawztEcsenTfq3JPDhZusjKLaQFXOD7eeRQ9E
	 4vXYW5FTdVxTfSkshS/ecBTh4RUCUSwmvn39SfKf0tImPtZhi2PAG14FnhOtlxpK4UUlJ
	 gwC9MS6MWpQja5Q+dPSyRtar6ZfsLT7tEE9QdvjfBKPSx5Pl8ah/rg8hnbjulMYXEBUAZ
	 XXCRkfB+0n/XiBAneNK+EdVrqfu3duzs3CwOE4YXNzMLYSuGa0i1xK/gRMiBDWzQf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LFHkcBc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699BD606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFHkcBc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA011F000C1;
	Wed,  2 Dec 2026 18:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235954;
	bh=P6ibbFPr+LRR4mb6f7WoXbStXNas/GEXNun5muDv+Oo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFHkcBc/YXIWDSNsNJwM+8OkJsyWDginlMuDqK9rnPtN6mBiJlWRFsNVBmD5cKFTt
	 BaXTrWjD+5VIG4IzUtzyD0GvC7TdY9MhrtSjfJXhGNJVNggd9Vh8tCjsayhFtq3tAC
	 GVQnX9C5S1fyjGD80NILhXqaDjYE+Xs4JCUUYK11m58B8SH97+YCAQDgCrLvHlWa/q
	 0JzQJdnSxiyWQyJhOSNOlxBsgGxkYDXT9Pgvrs94jUAXW8gl56ck5AGS33P4j5vGkq
	 OloMmnsQpOmDHrSADWGWGQNAp9HahCoLqA7E49Kaht67ji2uVQuCyNME0cO1QtjDGn
	 c+Tozlv8R8Onw==
Date: Wed, 2 Dec 2026 18:25:52 +0000
From: Harry Yoo <harry@kernel.org>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: vbabka@kernel.org, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, akpm@linux-foundation.org, david@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, surenb@google.com, sj@kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v1 2/2] tools/mm: slabinfo: preserve the average partial
 object count
Message-ID: <axBiXO9nPgiPMZJ4@thinkstation>
References: <20261118060317.1802620-1-wangxuewen_ky@163.com>
 <20261118060317.1802620-3-wangxuewen_ky@163.com>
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
In-Reply-To: <20261118060317.1802620-3-wangxuewen_ky@163.com>

On Wed, Nov 18, 2026 at 02:03:17PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> totals() calculates avg_partobj as total_partobj / used_slabs, but then
> overwrites it with total_partobj * 100 / total_objects. Consequently,
> the PartObjs Average column of -T and -X reports a percentage instead
> of an object count per cache.
> 
> Remove the second assignment. The aggregate partial-object percentage
> is already calculated where it is printed, and avg_ppartobj separately
> holds the average per-cache percentage.
> 
> Fixes: c09d87517298 ("slub: add slabinfo tool")
> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
