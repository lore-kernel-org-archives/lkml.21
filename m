Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759915;
	b=iG36szF1V2Rbi1DtnUI8LQHw1bVn7e4Gfhjaa6UhP4q29/cn1/MNvU96vnfmJq1dz5Y3
	 Gs340DFCOdZAiOOq5MqvTPdZRMh1PZlKHRNCORkuc1C0FoPW3rTKqrVSsvvLmLtVgPWh0
	 eiKx6riwCiY0I+TJOyORO1xxISAWMWKsx180Id4IIdJ4DtAkKpSNjIk1bRja3DFTiveGi
	 nHOjRi0/ocoMrH/ehpvEeE+FqrQsBfdQvUDi+jHSRsVSCbhIiJadZVgG4dk6fu2Du4LDe
	 5lhzTW3RvsWiDJcpiSe1I9o5WCt/gM3MoccB5TXr3nxnBqubZJdxaRXYfCWvUtsITsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tSE5OISiAwWRwIuEdhOdl8nuBM46S1Ds5YY5unPoDAQ=;
	b=4frSRJBOXlUGfSGZFy2f7JAp1DyKbK6sgxemb0uGsTPuVObBYNDgNM+mX8DbvU2hzfnV
	 3wJL8ZdlhwgG7v8nmaSDrmLtOJPwX3eCTwpORu3NPq0gpNTN/QwFD1v/jZnqtzXqZSt7H
	 apoWWDPKPPjB5oq017rWzoKdK7bDcDxQvhuNgaXdCQK84BPpQ6m1wrP3B8NuYt9LW2DHp
	 4CeGAvyosExc2HE11NZHqbxIgz2jU46gvKq9em2lzUHGVulSCQA0J4Mc7udj7IbT1kFRO
	 4w0iSm/2J1C/JSCPSeyz51mqWLp/Wgye00ZFBO2aGHWeyAEsPlkwSzgQYTNOSFDk0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF4pmOaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F65606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF4pmOaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47001F000C4;
	Thu, 31 Dec 2026 23:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798759914;
	bh=tSE5OISiAwWRwIuEdhOdl8nuBM46S1Ds5YY5unPoDAQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BF4pmOaTFkmC6Z4b8A2oNOR/eJrkZmxx71oKJAx8DamBiuiJcHS6f+R/GSG5FoOBw
	 jqAe9K90tHJXvkvS6hpU5xdGf8n4LBuZUcgZf0qnqkCEz9o2Ecr1cR4TfFBi/NtQM/
	 U2LlNo64+leYUKQw6WQI04L/6Qm2blFEMPlYYqDCm+XJK2nbx52jxbAbY0D07Puhaj
	 9AEQfcbmNcS7hz4MS+kKW6IoI0LIgSY6j2mMnS1aoZaH62Zta/Kug6uU5IMCXyMVDw
	 nuoGSdPhMCGEv4rmN8aVJBXMdajhd7ujWXK8gDLx0PXenH3EL5IuywvXu0AfiPi4tf
	 qhLKMVMwm+Stg==
Date: Thu, 31 Dec 2026 23:31:54 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: chao@kernel.org, daehojeong@google.com, daeho43@gmail.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] f2fs: read atomic replacements through the COW inode
Message-ID: <20261231233017.98867359fafc@kernel.org>
References: <20261229215003.15880-1-dennylin0707@gmail.com>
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
In-Reply-To: <20261229215003.15880-1-dennylin0707@gmail.com>

