Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308162;
	b=HSpn/uXr1i3Tg2rQKcNqE3kMd1vbyGa8rYtOtq+rvI+HP4M+xrHwUo1ngf0VBVJh4ZRu
	 ZkCXL82xUIKCwfsKm9ugUIg/XCfcxUeKca35ARwQGQGyHNgloaqMeWjomU7r4AJk8EnXI
	 Cx9K8Al4H4FONIown4mBwklguo4ReSMSBDa4jYoJqlHw8ONNc0isOyk0XwlEZQdTlIBwR
	 OZWxt7kgAijWDNSlTHn1UBtRrva1pT4XNHA8nvFB/U0/UOPYf5AAnB5b1xwZGX7AqnvWr
	 jmXESZDB0xZsPJum92tvnd8j1KFbhiblUHl66ryDdTGdBagU2bnjDUfJ6WcT8FXxO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308162;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZfIWeUkLgKwD9uOjyyaHuM2ETMB5FE7mHJtMmgutLfI=;
	b=WDRPgDFWhRz2361SfT5wg6CE129AMaBB97HHdpuWjcI+UaBdCFvrTBtJq2LPKTZjn41/
	 K+i0M7EYDsT6+Fx2rl8IYfE4apk8bcFhSQR8wBKU46K3wmnvCQXfPGkHamvOYkLv64ZAz
	 h9cvnVo+9Zi2Z2YRlxP9dt5UTGYqovq0YXNYc+PcfNxqSSm78S3N3tcQGd74xcIdHuLtf
	 UtobpdSIemBrU6K9Q4ykNHKC1+9lATtT6HAHunkpG8qrkpPrGL8FUzYpn6H0HVVPB9hfO
	 LiUxmO6MDeVUMjI4zgmRuRCLpsSpInFJY1eCR2aet9SRHmJkUSlgpiRglRJuRH0WjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RDOX/yHb";
	arc=none smtp.remote-ip=95.215.58.117
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF0606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RDOX/yHb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sDpN/V7ZZ+tvVqaRsebHUavraugGN6uMyfkjPEzzLe8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308159; v=1; x=1796912959;
 b=RDOX/yHbh3vApQXIQAab7LBNq+MRV731ojU56SKfIRcGBLbp9qoN/jix6jMh1NOLlRd1Bua2
 j/RG67yXpIWdDeEpqNDGL08arBv8/gSh3xRdEwptVi6vaR6HD6ojifUjCuOfFUDasrxrnvSB5N3
 4gXBkD7bXNuvepNUab5DLSes=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7eb592b1862e2177;
	Thu, 03 Dec 2026 14:29:19 +0000
X-Mizu-Trace-ID: 7eb592b1862e2177
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:28:59 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 04/14] fs/buffer: specify SLAB_MAY_ACCOUNT
 for buffer_head cache
Message-ID: <axF8lYTLSa4XsoZX@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>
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
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-4-096800aa3330@kernel.org>

On Wed, Oct 21, 2026 at 12:46:45PM +0100, Harry Yoo (Meta) wrote:
> Buffer heads are allocated with __GFP_ACCOUNT to charge them to the
> memcg of the folio they are attached to. Specify SLAB_MAY_ACCOUNT when
> the object may be charged to a memcg. __GFP_ACCOUNT without
> SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: ext4_getblk() -> folio_alloc_buffers(GFP_NOFS | __GFP_ACCOUNT)
>   -> alloc_buffer_head() -> kmem_cache_zalloc(bh_cachep)
> 
> Assisted-by: LLM
> Cc: Alexander Viro <viro@zeniv.linux.org.uk>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/buffer.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
