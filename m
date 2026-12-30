Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662665;
	b=jKIhU+b7Fase9HGrt1eC7bGT0k+iVzD8HSpgIgMUjm/l8cBZf+BWVAteAWcUSZHbms6J
	 lubBA/JOfJkUYJyuIFFmHnMALacFkfi14wgfQlMux6VNd11vnOn3buZfbWIHUoFpgM4rt
	 rt/PBwNsTyDZPR8UIy5qdI42ILpmi8gvAU+fx/aCrItOv7MlkciLpWw/EFvTbfKqE+bwD
	 D8jCiG+zRtcTyv2dpiJni+vPfmOQUjSzgV7jrNiiO2UL0wsB16S6OTjbDt/dzqmiAz6Lk
	 rHL/UyQGU2Od0KU7DEwuO7neGXqwA1NTySwnnZrGD1ntZ6QEZozqDrPTVByASraCdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+BiK4RmCbVhT0Jilo5Lwv2US5eHZOvZPY7bvQSLYceE=;
	b=qG3rP9vj7uCQlFLAEWhx6b5TuBjU/9Ib42RjqrnSD33ebqM9afNNkyzbSt0VZ+L/uI5U
	 K5xN8RtO4u5NkVWhDh427PlcnGCv1xhX/txjla/DOsZ4JimgZchVJU9o5Azx2/IVFnKvs
	 c1nX2RCJpR0zz4DdLcBv/ddOEYdXYCUyR6ND/YVrkaZoh0w/WnZPISnFVTH5WARj0EfFh
	 ISj5PXao6fNsxAzGIjgfYth+5BclkA0GDdVy9fr9klb7Gsjy7BcabKEBN+ks8TGvxpk01
	 PlFO4ttWg5q5M4OHitYqW0QNEmtij3CPnuJa2MznEWUbFFdCuXrE+zAGDiSVT0W4pzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzQlN1kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13170606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzQlN1kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8551F000DA;
	Wed, 30 Dec 2026 20:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662664;
	bh=+BiK4RmCbVhT0Jilo5Lwv2US5eHZOvZPY7bvQSLYceE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DzQlN1kkHG68/XktkwLHNkltolem4pVPCCi8WEoyb/NHZ+3DNrryG1cWv730HbZha
	 +JHHfFTFwKpvOkAqMC2TC0EdUDUPFomFU9L+W3BjKlqIl61nAyG8yMoYBU1P//Hf97
	 KTdNBevRBpU5qm3C3YkCVx33MYpGT2GE+IXhDONZZy+9xc++weoHCIutwZ+fWkZXZG
	 PCZ3ulwAtn+OghffBWXKucJgT6JTcDp29nxNIujTyBpQulxQO/SUln6CWZ9/7Pmo9+
	 qPoS/2hS0fW340oWSTNhEG2kwLn/NCujTGl8KHGCKmaCcBzWh08OjXaAsfa+xt8hWX
	 SeApvbZrQI92Q==
Date: Wed, 30 Dec 2026 12:31:03 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH] f2fs: unify bio crypt context setup and merge checks
Message-ID: <20261230203103.GA2538@quark>
References: <20261230192004.2433114-1-jaegeuk@kernel.org>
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
In-Reply-To: <20261230192004.2433114-1-jaegeuk@kernel.org>

On Wed, Dec 30, 2026 at 07:20:04PM +0000, Jaegeuk Kim via Linux-f2fs-devel wrote:
> Currently, f2fs_set_bio_crypt_ctx() is duplicated right after every
> __bio_alloc() call in the page I/O paths (f2fs_submit_page_bio(),
> f2fs_merge_page_bio(), and f2fs_submit_page_write()), while
> f2fs_crypt_mergeable_bio() is checked alongside io_is_mergeable() in
> f2fs_submit_page_write(). Meanwhile, the cache I/O paths
> (f2fs_submit_cache_read() and f2fs_submit_cache_write()) bypass both
> helpers even for GC data I/O where fio->folio is populated.
> 
> Move f2fs_set_bio_crypt_ctx() into __bio_alloc() and
> f2fs_crypt_mergeable_bio() into io_is_mergeable(), guarded by
> fio->folio so that metadata and node cache I/O are unaffected while
> all folio-backed I/O (including cache-based GC data I/O) goes through
> the same crypto context and mergeability helpers.
> 
> Also simplify io_is_mergeable() to check !io->bio internally, drop the
> now-unused fio_lblk local variables, and use folio_inode() in
> add_ipu_page().
> 
> No functional change.
> 
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
> ---
>  fs/f2fs/data.c | 76 ++++++++++++++++++++++++--------------------------
>  1 file changed, 36 insertions(+), 40 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index c5957a149cfd..b60560e8f7ba 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -624,6 +624,21 @@ static blk_opf_t f2fs_io_flags(struct f2fs_io_info *fio)
>  	return op_flags;
>  }
>  
> +static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
> +				  pgoff_t first_idx,
> +				  const struct f2fs_io_info *fio,
> +				  gfp_t gfp_mask)
> +{
> +	/*
> +	 * The f2fs garbage collector sets ->encrypted_page when it wants to
> +	 * read/write raw data without encryption.
> +	 */
> +	if (!fio || (!fio->encrypted_page && !fio->is_cache))
> +		fscrypt_set_bio_crypt_ctx(bio, inode,
> +				(loff_t)first_idx << inode->i_blkbits,
> +				gfp_mask);
> +}

The comments in both f2fs_set_bio_crypt_ctx() and
f2fs_crypt_mergeable_bio() should be updated to mention ->is_cache too.

As a separate cleanup, ->encrypted_page appears to be dead code since
commit 7a1cf2a76b710 ("f2fs: cache: use meta cache").

> +static bool io_is_mergeable(struct f2fs_sb_info *sbi,
>  					struct f2fs_bio_info *io,
>  					struct f2fs_io_info *fio,
>  					block_t last_blkaddr,
>  					block_t cur_blkaddr)
>  {
> -	if (!page_is_mergeable(sbi, bio, last_blkaddr, cur_blkaddr))
> +	if (!io->bio)
> +		return true;
> +	if (!page_is_mergeable(sbi, io->bio, last_blkaddr, cur_blkaddr))
> +		return false;
> +	if (!io_type_is_mergeable(io, fio))
>  		return false;
> -	return io_type_is_mergeable(io, fio);
> +	if (fio->folio &&
> +	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
> +			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
> +		return false;
> +	return true;
>  }

Returning true from io_is_mergeable() when !io->bio is confusing, since
there is no bio to merge into.

Better to keep 'if (io->bio && !io_is_mergeable(...))' in the two
callers, while still dropping the redundant 'struct bio *bio' parameter.

>  			if (f2fs_crypt_mergeable_bio(*bio,
> -					fio_folio->mapping->host,
> +					folio_inode(fio_folio),
>  					fio_lblk, fio) &&

This is an unrelated change and the only folio_inode() call in fs/f2fs/,
whereas the rest of the file uses fio_inode(fio).  Perhaps use
fio_inode(fio) consistently.

- Eric
