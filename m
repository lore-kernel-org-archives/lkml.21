Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817488;
	b=OFZ/7bNckyiVXNNsm2o5UqvKoHm7SHeUdknpSZ4sx9J+/1Lz7zqmGidyjA1NlD6BCTpO
	 Qu+DLZGORXvTx6Z7sQObFOoa8wPamoZjBemglVOOqvqrCuqg1bSyYAw2Pba3N9ViNTIwQ
	 fKcw+1eCBcVCCg95mygxKI/k1cGY11tGn1USG9v6nFkgfauvUDWJFws0DFBib4E5ec6vU
	 M4BLkPDLb1E3iF3NJVWMmC+9BjO51x86dajs//kQxQdafShcadkgtuyB+rG/A+rgoJ5Gn
	 wENJoh0WKRAa92GP9c1HfFwiuxfOomI8y5mwFhI+26+C0F9zLdLGfDrBiYkQFaq31Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817488;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eUFSqLVnbLjt/yTd8s5ufiBAZ5Jcnl/D3i2qWA99BTY=;
	b=YRgzAlTLTOjs4pyrE+b6VrA2SImS4ab54G5rLlbVBPdEWpmd32p0MWOGZtCLRdY14JQj
	 18ySQD2Co3WhyCSKL5sTCa6Dfgb5aZmJH3l/QEEbYowIxbxHVKUaMI3P+k7QzXXUsQcuK
	 E9AKZHmX/fXJojKIRknDFvSY98WwMh/yYsB80l0RsczaOoiw/ruyqLsOWzftkIpAWcCWv
	 uhrmzvbmpgxEzaNmMP1t0CpIQGbyY3iXlZg8T3ZbLjyda1T9NIY7Ie556qo6gQBhU4gH/
	 2LUhmWQ0T5U+TIHT3q1TsUQYzcfWE2Nr8XOSTjHqvBrVJ1ffTyr1XkmyL3ISEwbawAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVw7lUzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E84B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVw7lUzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AF91F0092B;
	Wed,  9 Dec 2026 11:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817487;
	bh=eUFSqLVnbLjt/yTd8s5ufiBAZ5Jcnl/D3i2qWA99BTY=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=jVw7lUzzd4qmBv09ZqTzwolP/srfFLw3V2MHgFDQxk2IUkQuzZWpxwW77HcQiwe69
	 7zMuuC2AoNQ5fHNg1JyCaZfUBHXluNhqRyF6zTlVzswaCYVa/oPXE8wq8Ht3Kkv4hL
	 EV9h/AshyGv393fItZ+fWD0TCSELBWzZXuaGaO6Gm0OwFsIooNBtCpEeCw06J4co2U
	 rxRavwbdxaOZX8cxLe5iUnR32L3Yov01Sm36Eoo28DXHQY8tv4nz5CPHtjCelQRLnS
	 wLPTspOzkTPEteN8EqeKSif3+cqC95RZ2BzD880EnUivEsx4jQTQANDS6J9lmVY971
	 tSWfRyOs4CiSQ==
Message-ID: <c6a54061-f98a-44ac-8240-9d0bec63b192@kernel.org>
Date: Wed, 9 Dec 2026 19:58:05 +0800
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
 linux-kernel@vger.kernel.org, Chen Zhangqi <chenzhangqi@xiaomi.com>,
 Zhijun Li <lizhijun3@xiaomi.com>
Subject: Re: [PATCH v2] f2fs: stop checkpoint on pinned segment allocation
 failure
To: Zhijun Li <zhijunli.leo@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261022120833.1698722-1-lizhijun3@xiaomi.com>
 <20261127011231.1564680-1-zhijunli.leo@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261127011231.1564680-1-zhijunli.leo@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 09:12, Zhijun Li wrote:
