Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441894;
	b=XHjdXbiwwt6tiYko82y4EE6U9/wiCLsOURa5JKlA6/+L0KUPJ9brHIovT/yAWe4FPK3u
	 ewLhUMb3On4TTggELAdq5bnKSDlFCSRUKcdfUYmy4lm8hLaMi0eaiFNJ/0jj8lwPMn+Ec
	 XJsxZfhmaqrelcZyjJ3h9uBklS+Mfbym34OR6/I7dtmKXSkoXl2HHijKaEwRVIDveNtrE
	 P42oRbyUqRoo0NDLW5umrij34btKFT+z2vcvogFaPfRZjTHWC0S3P/vylXxlaiHQYo6s4
	 dCu4YRXAYzjBFQXK9cLpXv7caGjyBVnY2J6h2etWT+lEJt/zDTNPNnXXoh77ezfwB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441894;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZY/5Jn07pZdqg4HPlsqPUsBihi9YZLzY3DtJxp4i76Y=;
	b=TIvz55rn0XN6wI6S5nJf5DWfSrROvWT9pOrcHd8Z/NwmcKB00ufDH/GA0en5xXe4q6uw
	 pBGwjeWbofpHGoy6XizMczLXl50lzX3oRAvtSUxiXplfFPezWyePX5rTOSX+ynO77Bmny
	 CnKyKBx+AyvUMZr72Ag9BoaGyn8o6VW0cdGPjkZ075QadAMX5rKpd87ESWEIt+Ls6WElb
	 UWiebP7K+gn5im9GqRiq4OOL9MKsiAN5qIyYSDe2gnpx3jKkVQzIr6DR7jhM/63xuYI7k
	 OxYPmLCJ0DM7FISAcdtmIQU5FB6FEafSiPeWvGWM4sBdNuNtLFMxYAx23hK1fqKsiag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qc2wwqZt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dOTvOeyj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21637606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21637606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qc2wwqZt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dOTvOeyj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797441892;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZY/5Jn07pZdqg4HPlsqPUsBihi9YZLzY3DtJxp4i76Y=;
	b=Qc2wwqZtT8Gw4sxYW6n5EhRt+uz6ea3Zg94/T6QxPEl7TNlneSn4hpESsPpp61DuexEsts
	oW6OTILmB/nTKIwJ+A6Z7gPcyae7RTtuB+pnt/QFYbRUg6LUc8qLlLVoTQKXZOCcQ7xrrl
	ak7DvizJbsm4X47z7a7clO2UTOeXIyw=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-US4uoe17PTClcXeDSvTyDw-1; Wed, 16 Dec 2026 17:24:50 +0000
X-MC-Unique: US4uoe17PTClcXeDSvTyDw-1
X-Mimecast-MFC-AGG-ID: US4uoe17PTClcXeDSvTyDw_1797441889
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56022179fdcso37937121cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797441889; x=1798046689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZY/5Jn07pZdqg4HPlsqPUsBihi9YZLzY3DtJxp4i76Y=;
        b=dOTvOeyjOplm0hzhJe74dwfx3kaC27dkaj0fEG4Rh3YGvPePrLuJ2LTqhGVZZMwUv4
         tr1h6IUOn+TcvX7aqMMIi9NBCeCIKOxgRY/R0OpubP1EYpbosLkvwHqrFJip2a45ZjHz
         uQtcl4LlBTY+UJFPouXRZPlBZ89Kniz/884A+6xEdsrZhKZMfEB6pHTVuIMr15hVhDmT
         8d2jiLGR3ohtE3dXDABCO6A/zQ0nn4tkKOR6NYZPt8KNKoUKqhIeJYq/OYlDX2jLyZpa
         zO8l2FJ8QDx68WgYDTREb6QVlBvWyvYAdJsbP6CoCSJjNURUZBiFtleWHzKZNh7ovuDa
         sTvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441889; x=1798046689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZY/5Jn07pZdqg4HPlsqPUsBihi9YZLzY3DtJxp4i76Y=;
        b=Ynp3dVDqiJ6jpjTvS39f0cjMGf9Rym+hvXhAJ0tfOQqdho1IOk/hpp7eLRTGFuPUkZ
         jBXNWKuUAHywMf47MhRecVbdj/grfHZpwauU54rNn1NJ51/TM++Oea6vjpT55Ae/Uuv+
         win6/pthTchuD/peDd340D9RgZjMiJq8JzX2TujAovPQSiPSA3kflLqrjp7nha7SqIBZ
         /hZPp8ih19QPD8o97z262pqQbIZB04gIPpD5YOn9074k9ggehys8mD8mheQ/+9nLqkVI
         82OJh3SVIJPAwmbPczJk02UhAgdzHeUBj5tixeNcJpY3+fJKTUv3HAhNMfOxU69sr4N9
         jhCQ==
