Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921825;
	b=Kt0ODId48XSFAwwNPdGXUMOL/14qpo0XYwUvOv8EzQkV0fjveizN2CtiNrEVpuqtdu+4
	 StiKNqx3VXE/FGNPPylJ4SUFdFSujOVoPASzbT9ycDPPbaaedrVNEJwraJc3XJ5U1nnmF
	 lWmQfMeNxnhZDLvCpMN5hXEtj79MrAx3tiDahcsbM9LE6B/68xgtQpXaG47dAqG6dKnUV
	 VzQwNVrWizLvm72wEN0fdvG2sk45SmzRADBH1Cakzr5uLICzPSv6P/FmNux7E2SmObw2g
	 FriXGAxzhOK3GarXpSN8Fyyl1qBfDiNIiEUya2zN/8ZY5AzMit08tRSR2u9g5V50mJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921825;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DAc5CMSAtroWYTChBq4X5kvuAW/be6XHBXfQD9tW+6U=;
	b=Ug1NTo2ETGljSQWCaKp3bQgIFAThaM0jOF5yioaNVUJYqg8XsGTfyDHRr4NI3fM7rsyo
	 rJbFFHsLK+su9mUQSwXpe4aknnqC6dkzUv2taBo2Dk8/DfD7lVZ7FAQx/ZArJ+QoYxOGO
	 DTDFg7kluLYAPx59XHn6bS35xJTgAI2kC7m3bbcYc/WIBoVyjoFB8YcAHw4sZZNi/cDkd
	 i6yXb9nAbXkNAuxR1Zlu7eb9V0TeqG/+TuQHtBLGxGc7ZSuodL+sx16NCffSkLz6V+Fti
	 UtwPCg2SQXlOHO6EXFzt4j+muK9c2y1pE+Hbw1mOTUB06IimYx6znab+TA7owQgD8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkUyZexx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686DC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkUyZexx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9E21F0092B;
	Thu, 10 Dec 2026 16:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921825;
	bh=DAc5CMSAtroWYTChBq4X5kvuAW/be6XHBXfQD9tW+6U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gkUyZexxR2GLwc0IVzhGMH3ItLxKkeOs/vt1BkWdmlCYEIQ9S3VYAc7spWG+QoXD1
	 DMrJDLw6AgqnyCx58Hw+JSg0YIa6afIuYbby0wl0wY9FikdxsuTSn7ptov3uuBe3xK
	 ZEBgSuGzEO+U7/5ifQEcMca4Dcl9GeiBgLSqwczNcSfvHUsgNEReCQDBGgoDNBBYr3
	 Wr4gEEH0YQIU1Ho6a2Hf9aq9JmXDV7xZbrYGlB6tNEzOvLjnVVGIo4g7aoZ5noMOSz
	 J1xZ31fNeEKGJ3JEjJgRWmxqzksccaAeWaefi4C+oq/k7Fckjgp/VmANZgcE5/4szE
	 Om6IeCa8cQG4g==
Date: Thu, 10 Dec 2026 16:57:03 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Jan Prusakowski <jprusakowski@google.com>
Cc: Chao Yu <chao@kernel.org>, Eric Biggers <ebiggers@google.com>,
	Daeho Jeong <daehojeong@google.com>,
	Hans Holmberg <hans.holmberg@wdc.com>,
	Yonggil Song <yonggil.song@samsung.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] f2fs: compress: abort on read error in
 prepare_compress_overwrite()
Message-ID: <axrZ35-xEdsk8BH_@google.com>
References: <20261207141258.4085122-1-jprusakowski@google.com>
 <20261207141258.4085122-3-jprusakowski@google.com>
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
In-Reply-To: <20261207141258.4085122-3-jprusakowski@google.com>

On 12/07, Jan Prusakowski wrote:
> prepare_compress_overwrite() reads the existing pages of a compressed
> cluster before they are partially overwritten. If a folio is still not
> uptodate after the read, the function releases everything and restarts
> from the beginning.
> 
> When the read failed because of a persistent device I/O error (e.g.
> dm-error in generic/250 and generic/252), every retry fails the same
> way. Commit 3147ee567dd9 ("f2fs: fix potential deadloop in
> prepare_compress_overwrite()") bounded this loop with
> f2fs_handle_page_eio(), so after MAX_RETRY_PAGE_EIO attempts checkpoint
> is stopped with STOP_CP_REASON_READ_DATA. As a result, a read error in a
> single data cluster shuts down the whole filesystem instead of failing
> the write with -EIO.
> 
> Return -EIO as soon as a folio is found not uptodate. Keep calling
> f2fs_handle_page_eio(), so that repeated failures on the same page
> across calls (e.g. from background writeback) still stop checkpoint as
> before. Both callers already handle errors: f2fs_write_begin() fails the
> write, and f2fs_write_cache_pages() stops writeback of the inode and
> returns the error, leaving the pages dirty.
> 
> A folio that disappeared because of truncation (filemap_lock_folio()
> fails) still restarts via release_and_retry, which is now a separate
> error path after the success return.
> 
> While at it, unlock the folios in cc->rpages before dropping our
> references to them in both error paths, so that a folio is never
> touched after its reference is released, and drop the check of ret
> before the success return, which is always true at that point.
> 
> Fixes: 4c8ff7095bef ("f2fs: support data compression")
> Assisted-by: LLM
> Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
> ---
>  fs/f2fs/compress.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
> index ecaabc19a98c..d7839bfd87fe 100644
> --- a/fs/f2fs/compress.c
> +++ b/fs/f2fs/compress.c
> @@ -1287,23 +1287,27 @@ static int prepare_compress_overwrite(struct compress_ctx *cc,
>  
>  		if (!folio_test_uptodate(folio)) {
>  			f2fs_handle_page_eio(sbi, folio->index, DATA);
> -release_and_retry:
> -			f2fs_put_rpages(cc);
> +			ret = -EIO;
> +			/* folio i has been added to cc->rpages as well */
>  			f2fs_unlock_rpages(cc, i + 1);
> -			f2fs_destroy_compress_ctx(cc, true);
> -			goto retry;
> +			goto put_pages;

Chao,
Do we need to do f2fs_handle_page_eio() for DATA here?

>  		}
>  	}
>  
> -	if (likely(!ret)) {
> -		*fsdata = cc->rpages;
> -		*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
> -		return cc->cluster_size;
> -	}
> +	*fsdata = cc->rpages;
> +	*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
> +	return cc->cluster_size;
>  
> -unlock_pages:
> +release_and_retry:
> +	f2fs_unlock_rpages(cc, i);
>  	f2fs_put_rpages(cc);
> +	f2fs_destroy_compress_ctx(cc, true);
> +	goto retry;
> +
> +unlock_pages:
>  	f2fs_unlock_rpages(cc, i);
> +put_pages:
> +	f2fs_put_rpages(cc);
>  	f2fs_destroy_compress_ctx(cc, true);
>  out:
>  	return ret;
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