On 12/29, Hungyu Lin wrote:
> Starting an atomic replacement drops the page cache and resets i_size,
> but keeps the original block mappings so the operation can be aborted.
> After a sparse write extends the replacement, buffered reads still use
> those original mappings for the skipped range and cache the old data.
> Commit removes the old gap mappings, but the cached data remains visible
> even after reopening the file. A subsequent partial write to the gap can
> write those stale bytes back to disk.
>
> Resolve buffered reads through the COW inode during atomic replacement,
> in both f2fs_read_single_page() and f2fs_read_data_large_folio(), so
> unwritten ranges are read as holes. Keep using the original inode for
> the read bio and its encryption context. Once FI_ATOMIC_COMMITTED is set,
> use the newly committed original mappings again.
>
> f2fs_commit_atomic_write() sets FI_ATOMIC_COMMITTED before it removes
> the old gap mappings. Hold the mapping invalidate lock while committing,
> as f2fs_abort_atomic_write_locked() does, so that buffered reads cannot
> map those blocks in between.
>
> A backport to a kernel without commit d848dac0ab70 ("f2fs: support
> subpage blocks in atomic writes") also needs the invalidate lock in the
> abort path. Without it, a read racing with an abort can map the COW
> blocks after truncate_inode_pages() and bring the aborted data back into
> the page cache. After a commit, f2fs_abort_atomic_write() clears
> FI_ATOMIC_COMMITTED before FI_ATOMIC_REPLACE, and a read in between can
> map the emptied COW inode and cache zeroes for committed blocks.
>
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@kernel.org # see patch description, needs adjustments for <= 7.4
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> ---
> v2 -> v3:
> - Note what a backport needs, as asked by Daeho.
> - Add Daeho's Reviewed-by.
> - Rebase onto the f2fs dev branch. No code change.
>
> v1 -> v2:
> - Rebase onto the f2fs dev branch.
> - Also map through the COW inode in f2fs_read_data_large_folio().
> - Drop the invalidate lock from f2fs_abort_atomic_write(); the callers
>   take it since "f2fs: support subpage blocks in atomic writes".
>
> v2: https://lore.kernel.org/linux-f2fs-devel/20261120110213.68391-1-dennylin0707@gmail.com/
> v1: https://lore.kernel.org/linux-f2fs-devel/20261104191621.89561-1-dennylin0707@gmail.com/
>
>  fs/f2fs/data.c    | 14 ++++++++++++--
>  fs/f2fs/segment.c |  2 ++
>  2 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 404d0b08cc71..3f1f8cf5b239 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -2711,6 +2711,14 @@ static inline blk_opf_t f2fs_ra_op_flags(struct readahead_control *rac)
>  	return rac ? REQ_RAHEAD : 0;
>  }
>  
> +static struct inode *f2fs_read_map_inode(struct inode *inode)
> +{
> +	if (is_inode_flag_set(inode, FI_ATOMIC_REPLACE) &&
> +	    !is_inode_flag_set(inode, FI_ATOMIC_COMMITTED))
> +		return F2FS_I(inode)->cow_inode;
> +	return inode;
> +}
> +
>  static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
>  				 struct folio *folio, unsigned int nr_pages,
>  				 struct f2fs_map_blocks *map,
> @@ -2756,7 +2764,8 @@ static int f2fs_read_single_page(struct inode *inode, struct fsverity_info *vi,
>  	map->m_lblk = block_in_file;
>  	map->m_len = last_block - block_in_file;
>  
> -	ret = f2fs_map_blocks(inode, map, F2FS_GET_BLOCK_DEFAULT);
> +	ret = f2fs_map_blocks(f2fs_read_map_inode(inode), map,
> +			      F2FS_GET_BLOCK_DEFAULT);
>  	if (ret)
>  		goto out;
>  got_it:
> @@ -3551,7 +3560,8 @@ static int f2fs_read_data_large_folio(struct inode *inode,
>  		map.m_lblk = index;
>  		map.m_len = max_nr_blocks;
>  
> -		ret = f2fs_map_blocks(inode, &map, F2FS_GET_BLOCK_DEFAULT);
> +		ret = f2fs_map_blocks(f2fs_read_map_inode(inode), &map,
> +				      F2FS_GET_BLOCK_DEFAULT);
>  		if (ret)
>  			goto err_out;
>  got_it:
> diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
> index 6f4bdaec2470..0d43f6ec5f08 100644
> --- a/fs/f2fs/segment.c
> +++ b/fs/f2fs/segment.c
> @@ -417,11 +417,13 @@ int f2fs_commit_atomic_write(struct inode *inode)
>  		return err;
>  
>  	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
> +	filemap_invalidate_lock(inode->i_mapping);
>  	f2fs_lock_op(sbi, &lc);
>  
>  	err = __f2fs_commit_atomic_write(inode);
>  
>  	f2fs_unlock_op(sbi, &lc);

As Sashiko pointed out, we need to add this?

Daeho, wdyt?

    if (err)
        f2fs_abort_atomic_write(inode, true);

> +	filemap_invalidate_unlock(inode->i_mapping);
>  	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
>  
>  	return err;
>
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