X-Forwarded-Encrypted: i=1; AL+hErGz5B7ywGz/ePg6t70shsIY+RifG9Zclkpu/7gdaRr46pvpX+uF5YH4M6XA644M0l8TqmKGJH3a0QEbbgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESnf79ci01c38Y5ZkuIV4gK2gYqLqjJ+xE+UMt19BcJFRrZt3x
	jFsNudsbKVMdGhu8/hFfU8OMSfo/+4LFD4gOhcI+7luFu2k062OwtIcS4+5FU/JlOG3pRdFgy9r
	5Xj3ktx4QcZLkNbrRt6JtWMRpYgDMJPJUGfBjWwVY5jvbxDpRH3dpcPGYnkEPhUY+UQ==
X-Gm-Gg: AZFdTZdmf31edYAc49mEna0NaX3Prfs71TTijGOcHZ8GJGOrDFROUg1c281Nle3Zvft
	+pTrAyNzB3BSXelH9fd8/Yqjvjadc2bpifRIiTAtxxQ2Yf1fmsG41pBvGDqzYn7buuQxDH6m3ly
	4gYwS3DiZPncaknfVqxyNNS6fil3NGgDm061GREZ1mM35WYAN2s+iHFuQ60NO14g/We6eQeBCgW
	RU1F5JHwqzBOCq3AxQ+wJdaQrT1mcL0PkoMAhh2bytNvHbBxYHH1lQuD3OaGcRZHUMzDtdDxEUw
	1rQkr7Z6PEUTvR67GRMD0ZiwDo+0cEQ/9tqfl08SqtxV6kJiI3MNld9KDyBdYXSJdN51o9FS25w
	jt37Bgfg1aGOSPq9NWJ73uCP79yqzVvGiKg/+edK13+TPlrVitOeam3do7fsQXMIkvD9dgHXexb
	3r0idWuaq5zuFnPhNKB5onFnh+
X-Received: by 2002:ac8:6543:0:b0:560:2503:1dd8 with SMTP id d75a77b69052e-5603dd3aa6bmr51987461cf.57.1797441889097;
        Wed, 16 Dec 2026 09:24:49 -0800 (PST)
X-Received: by 2002:ac8:6543:0:b0:560:2503:1dd8 with SMTP id d75a77b69052e-5603dd3aa6bmr51987011cf.57.1797441888442;
        Wed, 16 Dec 2026 09:24:48 -0800 (PST)
