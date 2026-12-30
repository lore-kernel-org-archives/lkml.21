Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616896;
	b=FKGqZyYaS7GYewUwGcdMbnNhznd2D9MZO1yMOmmJoGrUtU0HDIpAnUhRoYpM9Tm9/esB
	 RmYTLcjyuo2VMz5xbDFxkZsh7beNZjtGUKmsjzjaHhk6yVzakJpOC3R303jSvcgiXULFo
	 hrJ5nszG4x5+sxXXC1ZkjbvUXcNpQpEVDpPv9g+uPM+x84H4Z0l6P0aNno3izGUsuKLT+
	 NcQzCmYCCPDubQWP8YYkaBss2gtGS4w/XSkAVdjpaIQjSn5mtUZHSRGADi2Ywnj+S4tlE
	 1HmIbOfbUbnK4vHcqgA/6MZu4//nDj/SIIRsUJcLWEMbInC6Kfan4Z3PSa/z6fp26zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616896;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=quXwnLtVWqsqSRkgulBkrC0X4cXgU75V81q0zVxru14=;
	b=LNiSSgfCHbtl0lkwXBYJuezuFGQjlUPEvSHXgqr0+8u5c4Tj9tJX/u7MY6nd+tzpOx5w
	 kPE7zCkI2E7+alE+d7SbnaLzudrFLIu1RKjOByDqp2uBkB8Kn925epb5mAbrKKf8j8oZ4
	 1RNklFFMdketletied+S/i2efgkNaH1w9+eHZi6dME1od4c/CzDfSX+7apHH/NsykTclB
	 +1BWXWkSSa1F+oBr6NghcUr77Xc7M8WokhRIHTPq82DcJWfPBAOVAUtxk2Dy9Ywl//Glt
	 sZLYBTaK3iagyE7u8FMOioyvBUJ4ABLPOFyUcSk90Hu3VWCFExyiXz/xfxgBYdwIHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYlkMdPK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F55606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYlkMdPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7E11F000DB;
	Wed, 30 Dec 2026 07:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616896;
	bh=quXwnLtVWqsqSRkgulBkrC0X4cXgU75V81q0zVxru14=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=QYlkMdPKxtdfugJnKWsDS4tbntnBm/ILAvNxbkf652KNIgbam0IyYJMGdEBkwI3Ij
	 XTZJGTX62m9+d6EM2ELo1OcD15O1IXvZINvCxB9PlQzrOT710LpiUo8keidXcMW0Wt
	 6csXduIqRBNvRoeqhGzRF42LpDV2qzKaWvMrDPh+OMHueObhcysoEgk2lQwZx/xm1k
	 QJUIWucwOYB5DawJLfmR+5T2bUVk9cbiP1yt2wz+Uwwn3jR/V5UPV5aMObCHgtJI5C
	 ITLbkx1Rk21j6VJKm5OUU/p7wLOH4Vcvl9nNBCjIfKEC9L2AixJw4SgWhHbSnVXhrf
	 AddxwxR0L96rA==
Message-ID: <e5b32d62-86cf-4045-a52a-c68e7eae0793@kernel.org>
Date: Wed, 30 Dec 2026 15:48:13 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: remove invalid error path in __write_node_folio()
To: jaegeuk@kernel.org
References: <20261218122233.2894155-2-chao@kernel.org>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261218122233.2894155-2-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Jaegeuk,

Please ignore this patch, sorry for the noise.

Because there are two cases can run into new bugon.

Case #1
      - f2fs_recover_fsync_data
       - recover_data
        - do_recover_data            (xattr dnode #1)
         - f2fs_recover_xattr_data
          - f2fs_new_node_cache      (alloc X1, i_xattr_nid = X1)
          - f2fs_mark_cache_dirty    (X1 dirty in NODE_CACHE)
        - do_recover_data            (xattr dnode #2, same inode)
         - f2fs_recover_xattr_data   (prev_xnid = X1)
          - set_node_addr            (NAT[X1] = NULL_ADDR)
          : X1 stays dirty in NODE_CACHE
       - f2fs_write_checkpoint
        - block_operations
         - f2fs_writeback_node_caches
          - __write_node_cache(X1)   (sees ni.blk_addr == NULL_ADDR)

This should be a bug, will fix it w/ a new patch.

Case #2
      Thread A (fsync, strict)       Thread B (ftruncate)
      - f2fs_sync_file
       - f2fs_do_sync_file           (atomic = true)
        - f2fs_fsync_node_caches
         - last_fsync_dnode          (ref on last_entry = N)
                                     - f2fs_setattr
                                      - f2fs_truncate_inode_blocks
                                       - truncate_dnode
                                        - truncate_node (lock N)
                                         - set_node_addr (NAT[N]=NULL_ADDR)
                                         - f2fs_drop_cache_dirty
                                         - f2fs_put_cache (unlock N)
                                         : N->cache is still NODE_CACHE
         - f2fs_lock_cache(N)        (before invalidate or during wb)
         : f2fs_is_node_cache(N) == true
         - f2fs_mark_cache_dirty(N)  (re-dirties N)
         - __write_node_cache(N)     (sees ni.blk_addr == NULL_ADDR)
                                         - f2fs_invalidate_node_cache(N)
                                         : drop_dirty=false skips dirty/wb N

This should be corner case that two threads fsync/ftruncate on the same file
when fsync_mode=strict, I don't think we need to clean up the flow for such
corner case, so it should be fine to keep error handling of NULL_ADDR of node
blkaddr in __write_node_cache().

Thanks,

On 12/18/26 20:22, Chao Yu wrote:
> From: Chao Yu <chao@kernel.org>
> 
> nat.blkaddr will be NULL_ADDR in truncate path, in race condition,
> before __write_node_folio(), we should have checked folio->mapping
> to make sure the node folio was not truncated, replace the error
> handling w/ f2fs_bug_on() to catch impossible case.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/node.c | 12 ++----------
>  1 file changed, 2 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
> index 3ddf5d7adffe..960785d31fdd 100644
> --- a/fs/f2fs/node.c
> +++ b/fs/f2fs/node.c
> @@ -1826,16 +1826,8 @@ static bool __write_node_cache(struct f2fs_cached_block *entry,
>  
>  	f2fs_down_read_trace(&sbi->node_write, &lc);
>  
> -	/* This cache is already truncated */
> -	if (unlikely(ni.blk_addr == NULL_ADDR)) {
> -		f2fs_cache_clear_uptodate(entry);
> -		f2fs_cache_update_tag(entry, F2FS_CACHE_TAG_DIRTY,
> -					F2FS_CACHE_TAG_NONE);
> -		dec_cache_count(entry->cache->sbi, F2FS_DIRTY_NODES);
> -		f2fs_up_read_trace(&sbi->node_write, &lc);
> -		f2fs_unlock_cache(entry);
> -		return true;
> -	}
> +	/* NAT entry should never be NULL_ADDR at here */
> +	f2fs_bug_on(sbi, ni.blk_addr == NULL_ADDR);
>  
>  	if (__is_valid_data_blkaddr(ni.blk_addr) &&
>  		!f2fs_is_valid_blkaddr(sbi, ni.blk_addr,

