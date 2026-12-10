Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890094;
	b=4O4kBNBmhmCgS+19iVqBkBRZ4fxAorRS3+u8X+wdPkSWeTCHNmQWJO3XMJbPJMq8eHM1
	 4No9DL6z80+YlSHzrTWsqYMPh0WCv01sV4JGSGgsrB3DW+SduVzWCS03MinUMUeLRL3iZ
	 +PTEsr5lR9DXDgCLlax2oLBWQPHecEMh1qe4BtpGrhPyDt2iiuUm2OaXEBoJjXQTjMT6d
	 YuOyn4f+TugkNEzdhxRgVHNQYtGCWHJ1kuThcAJ1exK/nQD6NFeVJrrSqukNKh7hbwAL4
	 QvF76P3n/q6e7nqnVus75u2P3zkzR91yNnMdKZzKcUDgIratlEIezroCcP4r96Yf71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890094;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Gg/k0k1YEWLpt25tGqgR0TYqsjmTjWDkkbVj2MpSwE=;
	b=5DiLOXvtt7i+cLDpNwxP4Ilra+xmkOUkHNYKKQYUBDGh74ssP+0ElDzr771/6thn9+B2
	 cF4/EYAmTJARNvSuFlWhEMvm8+YpNHZG1yAZnNRxs6sQyyZ21GArS8xWiCCuKcKO5UQH7
	 5DQLvjC1tK8oGXt0wf3aO20DS5ZPOeCG3uSE/lkBUm96xXw8A0rtvOaKIYkMQf9o3MRZO
	 6SBHwp3fRKMnbtZ9QrSrYro4E+u7Dr7W/nL4oNetlOpZPEDenks2XvIwZH07EeHRlb/LV
	 W7VIY6TnfLmOKP3jVczIzWCKq0ZeeosNTgSxgCrdxyzkkhxvYJf0+Fizs2Zsi/RuPLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RM/WzjgI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9274606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RM/WzjgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796701F00A10;
	Thu, 10 Dec 2026 08:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890094;
	bh=+Gg/k0k1YEWLpt25tGqgR0TYqsjmTjWDkkbVj2MpSwE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=RM/WzjgI4ryaccc4zhz0JgXHYrvo+SlzVokUSstOhQ8dQ/eAQsyW9eTJOnqErE4xU
	 9l8IF3Zdb/+Pbc9R21zlgSShPFRJYZIdEcwDw3RAZkeiX4cIpT7aeuKuBmomGNzxqV
	 XDE7ik3PRKdk2VE1T7oot5agHEZMQjxr4JWFx4p/IdmzIZfPfdOzLxeKW2UbZ0oaV5
	 y1GASGv7x9UNZBBgav6Wp+P9UiDv3EAhyu1puyk7/ZyDg1x4DTuuTPwcJod5M1W8vJ
	 aOoe9Bg7sUBJTHA7rXwg9mQ3KYZa6/Z0QtVylLKYZGqzVqgwMAQDkYOiItAG/lqgka
	 5oDcFVaZIs2aQ==
Message-ID: <06e0d2ca-0c0e-4f06-afa0-cc2c93c26507@kernel.org>
Date: Thu, 10 Dec 2026 16:08:11 +0800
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
Cc: chao@kernel.org,
 "linux-f2fs-devel@lists.sourceforge.net"
 <linux-f2fs-devel@lists.sourceforge.net>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Jinyoung Choi <j-young.choi@samsung.com>
Subject: Re: [PATCH] f2fs: fix to keep m_last_pblk across direct write
 mappings
To: keosung.park@samsung.com, "jaegeuk@kernel.org" <jaegeuk@kernel.org>
References: <CGME20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
 <20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261026043535epcms2p875f882afc533a2d9a450cdd567f197c6@epcms2p8>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/26/26 12:35, Keoseong Park wrote:
> Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
> contiguous sections"), a direct write in LFS mode that allocates a
> block which is not contiguous with the current mapping ends the mapping
> and remembers the block in m_last_pblk, so that the next mapping starts
> with it instead of allocating again.
> 
> The value is carried over in iomap->private, but iomap clears the iomap
> between two mappings, so the next call never sees it. It allocates a
> second block and the first one is left unwritten in the log.
> 
> Keep the value in the private data of the iterator instead, which
> lives as long as the write.
> 
> alloc_mode=reuse below is only used to get a non-contiguous section
> with a single writer on a fresh filesystem. Concurrent direct writers
> lose blocks the same way with any alloc_mode.
> 
> Testcase:
> - mkfs.f2fs -f /dev/vda
> - mount -o mode=lfs,alloc_mode=reuse /dev/vda /mnt/f2fs
> - for i in 0 1 2 3 4 5 6 7 8 9; do
>       dd if=/dev/zero of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
> - rm /mnt/f2fs/k1 /mnt/f2fs/k3 /mnt/f2fs/k5 /mnt/f2fs/k7; sync
> - echo 1 > /sys/kernel/tracing/events/f2fs/f2fs_map_blocks/enable
> - dd if=/dev/zero of=/mnt/f2fs/dio bs=8M count=1 oflag=direct; sync
> - cat /sys/kernel/tracing/trace
> - cat /sys/fs/f2fs/vda/dirty_segments
> 
> Before, the f2fs_map_blocks trace events of the direct write show that
> the first block of each section it moves on to is lost, and
> dirty_segments reads 3:
>   file offset = 512,  start blkaddr = 0x1c01, len = 0x1ff
>   file offset = 1023, start blkaddr = 0x2001, len = 0x1ff
>   file offset = 1534, start blkaddr = 0x2401, len = 0x1ff
> 
> After, no block is lost and dirty_segments reads 0:
>   file offset = 512,  start blkaddr = 0x1c00, len = 0x200
>   file offset = 1024, start blkaddr = 0x2000, len = 0x200
>   file offset = 1536, start blkaddr = 0x2400, len = 0x200
> 
> Fixes: f0a7adfedcc8 ("f2fs: don't break allocation when crossing contiguous sections")
> Signed-off-by: Keoseong Park <keosung.park@samsung.com>
> ---
>  fs/f2fs/data.c | 14 +++++++++-----
>  fs/f2fs/f2fs.h |  5 +++++
>  fs/f2fs/file.c |  6 ++++--
>  3 files changed, 18 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index 6d4ba5e7790..5c32a77f2d0 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -4756,18 +4756,22 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  {
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>  	struct f2fs_map_blocks map = { NULL, };
> +	struct f2fs_dio_write *dio_write = NULL;
>  	pgoff_t next_pgofs = 0;
>  	int err;

	unsigned int dio_write = (IOMAP_WRITE | IOMAP_DIRECT);

>  
> +	if (flags & IOMAP_WRITE)

	if ((flags & dio_write) == dio_write)

It's minor now, since f2fs_iomap_ops is only used by dio path, let's just use it
as a potential guard for later widely use of f2fs_iomap_ops.


> +		dio_write = container_of(iomap, struct iomap_iter, iomap)->private;
> +
>  	map.m_lblk = F2FS_BYTES_TO_BLK(sbi, offset);
>  	map.m_len = F2FS_BYTES_TO_BLK(sbi, offset + length - 1) -
>  							map.m_lblk + 1;
>  	map.m_next_pgofs = &next_pgofs;
>  	map.m_seg_type = f2fs_rw_hint_to_seg_type(F2FS_I_SB(inode),
>  						inode->i_write_hint);
> -	if (flags & IOMAP_WRITE && iomap->private) {
> -		map.m_last_pblk = (unsigned long)iomap->private;
> -		iomap->private = NULL;
> +	if (dio_write) {
> +		map.m_last_pblk = dio_write->last_pblk;
> +		dio_write->last_pblk = NULL_ADDR;
>  	}
>  
>  	/*
> @@ -4808,8 +4812,8 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  		iomap->bdev = map.m_bdev;
>  		iomap->addr = F2FS_BLK_TO_BYTES(sbi, map.m_pblk);
>  
> -		if (flags & IOMAP_WRITE && map.m_last_pblk)
> -			iomap->private = (void *)map.m_last_pblk;
> +		if (dio_write)
> +			dio_write->last_pblk = map.m_last_pblk;

It needs to update type of map.m_last_pblk from unsigned long to block_t?

Thanks,

>  	} else {
>  		if (flags & IOMAP_WRITE)
>  			return -ENOTBLK;
> diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
> index 089a62c054e..2a11b14f473 100644
> --- a/fs/f2fs/f2fs.h
> +++ b/fs/f2fs/f2fs.h
> @@ -829,6 +829,11 @@ struct extent_tree_info {
>  #define F2FS_MAP_FLAGS		(F2FS_MAP_NEW | F2FS_MAP_MAPPED |\
>  				F2FS_MAP_DELALLOC)
>  
> +struct f2fs_dio_write {
> +	struct kiocb *iocb;
> +	block_t last_pblk;	/* block allocated ahead for the next mapping */
> +};
> +
>  struct f2fs_map_blocks {
>  	struct block_device *m_bdev;	/* for multi-device dio */
>  	block_t m_pblk;
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index ef4d218e694..86bd1692011 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5488,7 +5488,8 @@ static void f2fs_dio_write_submit_io(const struct iomap_iter *iter,
>  {
>  	struct inode *inode = iter->inode;
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
> -	struct kiocb *iocb = iter->private;
> +	struct f2fs_dio_write *dio_write = iter->private;
> +	struct kiocb *iocb = dio_write->iocb;
>  	enum log_type type = f2fs_rw_hint_to_seg_type(sbi, inode->i_write_hint);
>  	enum temp_type temp = f2fs_get_segment_temp(sbi, type);
>  
> @@ -5526,6 +5527,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  	struct f2fs_inode_info *fi = F2FS_I(inode);
>  	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
>  	const bool do_opu = f2fs_lfs_mode(sbi);
> +	struct f2fs_dio_write dio_write = { .iocb = iocb };
>  	const loff_t pos = iocb->ki_pos;
>  	const ssize_t count = iov_iter_count(from);
>  	unsigned int dio_flags;
> @@ -5576,7 +5578,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
>  	if (pos + count > inode->i_size)
>  		dio_flags |= IOMAP_DIO_FORCE_WAIT;
>  	dio = __iomap_dio_rw(iocb, from, &f2fs_iomap_ops,
> -			     &f2fs_iomap_dio_write_ops, dio_flags, iocb, 0);
> +			     &f2fs_iomap_dio_write_ops, dio_flags, &dio_write, 0);
>  	if (IS_ERR_OR_NULL(dio)) {
>  		ret = PTR_ERR_OR_ZERO(dio);
>  		if (ret == -ENOTBLK)