> From: Zhijun Li <lizhijun3@xiaomi.com>
> 
> f2fs_allocate_data_block() updates SIT before rotating the current
> segment, since SSR needs the latest valid block information:
> 
> 	update_sit_entry(sbi, *new_blkaddr, 1);
> 	update_sit_entry(sbi, old_blkaddr, -1);
> 
> If the rotation fails, it jumps to out_err without reverting the SIT
> update. This is fine as long as checkpoint has been stopped by then,
> because the stale SIT will never be persisted. do_write_page() asserts
> this with f2fs_bug_on(!CP_ERROR_FLAG), and every failure in the
> rotation path satisfies it: get_new_segment() stops checkpoint on
> -ENOSPC and -EFSCORRUPTED, and change_curseg() only fails after
> f2fs_get_meta_cache_retry() has stopped checkpoint.
> 
> Pinned allocation is the exception. Since
> commit 48ea8b200414 ("f2fs: fix to avoid panic once fallocation fails for pinfile"),
> get_new_segment() does not stop checkpoint for pinned allocation, and
> since commit c966d29e01bb ("f2fs: support resizable tail section and unify pinned allocation"),
> it may also return -EAGAIN for it.
> 
> That is intended for f2fs_allocate_pinning_section(), which fails
> before any SIT update. But when a CURSEG_COLD_DATA_PINNED segment
> becomes full in the middle of a section, f2fs_allocate_data_block()
> calls new_curseg() after SIT is updated. If it fails, fallocate()
> returns an error and the filesystem keeps running, with a block marked
> valid in SIT that no node refers to, while __allocate_data_block() has
> already reverted valid_block_count. The next checkpoint persists the
> SIT, and the next mount fails in build_sit_entries():
> 
>   F2FS-fs (vda): SIT is corrupted data# 513 3 vs 515
>   F2FS-fs (vda): Failed to initialize F2FS segment manager (-117)
> 
> fsck.f2fs also reports "SIT valid block bitmap checking [Fail]".
> 
> It can be reproduced with CONFIG_F2FS_FAULT_INJECTION:
> 
>   mkfs.f2fs -f -s 4 /dev/vda
>   mount -t f2fs /dev/vda /mnt
>   touch /mnt/pin; f2fs_io pinfile set /mnt/pin
>   echo 0x100000 > /sys/fs/f2fs/vda/inject_type   # FAULT_NO_SEGMENT
>   echo 2 > /sys/fs/f2fs/vda/inject_rate          # fail the 2nd segment
>   fallocate -l 64M /mnt/pin                       # fails with ENOSPC

Oh, alright, in reality, we won't encounter such case, right? failed to
allocate next free segment in current section for pinned file.

I just want to ask have you hit this in product?

>   echo 0 > /sys/fs/f2fs/vda/inject_rate
>   umount /mnt
>   mount -t f2fs /dev/vda /mnt                     # fails with EUCLEAN
> 
> Fix it by stopping checkpoint when the rotation fails after SIT has
> been updated. The early -ENOSPC return for curseg->segno == NULL_SEGNO
> is not affected: it happens before any SIT update and is the expected
> path once a pinned section is used up. Pinned allocation failures in
> f2fs_allocate_pinning_section() still don't stop checkpoint.
> 
> Fixes: 48ea8b200414 ("f2fs: fix to avoid panic once fallocation fails for pinfile")
> Co-developed-by: Chen Zhangqi <chenzhangqi@xiaomi.com>
> Signed-off-by: Chen Zhangqi <chenzhangqi@xiaomi.com>
> Signed-off-by: Zhijun Li <lizhijun3@xiaomi.com>
> ---
> v2:
> - Drop the SIT rollback. v1 claimed that change_curseg() may fail with
>   -ENOMEM without stopping checkpoint, which is wrong: the summary read
>   retries on allocation failure, and f2fs_get_meta_cache_retry() stops
>   checkpoint on any error. The only gap is pinned allocation.
> - Stop checkpoint instead of partially reverting SIT, which also left
>   ckpt_valid_map, discard_map, mtime and curseg state behind. This
>   matches the existing assumption in do_write_page().
> - Fix the Fixes tag, drop Cc: stable.
> - Add a reproducer. Tested in QEMU on top of f2fs/dev b61a029304bb with
>   and without this patch: 200 rounds of pinned fallocate with
>   FAULT_NO_SEGMENT at random rates (1..12) and sizes. Without the patch,
>   138 rounds left an image that failed to mount; with it, the same 138
>   rounds stopped checkpoint and the images passed fsck and mounted.
>   Rounds that failed in f2fs_allocate_pinning_section() did not stop
>   checkpoint either way. No lockdep/KASAN report with the patch.
> 
> Alternatively, we could check that the next segment can be allocated
> before updating SIT for the pinned curseg, so that fallocate() fails
> without shutting down the filesystem. I'm fine with either way.
> 
> v1: https://lore.kernel.org/linux-f2fs-devel/20261022120833.1698722-1-lizhijun3@xiaomi.com/
> 
>  fs/f2fs/segment.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
> index 066b7cf813d7..5499f20d6428 100644
> --- a/fs/f2fs/segment.c
> +++ b/fs/f2fs/segment.c
> @@ -4051,8 +4051,18 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
>  			stat_inc_seg_type(sbi, curseg);
>  		}
>  
> -		if (ret)
> +		if (ret) {
> +			/*
> +			 * SIT has already been updated above, stop checkpoint
> +			 * so that the inconsistent SIT won't be persisted.
> +			 * Most failures have stopped checkpoint already,
> +			 * except pinned allocation failure.
> +			 */
> +			if (!f2fs_cp_error(sbi))
> +				f2fs_stop_checkpoint(sbi, false,
> +						     STOP_CP_REASON_NO_SEGMENT);

For fallocate() path on pinfile, for enospc case, shouldn't we return error
number directly? rather than stop checkpoint?

Thanks,

>  			goto out_err;
> +		}
>  	}
>  
>  skip_new_segment:

