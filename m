Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988713;
	b=v8MDJClsnE1CqtvrRg7USriwz06duvSJvmgNlFm3FqK3WtsYg/NnQ1NKv3EcpgpCqBB9
	 NAvYaAsmycn31LjBksF7rhHtq1N8LIo9YMOJBsz0MZopJGnvcoayrDoDES58x5V5Rn1X4
	 rtlhS6TcuE4Dh5ykg2K8ph3Lgn4kNC8e3B89ABVxdPM9Sw+wjXr5Qyw1UYbWFJfmCvgq7
	 alFRBs+d8PmelRnnPDBTMH5tkc2+5vINxCeAR28mXpQq02F4yYjWN61iIIbCzcZbSCZ7G
	 c87pLuMX9UDX0Z2vrwwON+bz7gFAeSbPDN8k8P50UOPkiQiXvYtvDsghjCz941y3+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988713;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=038GlB2bD2v2TggxrRRLZBYm12dlZtQi5uYIMWXL7BY=;
	b=K6P2N6HmU9/fOm+AGZFOsssJXqSYVZCu0d9Z3qai67fYyjU+YG8fAMntLXb5zNkU0fir
	 eEE1/1BLP8dotQfiUNdKn+dTwMuqow9BSch8bE8dP7UndVxqjsr6SvoQr6OF3eE7jCfyW
	 8mGKvIF1MvEGkbGmhylZAjo2duBbQT2vp6stwYDBiXdgT1QPNIgJpx45FvaRQN2QtQS9l
	 GA1U5GLFtA0Xw8R++HSNvnznSVoSlP2+bVYWTjmkssaSdioKK8e+vR5JrGWsbWRYjyzlr
	 HJmbMtTqQY288TVati8C7mCLtlW/W2aMi4X92hMA8jT8NeRk05+LCzn1k/J0RagBkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfnd62r+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13931606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfnd62r+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B5B1F000D9;
	Wed, 23 Dec 2026 01:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988712;
	bh=038GlB2bD2v2TggxrRRLZBYm12dlZtQi5uYIMWXL7BY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Kfnd62r+6PFFK2YRkDe7eXPudNuxKGNZQpKDKn5JlCkrkGUJ3LWLctUBa3PkT8XWm
	 c2eINcVuhjTocyWFtrWTTmcXsiaT7maCnGKSdlnr5mMT5xOh+w4kTMyVSsYt34DnDT
	 wdottauD0RM01XafiXkRbvPq8D9ZFV8LyMjRFxn4OkfpD5YQSZYITChjnWJy2zDPuM
	 AALdjHT4Rde/fOwKMef5mZtfOvK/aDo9mvPHOmvsJ2OhtnUov4MyU5Too/EomeRM6T
	 yZTzQQedNYvRpmwu/UzW0IhPDBQew5JCuMvsSuSnRz+EqGPICgS0PB9QUZmQKVloj3
	 AYAoqaqgRCrAA==
Date: Tue, 22 Dec 2026 17:18:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com, 
    oleksandr_andrushchenko@epam.com, xen-devel@lists.xenproject.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/front-pgdir-shbuf: allocate the page directory with
 alloc_pages_exact()
In-Reply-To: <20261217205040.1285857-2-oss.patchbox@gmail.com>
Message-ID: <9230995c-21ff-7add-34c2-78e2adf9f17d@kernel.org>
References: <20261217205040.1285857-2-oss.patchbox@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 17 Dec 2026, Yuho Choi wrote:
> The page directory is granted to the backend but allocated with
> kcalloc(). If the backend still maps it at free time,
> gnttab_end_foreign_access() defers the grant and takes a page reference
> to keep the memory, but get_page() refuses slab and large kmalloc pages
> with a warning, so kfree() returns memory the backend can still write.
> 
> Use alloc_pages_exact()/free_pages_exact() as grant_table.h requires,
> like commit 5cadd4bb1d7f ("xen/9p: use alloc/free_pages_exact()") did
> for 9p.
> 
> Fixes: b3383974fee2 ("xen: Introduce shared buffer helpers for page directory...")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