Received: from [10.0.4.228] (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ccc85sm23565921cf.24.2026.12.16.09.24.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:24:47 -0800 (PST)
Message-ID: <e423d2c4-b1d1-434a-bdf9-10b308f5f43f@redhat.com>
Date: Wed, 16 Dec 2026 11:24:46 -0600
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
Subject: Re: [PATCH v3 1/2] xfs: reuse the refcount cursor in getbmap
To: Shida Zhang <zhangshida@kylinos.cn>, Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Christoph Hellwig <hch@infradead.org>, "Darrick J . Wong"
 <djwong@kernel.org>, Brian Foster <bfoster@redhat.com>,
 zhangshida2026@163.com
References: <20261216141454.1903868-1-zhangshida@kylinos.cn>
 <20261216141454.1903868-2-zhangshida@kylinos.cn>
Content-Language: en-US
From: Eric Sandeen <sandeen@redhat.com>
In-Reply-To: <20261216141454.1903868-2-zhangshida@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 8:14 AM, Shida Zhang wrote:
> GETBMAPX reports a file's extent map: xfs_fsr defrag, xfsdump and
> xfs_io bmap call it, and on a reflinked file it must mark which extents
> are shared.
> 
> Every written extent pays two costs.  xfs_getbmap_report_one() calls
> xfs_reflink_trim_around_shared(), which allocates and frees a refcount
> btree cursor, and xfs_refcount_find_shared() searches the refcount btree
> from the root.  A fresh cursor re-reads the AGF and root block each time.
> 
> Keep one cursor per AG: look up as before, but reuse the cursor, the AGF
> buffer and one empty transaction across the extents of the walk.  This
> does not change how a query is answered; it removes the per-extent
> cursor setup.  The cursor is dropped when the AG changes and at least
> every XFS_REFLINK_SHARED_BATCH (128) queries, so a long walk cannot hold
> the AGF buffer and cursor lock indefinitely.  A walk with a single
> extent (or a fork that cannot be shared) takes the original one-shot
> path.
> 
> The empty transaction (as xfs_ioc_getfsmap uses) makes btree reads take
> the recursive buffer-lock path, so a corrupt refcount btree cycle is
> reported as -EFSCORRUPTED instead of self-deadlocking the reused cursor;
> it is allocated before the inode lock is taken (the transaction alloc is
> GFP_KERNEL without __GFP_NOLOCKDEP, unlike the btree cursor alloc) and
> reused for the whole walk.
> 
> Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
> -d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe), mean of three interleaved A/B
> runs, srcversion verified per leg:
> 
>                       original    this patch
>   contiguous 10000    12860 us    4257 us  (3.0x)
>   scattered 3000       3899 us    2285 us  (1.7x, no regression)
> 
> The AGF hold was measured against a concurrent allocation-churn writer in
> the same AG (single-AG filesystem, 4K create/write/unlink, 3000 ops x 3
> interleaved runs, p50 / p99 in us):
> 
>   no getbmap loop      20.9 / 199-210  (control)
>   batch 16             22.1 / 215-248
>   batch 1024           21.2 / 217-226
>   batch 128            25.9 / 223-295

Weird. Why would 128 be worse than both 16 and 1024? Is this just noise?

> 
> The writer's p99 is unchanged at every batch, including 1024; the spread
> is the churn workload's own tail (the control shows the same 1.6-3.4 ms
> at p99.9).  128 keeps a later patch in this series in the 97%-of-peak
> range for the forward-advance case.

That 2nd patch may or may not survive review so probably best to justify
this batch size without referencing other work to follow.

