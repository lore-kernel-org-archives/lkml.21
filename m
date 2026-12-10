Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923098;
	b=YkEgsWGwTKuURGLeF/7y3w8aO6H4iQPDTtIoB5gwuQ2l/kCTnOmddoQnUtMqwIzGcBar
	 w8vMqYT3L3UCKyQBQl3irJPk9Dg69fv9lsYnsp9S2iiiKI51IvYDoFYu/M0e0MDfuoHI8
	 rf2b2S9Iku0c3Tmy5rrSxNd+mJcll3YON2/xM1Tl6BdCPfH7kLl7AzLIwGdPrf8eWfoxn
	 CEorhRYPh6gw6nIZsW+uVXcwfxUWqcahOYjJhY+LZ+a+3wx98318GhNmEKFeeDp5Y8Ghd
	 HGfWJalz9UYbl+jr/hHLKG97wRHVR2DAVfit5q+qdsHk0gBfaQy03eFINQ7IJlFgz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923098;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MfZzpirbxfsijiKPWrj9bwPLrxWBEaVeJV0mwEjeAnc=;
	b=s45qOCtbnfJI94URa5vNe4GVjhW5izyqrUuDQxYJCwt5T3ik2ylvvbNvvm994ItoV810
	 hZpbIhn5yEvXrCWuo2DiBqSt+NDoiBBmGVrP9N3u8ZhenOjFMuHgMb1laaKwFA4l6aOLu
	 R0G+pLdSarfDVmIiP/ykJ+TMuK1x+P2dg1uABxCkm0LNkgppvIke5LCm+dcAh1+Tp+Net
	 rUWRYovCe7pofC47cJhXGguT3KCnhHg98WJkBUrlyGPSGJvTyxEdx5MxgjuHOutmVPXxV
	 FdE4r3nHd6wPNRJ/RwvMljWjwm+2+pgvtHUTdNYGV3bcQsBVNCdiDOzYlRcWeziCC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhgxgQc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC5606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhgxgQc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFFB1F0092B;
	Thu, 10 Dec 2026 17:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923098;
	bh=MfZzpirbxfsijiKPWrj9bwPLrxWBEaVeJV0mwEjeAnc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AhgxgQc9qRBECZH4FW5XVKL5tO315n/MgOtO7bPtYKjt9kUbYWVYo2cgaB+zPSCtP
	 BN8qc4iaOne+Zdd80AIHiyle14QR++k9Jh70pwsgg7PUcyT5c8xr+1O9+Xmd78yaIx
	 KkgHjnaIzYc4DjIhMgteZ8gVnOZS+hUAGu4k24c4AmdEPQa3KaAuJr7OKFOrMTKJlS
	 8x8LpHyQo5Wxr2rqeBNR8u3ygmthGZar7t2aWGsTyHAQewNRbOJM86UW8hacuj5Oes
	 iGBVGpFVY4yxqf6AIjVl6x0zVNCo0wbQGMz4kbPNsS9HkRVbTNvmKsBHzp25F9g9Rz
	 BPukwaMj44P0Q==
Date: Thu, 10 Dec 2026 17:18:16 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Jan Prusakowski <jprusakowski@google.com>
Cc: Chao Yu <chao@kernel.org>, linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix stale extent cache in inode page
 after truncation
Message-ID: <axre2EPuMfozL7SL@google.com>
References: <20261019130241.3751829-1-jprusakowski@google.com>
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
In-Reply-To: <20261019130241.3751829-1-jprusakowski@google.com>

Still a problem?

On 10/19, Jan Prusakowski via Linux-f2fs-devel wrote:
> During generic/475 (fsstress with dm-error), orphan inode recovery on
> remount can fail in sanity_check_extent_cache() with a stale on-disk
> extent (ri->i_ext) whose blocks have already been invalidated in the SIT
> bitmap:
> 
>   F2FS-fs (dm-0): Inconsistent error blkaddr:212341, sit bitmap:0
>   F2FS-fs (dm-0): sanity_check_extent_cache: inode (ino=14f2) extent info
>                   [212341, 109, 1] is incorrect, run fsck to fix
> 
> This happens for two reasons:
> 
> 1. In f2fs_drop_inode(), when an unlinked inode has I_SYNC set by a
>    concurrent __writeback_single_inode(), f2fs_destroy_extent_node() only
>    frees the rbtree nodes while leaving et->largest intact and without
>    setting FI_NO_EXTENT. Concurrent writeback in f2fs_write_inode() ->
>    f2fs_update_inode_page() can race with f2fs_truncate() and write a
>    stale et->largest into ri->i_ext after blocks have been invalidated in
>    the SIT bitmap. Call f2fs_drop_extent_tree() instead so FI_NO_EXTENT
>    is set and et->largest.len is zeroed before truncation.
> 
> 2. During truncation (including f2fs_evict_inode() -> f2fs_delete_inode()
>    -> f2fs_truncate() where I_FREEING is set and f2fs_pre_evict_inode()
>    has already destroyed the in-memory extent_tree),
>    f2fs_truncate_data_blocks_range() clears ri->i_addr[] directly in the
>    inode cached block (marking ientry dirty) and invalidates the blocks
>    in the SIT bitmap, but does not call f2fs_update_inode() to
>    synchronize ri->i_ext in ientry. Because igrab() returns NULL for an
>    I_FREEING inode, both f2fs_sync_inode_meta() and flush_dirty_inode()
>    skip the inode if a checkpoint or node writeback occurs before
>    f2fs_remove_inode_page() completes, persisting ientry with truncated
>    ri->i_addr[] and a stale ri->i_ext.
> 
> Fix this by:
> - Calling f2fs_drop_extent_tree() instead of f2fs_destroy_extent_node()
>   in f2fs_drop_inode().
> - Updating the inode cached block via f2fs_update_inode() in
>   f2fs_truncate_data_blocks_range() when truncating blocks in the inode
>   cached block, as well as in f2fs_do_truncate_blocks() and
>   f2fs_truncate_inode_blocks() when FI_DIRTY_INODE is set.
> 
> Fixes: 3e72f721390d ("f2fs: use extent_cache by default")
> Assisted-by: LLM
> Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
> ---
>  fs/f2fs/file.c  | 4 ++++
>  fs/f2fs/node.c  | 5 +++++
>  fs/f2fs/super.c | 2 +-
>  3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 3b5ad281b518..b7a404d0efc6 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -796,6 +796,8 @@ void f2fs_truncate_data_blocks_range(struct dnode_of_data *dn, int count)
>  		f2fs_update_read_extent_cache_range(dn, fofs, 0, len);
>  		f2fs_update_age_extent_cache_range(dn, fofs, len);
>  		dec_valid_block_count(sbi, dn->inode, nr_free);
> +		if (IS_INODE(sbi, dn->node_entry))
> +			f2fs_update_inode(dn->inode, dn->node_entry);
>  	}
>  	dn->ofs_in_node = ofs;
>  
> @@ -885,6 +887,7 @@ int f2fs_do_truncate_blocks(struct inode *inode, u64 from, bool lock)
>  		f2fs_update_time(sbi, REQ_TIME);
>  
>  		f2fs_drop_extent_tree(inode);
> +		f2fs_update_inode(inode, ientry);
>  
>  		f2fs_put_cache(ientry, true);
>  		goto out;
> @@ -892,6 +895,7 @@ int f2fs_do_truncate_blocks(struct inode *inode, u64 from, bool lock)
>  
>  	if (f2fs_has_inline_data(inode)) {
>  		f2fs_truncate_inline_inode(inode, ientry, from);
> +		f2fs_update_inode(inode, ientry);
>  		f2fs_put_cache(ientry, true);
>  		truncate_page = true;
>  		goto out;
> diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
> index 424e95ca5878..27ccc175c282 100644
> --- a/fs/f2fs/node.c
> +++ b/fs/f2fs/node.c
> @@ -1315,6 +1315,11 @@ int f2fs_truncate_inode_blocks(struct inode *inode, pgoff_t from)
>  		nofs += err;
>  	}
>  fail:
> +	if (is_inode_flag_set(inode, FI_DIRTY_INODE)) {
> +		f2fs_lock_cache(entry);
> +		f2fs_update_inode(inode, entry);
> +		f2fs_unlock_cache(entry);
> +	}
>  	f2fs_put_cache(entry, false);
>  	trace_f2fs_truncate_inode_blocks_exit(inode, err);
>  	return err > 0 ? 0 : err;
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 773b12ea29c0..acefc1378a6a 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -1888,7 +1888,7 @@ static int f2fs_drop_inode(struct inode *inode)
>  			spin_unlock(&inode->i_lock);
>  
>  			/* should remain fi->extent_tree for writepage */
> -			f2fs_destroy_extent_node(inode);
> +			f2fs_drop_extent_tree(inode);
>  
>  			sb_start_intwrite(inode->i_sb);
>  			f2fs_i_size_write(inode, 0);
> -- 
> 2.56.0.176.g3575e65682-goog
> 
> 
> 
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
