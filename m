Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809087;
	b=CSgS52XNTYO/Ae/GhUYQHak7DLoIOTXWE8C+Zv2oyICz6B+zP4Taq0JlCDLXL3viI2Md
	 8QNOJhBXM/efYkQaJsmlIDyUlMa5WrcP8Y2MKCXqT+nT/QxslONlm6wtvQm+R1zBaAyb/
	 uZgOIC3Waoy2VHvU+FtvvTMcs3WwhH7yfZ870bDhHiNCSV41uOUTeqH+i25QguELcfDop
	 6cptmW8XKSVGojL7GTnUXg3KYc1Wt1vxJYXeT25OPHLJoDgFDCLmgWXsciXUkwG9QtnMR
	 93YlYrorO1fGcdIKJrKEY5fZZGX41La6cAlDRffhUAdMu6/8l9rBwkwk3izFdRFOPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809087;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=;
	b=C7CSnk61Z0biy+TX6mC8aY2dlHAE5H8iBL+eZBkNI8S5Y5Igwngrwc3SZgdWroR9dvGK
	 598/ZWlKBNdpYsZp4fA/8lITXH55ukpfqAH8Ep2VV2cLNLGXlYTgnC9f54fQ2lNUIj3uL
	 QrCnJtTBisN4cs7tytDGR5WnLsNq7Qn14H0I7PM83IR1hDuB90999NYVLDJhe6eE3F5J0
	 09AIWXoRYm2NYBtgiXTM8dU5cpESuqgTNR6gQ3gMmN+l1+yc4WE4/VGFl3ACJoGwQjkmW
	 xrDkfny/C3i2KQCoPY9nxuwW3RD7oe6SsxQqpLowI/w1kAOscuBxs+n6VxVGMyVvnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ5aHCPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97489606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ5aHCPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB71F0092B;
	Wed,  9 Dec 2026 09:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809087;
	bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=HJ5aHCPgG2LhiERp2h+FGC8m68wIAm/M+BdE4R95mk6z1nCOVt7SAOE4kwjhqjgUa
	 O4ZGNe1ULCzJH+AAnUNBV7EfpWIVrSZVHs22e7TSuyshf1LD/NJNsHDtb/BgflN2Gh
	 qwopyBGypHWODBigJ2hIziSo12H5UuIcjoAYiIXOqOU7aEw7GZO8Fgq1GSrv6zU6SC
	 T4keTlacdjUSOWIEOInokbIMM4MRQlyuk6YAZKg2HbqMVWve0J/2PGDO1D6h/7wiO3
	 kuWMgOOU0Rb0XErSbBivW6VUp0qvRyLQf3l1QUss+sLDntn0Ux5eV+1ooFx0NWXPe7
	 rBfFsKODCX5fg==
Message-ID: <0c41d909-c549-4c74-a21b-18783bcce375@kernel.org>
Date: Wed, 9 Dec 2026 17:38:04 +0800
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
Cc: chao@kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, linux-mm@kvack.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: let memory-failure remove poisoned page-cache
 folios
To: Kurt Lin <lylin1023@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 01:15, Kurt Lin wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
> the page cache. read() keeps returning its contents without an error,
> and the next fsync() writes it back to disk before reporting -EIO. With
> a real memory error, the kernel keeps reading the poisoned memory.
> 
> Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
> xfs, btrfs and others do. The folio is then truncated at the time of
> the error, and f2fs_invalidate_folio() drops its dirty accounting:
> 
>   Memory failure: 0x742b: recovery action for dirty LRU page: Recovered
> 
> madvise() returns 0 and nothing is written back. fsync() still reports
> -EIO, and an atomic write with a poisoned page still fails to commit
> with -EIO and is rolled back.
> 
> Found and tested with the help of an AI coding assistant.
> 
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