> 
> Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
> ---
>  fs/xfs/xfs_bmap_util.c |  31 +++++++++++--
>  fs/xfs/xfs_reflink.c   | 103 ++++++++++++++++++++++++++++++++++-------
>  fs/xfs/xfs_reflink.h   |  23 +++++++++
>  3 files changed, 136 insertions(+), 21 deletions(-)
> 
> diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
> index 4808bb728a9..613ee2e044c 100644
> --- a/fs/xfs/xfs_bmap_util.c
> +++ b/fs/xfs/xfs_bmap_util.c
> @@ -147,13 +147,18 @@ xfs_getbmap_report_one(
>  	struct getbmapx		*bmv,
>  	struct kgetbmap		*out,
>  	int64_t			bmv_end,
> -	struct xfs_bmbt_irec	*got)
> +	struct xfs_bmbt_irec	*got,
> +	struct xfs_reflink_shared_cache *cache)
>  {
>  	struct kgetbmap		*p = out + bmv->bmv_entries;
>  	bool			shared = false;
>  	int			error;
>  
> -	error = xfs_reflink_trim_around_shared(ip, got, &shared);
> +	if (cache)
> +		error = xfs_reflink_trim_around_shared_cached(ip, got,
> +				&shared, cache);
> +	else
> +		error = xfs_reflink_trim_around_shared(ip, got, &shared);
>  	if (error)
>  		return error;
>  
> @@ -260,6 +265,8 @@ xfs_getbmap(
>  	struct xfs_bmbt_irec	got, rec;
>  	xfs_filblks_t		len;
>  	struct xfs_iext_cursor	icur;
> +	struct xfs_reflink_shared_cache cache = {};
> +	bool			use_cache = false;
>  
>  	if (bmv->bmv_iflags & ~BMV_IF_VALID)
>  		return -EINVAL;
> @@ -329,6 +336,14 @@ xfs_getbmap(
>  		else
>  			max_len = XFS_ISIZE(ip);
>  
> +		/*
> +		 * Allocate the empty transaction before taking ILOCK: the
> +		 * transaction alloc is GFP_KERNEL without __GFP_NOLOCKDEP,
> +		 * unlike the btree cursor alloc, and would otherwise record
> +		 * an ILOCK -> fs_reclaim dependency under lockdep.
> +		 */
> +		cache.tp = xfs_trans_alloc_empty(mp);

This looks like an unconditional transaction allocation, when it won't be used
at all for non-reflinked, single-extent, or realtime files, right?

> +
>  		lock = xfs_ilock_data_map_shared(ip);
>  		break;
>  	}
> @@ -347,6 +362,13 @@ xfs_getbmap(
>  		goto out_unlock_ilock;
>  	}
>  
> +	/*
> +	 * Only the data fork of a reflinked inode can have shared extents, and
> +	 * a walk with a single extent has nothing to amortize the cached
> +	 * cursor over.
> +	 */
> +	use_cache = (whichfork == XFS_DATA_FORK && ifp->if_nextents > 1);

i.e. if this is false, then the abovec trans_alloc was wasteful?

The rest of this review is mostly nitpicks FWIW>

> +
>  	if (bmv->bmv_length == -1) {
>  		max_len = XFS_FSB_TO_BB(mp, XFS_B_TO_FSB(mp, max_len));
>  		bmv->bmv_length = max(0LL, max_len - bmv->bmv_offset);
> @@ -395,7 +417,7 @@ xfs_getbmap(
>  		rec = got;
>  		do {
>  			error = xfs_getbmap_report_one(ip, bmv, out, bmv_end,
> -					&rec);
> +					&rec, use_cache ? &cache : NULL);
>  			if (error || xfs_getbmap_full(bmv))
>  				goto out_unlock_ilock;
>  		} while (xfs_getbmap_next_rec(&rec, bno));
> @@ -420,9 +442,12 @@ xfs_getbmap(
>  	}
>  
>  out_unlock_ilock:
> +	xfs_reflink_shared_cache_done(&cache, error);
>  	xfs_iunlock(ip, lock);
>  out_unlock_iolock:
>  	xfs_iunlock(ip, XFS_IOLOCK_SHARED);
> +	if (cache.tp)
> +		xfs_trans_cancel(cache.tp);
>  	return error;
>  }

That unwinding strikes me as a bit confusing. After calling xfs_reflink_shared_cache_done,
we're not actually done, and must still cancel cache.tp?
 
Would something like this work:

  static inline void
  xfs_reflink_shared_cache_destroy(struct xfs_reflink_shared_cache *cache, int error)
  {
          xfs_reflink_shared_cache_done(cache, error);
          if (cache->tp) {
                  xfs_trans_cancel(cache->tp);
                  cache->tp = NULL;
          }
  }

(maybe consider s/xfs_reflink_shared_cache_done/xfs_reflink_shared_cache_drop/ since
we're not really done until tp is canceled?)

and then:

  out_unlock_ilock:
          xfs_iunlock(ip, lock);
  out_unlock_iolock:
          xfs_iunlock(ip, XFS_IOLOCK_SHARED);
          xfs_reflink_shared_cache_destroy(&cache, error);
          return error;

(I have not tested or thought too hard about that, the two-step cleanup in the out: labels
just kind of stuck out as potentially fragile.)

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec..10e28fafbc0 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c
> @@ -125,14 +125,35 @@
>   * ioend, the better.
>   */
>  
> +/*
> + * Release the cached cursor and AGF buffer.  The caller owns cache->tp and
> + * cancels it once the walk is done.
> + */
> +void
> +xfs_reflink_shared_cache_done(
> +	struct xfs_reflink_shared_cache *cache,
> +	int			error)
> +{
> +	if (cache->cur) {
> +		xfs_btree_del_cursor(cache->cur, error);
> +		cache->cur = NULL;
> +	}
> +	if (cache->agf_bp) {
> +		xfs_trans_brelse(cache->tp, cache->agf_bp);
> +		cache->agf_bp = NULL;
> +	}
> +	cache->pag = NULL;
> +	cache->nr_queries = 0;
> +}
> +
>  /*
>   * Given a file mapping for the data device, find the lowest-numbered run of
>   * shared blocks within that mapping and return it in shared_offset/shared_len.
>   * The offset is relative to the start of irec.
>   *
> - * If find_end_of_shared is true, return the longest contiguous extent of shared
> - * blocks.  If there are no shared extents, shared_offset and shared_len will be
> - * set to 0;
> + * If find_end_of_shared is true, return the longest contiguous extent of
> + * shared blocks.  If there are no shared extents, shared_offset and
> + * shared_len will be set to 0;
>   */
>  static int
>  xfs_reflink_find_shared(
> @@ -141,7 +162,8 @@ xfs_reflink_find_shared(
>  	const struct xfs_bmbt_irec *irec,
>  	xfs_extlen_t		*shared_offset,
>  	xfs_extlen_t		*shared_len,
> -	bool			find_end_of_shared)
> +	bool			find_end_of_shared,
> +	struct xfs_reflink_shared_cache *cache)
>  {
>  	struct xfs_buf		*agbp;
>  	struct xfs_perag	*pag;
> @@ -152,15 +174,37 @@ xfs_reflink_find_shared(
>  	pag = xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
>  	orig_bno = XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
>  
> -	error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
> -	if (error)
> -		goto out;
> +	if (cache) {
> +		/* Reuse the cached cursor while the extent stays in this AG. */
> +		if (cache->pag != pag) {
> +			xfs_reflink_shared_cache_done(cache, 0);
> +			error = xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
> +			if (error)
> +				goto out;
> +			cache->cur = xfs_refcountbt_init_cursor(mp, cache->tp,
> +					agbp, pag);
> +			cache->agf_bp = agbp;
> +			cache->pag = pag;
> +		}
>  
> -	cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> -	error = xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
> -			&found_bno, shared_len, find_end_of_shared);
> -	xfs_btree_del_cursor(cur, error);
> -	xfs_trans_brelse(tp, agbp);
> +		error = xfs_refcount_find_shared(cache->cur, orig_bno,
> +				irec->br_blockcount, &found_bno, shared_len,
> +				find_end_of_shared);
> +		if (error)
> +			xfs_reflink_shared_cache_done(cache, error);
> +		else if (++cache->nr_queries >= XFS_REFLINK_SHARED_BATCH)
> +			xfs_reflink_shared_cache_done(cache, 0);
> +	} else {
> +		error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
> +		if (error)
> +			goto out;
> +		cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> +		error = xfs_refcount_find_shared(cur, orig_bno,
> +				irec->br_blockcount, &found_bno,
> +				shared_len, find_end_of_shared);
> +		xfs_btree_del_cursor(cur, error);
> +		xfs_trans_brelse(tp, agbp);
> +	}
>  
>  	if (!error && *shared_len)
>  		*shared_offset = found_bno - orig_bno;
> @@ -226,11 +270,12 @@ xfs_reflink_find_rtshared(
>   * start of the shared extent.  If there are no shared regions that
>   * overlap, just return the original extent.
>   */
> -int
> -xfs_reflink_trim_around_shared(
> +static int
> +__xfs_reflink_trim_around_shared(
>  	struct xfs_inode	*ip,
>  	struct xfs_bmbt_irec	*irec,
> -	bool			*shared)
> +	bool			*shared,
> +	struct xfs_reflink_shared_cache *cache)
>  {
>  	struct xfs_mount	*mp = ip->i_mount;
>  	xfs_extlen_t		shared_offset, shared_len;
> @@ -244,12 +289,14 @@ xfs_reflink_trim_around_shared(
>  
>  	trace_xfs_reflink_trim_around_shared(ip, irec);
>  
> -	if (XFS_IS_REALTIME_INODE(ip))
> +	if (XFS_IS_REALTIME_INODE(ip)) {
> +		/* The RT refcount walk has no cache: one query per extent. */
>  		error = xfs_reflink_find_rtshared(mp, NULL, irec,
>  				&shared_offset, &shared_len, true);
> +	}
>  	else

style nit, else goes on previous line, not by itself.

>  		error = xfs_reflink_find_shared(mp, NULL, irec,
> -				&shared_offset, &shared_len, true);
> +				&shared_offset, &shared_len, true, cache);
>  	if (error)
>  		return error;
>  
> @@ -278,6 +325,25 @@ xfs_reflink_trim_around_shared(
>  	return 0;
>  }
>  
> +int
> +xfs_reflink_trim_around_shared(
> +	struct xfs_inode	*ip,
> +	struct xfs_bmbt_irec	*irec,
> +	bool			*shared)
> +{
> +	return __xfs_reflink_trim_around_shared(ip, irec, shared, NULL);
> +}
> +
> +int
> +xfs_reflink_trim_around_shared_cached(
> +	struct xfs_inode	*ip,
> +	struct xfs_bmbt_irec	*irec,
> +	bool			*shared,
> +	struct xfs_reflink_shared_cache *cache)
> +{
> +	return __xfs_reflink_trim_around_shared(ip, irec, shared, cache);
> +}
> +
>  int
>  xfs_bmap_trim_cow(
>  	struct xfs_inode	*ip,
> @@ -1803,7 +1869,8 @@ xfs_reflink_inode_has_shared_extents(
>  					&shared_offset, &shared_len, false);
>  		else
>  			error = xfs_reflink_find_shared(mp, tp, &got,
> -					&shared_offset, &shared_len, false);
> +					&shared_offset, &shared_len,
> +					false, NULL);
>  		if (error)
>  			return error;
>  
> diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
> index 683c1841e64..e9c5fc2d648 100644
> --- a/fs/xfs/xfs_reflink.h
> +++ b/fs/xfs/xfs_reflink.h
> @@ -6,6 +6,7 @@
>  #ifndef __XFS_REFLINK_H
>  #define __XFS_REFLINK_H 1
>  
> +

Nit: pointless new line here

>  /*
>   * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
>   * to do so when an inode has dirty cache or I/O in-flight, even if no shared
> @@ -25,8 +26,30 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
>  	return true;
>  }
>  
> +/* Release the cached AGF/cursor after this many extents to bound lock hold. */
> +#define XFS_REFLINK_SHARED_BATCH	128

This is only used in xfs_reflink.c now, so I'm not sure it needs to be in a
header?

> +
> +/* Cached refcount btree cursor for repeated shared-extent queries. */
> +struct xfs_reflink_shared_cache {
> +	struct xfs_btree_cur	*cur;		/* cached cursor */
> +	/*
> +	 * AGF buffer and AG.  agf_bp is the reference this cache owns (the
> +	 * cursor only points at it); pag is borrowed from the cursor, which
> +	 * holds the group reference, so it needs no reference of its own.
> +	 */
> +	struct xfs_buf		*agf_bp;
> +	struct xfs_perag	*pag;
> +	struct xfs_trans	*tp;		/* empty trans, caller-owned */
> +	unsigned int		nr_queries;	/* queries since last release */
> +};
> +
> +void xfs_reflink_shared_cache_done(struct xfs_reflink_shared_cache *cache,
> +		int error);
>  int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
>  		struct xfs_bmbt_irec *irec, bool *shared);
> +int xfs_reflink_trim_around_shared_cached(struct xfs_inode *ip,
> +		struct xfs_bmbt_irec *irec, bool *shared,
> +		struct xfs_reflink_shared_cache *cache);
>  int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
>  		bool *shared);
>  

