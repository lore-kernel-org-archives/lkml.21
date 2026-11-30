Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011025;
	b=Aw3jful7lUbTYMfRcUVi3RHQtxcsl6c/lpIyjwu+/4k/LrjKcHyI4vcWcHrA+l7GvNPj
	 dADNgLQMrf+am0AnLEjou96CamPRbgBr5puQpo8MUK2nS33EZT7VF2a+b857MahLM80CO
	 cvAaQnbCtKhjfaXu2oeSTMjwWqi1rm8EkEftfDtxeLBDh+lGO/1APr7UjBNRBwym7dGDw
	 dZiRgQxo2XbLTySKBiYQobDgByzAJLJsUDjc8GoEJc98p387dMk9p/xE6Uii4I0kGYR08
	 LfiDRBxjxvIg9lbdpfIB0Zok5tHtJxUmKmu3YqsRscOdq6G7bCSPmkenC23qr1jWf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011025;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cW30ydq0BtWSM+lLmY0Kqa9E3o66lqqL4imBrv7IaxU=;
	b=ziqRRvhmQggAbE33sUYl2j5ywyLsYWvgMbV060+3NV8NGhu028lauxcwXYnspAub1FX9
	 rBrytmD9OXwsO8P1rWFFaqgATxxoq2nn/QOxJiMA1wPjzePzXwg6zbph3Aud7YujNftl3
	 wtsi2uSQEEfN/nscfx7cyNhsoxeqor7B7Js98FZ6OZ3tRWjj8RP0LVr9Rr68W37mEAJSk
	 G0Pbkf/fcfCmk8jPjjmCoJIPovMMLu3dz7wSLM3uQKs/z2McdTAsQux7V3bsph+bW0hBk
	 tDh3BOok69e3uuUoI1FbTV+DrfH7mLTPljveYtea2N3qltT4GxQnDjeAtlLkTzYAj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmXOB+j5;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BA2606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BA2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vmXOB+j5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E+1bXjd5rsaWHyO+Mg/4/a2jLnJDx/HYYCG9eIiS8eI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796011021; v=1; x=1796615821;
 b=vmXOB+j5si2dt/gE3Lx7B3R669Z4DUQPdjIXr8v4G9YC4xoLp0Wdhxg+Jv9MHh4YIb7cfmxI
 apGPaoXNUp/sxK+JOOzLgi1EH5BcePbKpS9d11d0oVpUmi/67osuFWNHBSvvdav3LLOkOIufu0K
 hYvxw2mbVWhhh0e1jOR7nJ9Q=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7d9b14a34f30ac68;
	Mon, 30 Nov 2026 03:57:01 +0000
X-Mizu-Trace-ID: 7d9b14a34f30ac68
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 03:56:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS macros
Message-ID: <awzv3V3ioGi1SQN6@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-3-37b1631a67b5@kernel.org>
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
In-Reply-To: <20261124-kmalloc-entry-rework-v1-3-37b1631a67b5@kernel.org>

On Tue, Nov 24, 2026 at 05:30:04PM +0100, Vlastimil Babka (SUSE) wrote:
> Now that kmem_buckets allocations have their own entry points, we can
> drop the corresponding macros for kmalloc functions. BUCKET_PARAMS can
> be dropped completely and KMALLOC_PARAMS users can use TOKEN_PARAMS for
> handling just the randomization tokens.
> 
> Passing hardcoded NULL kmem_buckets pointer to __do_kmalloc_node() is
> cheap because it (and everything that cares about the pointer) is
> inlined.
> 
> This has a minor reduction effect on kmalloc_node() family of callers
> not passing the NULL buckets pointer anymore with CONFIG_SLAB_BUCKETS=y,
> as expected.
> 
> add/remove: 1/1 grow/shrink: 51/217 up/down: 1316/-1798 (-482)
> 
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  include/linux/slab.h | 37 ++++++++-----------------------------
>  mm/slub.c            | 19 ++++++++-----------
>  2 files changed, 16 insertions(+), 40 deletions(-)
> 
> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index 46ecf99f044e..bf6ce52fd105 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -933,27 +933,6 @@ void *kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *cachep, gfp_t gfp,
>  
>  unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
>  
> -/*
> - * These macros allow declaring a kmem_buckets * parameter alongside size, which
> - * can be compiled out with CONFIG_SLAB_BUCKETS=n so that a large number of call
> - * sites don't have to pass NULL.
> - */
> -#ifdef CONFIG_SLAB_BUCKETS
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size), kmem_buckets *(_b)
> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size), (_b)
> -#define PASS_BUCKET_PARAM(_b)		(_b)
> -#else
> -#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size)

We still have two leftovers:

tools/lib/python/kdoc/xforms_lists.py:95:        (CMatch("DECL_BUCKET_PARAMS"), r"\1, \2"),
tools/unittests/test_cmatch.py:351:        (CMatch("DECL_BUCKET_PARAMS"), r"\1, \2"),

> -#define PASS_BUCKET_PARAMS(_size, _b)	(_size)
> -#define PASS_BUCKET_PARAM(_b)		NULL
> -#endif
> -
> -#define DECL_KMALLOC_PARAMS(_size, _b, _token) DECL_BUCKET_PARAMS(_size, _b) \
> -					       DECL_TOKEN_PARAM(_token)
> -
> -#define PASS_KMALLOC_PARAMS(_size, _b, _token) PASS_BUCKET_PARAMS(_size, _b) \
> -					       _PASS_TOKEN_PARAM(_token)
> -

-- 
Thanks,
Hao
