Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019232;
	b=zFHDe+T9/0aaowq7PO8zQq5hRhh2My4RmWRThL4hOMYyq9i92IpDmtcoLocNZYS3IYMB
	 ZJehBTUD2UALyaLAh8e+kTQie8Dd191bhu190aWlUEQBZT0LRHPDw7VdOU4DB6flauOTC
	 02wQc1DZJm6+E5zbvWTypJk58SpnTZWU7FhtCv7jsWNqkPm+JfU9d4AmhMYcPemlVceEy
	 t+MD4/ZdgPW33n1LcEDT5YLxLUfx8fOtJN9tW5J/Ie9silWouNuCimPm7bbKnDxS+drt/
	 OJghPtqlZBK71PrRiInh3gijVkzetHV6VYeSRctAV9JelpVhMrXBnsnJVMayQhkQ0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019232;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=xB8qesOXrChzhOdLyU519h5AsxZAvgUBy1hwMa4QJbE=;
	b=2lhU5ps1Reo2OK4zKEgUK1aSa/BWztxm4l83H9V/3saONLzaYdVNkgTcyl5oDcz36JCO
	 FJSLwEJn8Ww+38fLuxty6emy1aKt7JrPL8I+P/f7mDuZq1pj2Z4YixbpRazrKZoGVtNLl
	 LkINbdsXOhnoPcxor2LoW0K3SY0HQlmJRvmbMGXnvtRiwHW4fmt+gSPyr4epTDd0mzsDs
	 +75cZxmF05xHSb6AunM1CxkYplKjca3emBg1BZLoOfXXnLq6nGgYoAWPsgkicM1z7boU9
	 zCIH3DxO+jhdxJrfszd0tOd331HoR7+cmo/8HT3nAprBywAXQQu2bMdVf4hyGutOoDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=RdWwjYbT;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=Ko6wUM8z;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178D0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=RdWwjYbT;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=Ko6wUM8z
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id CE8FD20BD285;
	Sat, 12 Dec 2026 05:00:28 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1797019229;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xB8qesOXrChzhOdLyU519h5AsxZAvgUBy1hwMa4QJbE=;
	b=RdWwjYbTV3WuEk/b9sc9pkrsUTXWrBM03UzGlFT6wN7H5KY/vxUa6AjLkNjPe/7NGOr1al
	ebkxgM44BJsFv4v4/2UHl1nLFY4mJ8TsOTrE5rBbu357t0jM3t2/AUu4rVD8sV/6AikDlp
	Al2E4P7fsmHjFDbFBVWOLeD74ybfcd17CGBmmkhM3IeynVL+Xi+I3gC7MnJFYi1P3MMxXF
	3pKLHXGHe/QhPFFSRzTtMeck0BNtDgJTzqx1zSGBJJ/5gXeZ4KWtR7Ctz4HICEV57vFUN2
	moCPbXAWA19Hcj47dKMsu/RSrjxSs6hXIBeKK3wP5ty3hY7MIkl8AX4KsmB8zg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1797019229;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xB8qesOXrChzhOdLyU519h5AsxZAvgUBy1hwMa4QJbE=;
	b=Ko6wUM8zv2yywat6B2UOSmv023i05+o3EDupHUc/soKOKRXSEfdn+9PSj5+c5rUPMB98de
	cinLri7s28jkzdCA==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 8BA4DE0008B;
	Sat, 12 Dec 2026 05:00:27 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 8211E22000D4; Sat, 12 Dec 2026 05:00:27 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
In-Reply-To: <20261211160914.1801645-1-shawnq1@163.com>
References: <20261210151312.577309-1-shawnq1@163.com>
	<87v750mnhh.fsf@mail.parknet.co.jp>
	<20261211160914.1801645-1-shawnq1@163.com>
Date: Sat, 12 Dec 2026 05:00:27 +0900
Message-ID: <874icjwpt0.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Shawn Shao <shawnq1@163.com> writes:

> A buffered write can extend i_size while mmu_private is rounded up to an
> allocated block boundary. If the write starts before the old EOF and ends
> inside that block, the existing block tail remains untouched. A later file
> size extension can expose those bytes.
>
> Zero and commit the remainder of the EOF block before generic_write_end()
> publishes the new i_size. Track the cleared boundary per inode to avoid
> repeating the zeroing for short writes, and rewind the boundary after a
> truncate so a later extension clears the tail again.
>
> Fixes: d7777a25a07e ("fat: convert to new aops")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Again, this area doesn't zero by write_begin? How to reproduce the
issue?

Thanks.

> ---
> v2:
> - Track the cleared-tail boundary per inode, and rewind it after truncate,
>   so successive one-byte extensions do not repeatedly zero the same block.
> - Explain that cont_expand_zero() clears a gap from mmu_private to the write
>   position. Here the old size and mmu_private are 200 and the write starts at
>   196, so cont_expand_zero() returns without clearing data;
>   block_write_begin() reads the existing block after mmu_private is rounded to
>   512. The reproducer seeds 0xa5 bytes in the allocated cluster, writes 16
>   bytes at offset 196, calls ftruncate(fd, 512), and reads [212, 512).
> - Tested: KASAN x86-64 build; QEMU/KVM positive and control cases, 100
>   one-byte extensions with shrink/regrow, and 400 one-byte extensions across
>   a filesystem-block boundary.
> - Reproduction material: https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76
>
> diff --git a/fs/fat/fat.h b/fs/fat/fat.h
> index a8a3ca4f465bf..0dbc27df5a219 100644
> --- a/fs/fat/fat.h
> +++ b/fs/fat/fat.h
> @@ -123,6 +123,7 @@ struct msdos_inode_info {
>  
>  	/* NOTE: mmu_private is 64bits, so must hold ->i_mutex to access */
>  	loff_t mmu_private;	/* physically allocated size */
> +	loff_t eof_zeroed;	/* end of the zeroed EOF tail */
>  
>  	int i_start;		/* first cluster or 0 */
>  	int i_logstart;		/* logical first cluster */
> diff --git a/fs/fat/file.c b/fs/fat/file.c
> index 70583e791bdc7..373a5919642e4 100644
> --- a/fs/fat/file.c
> +++ b/fs/fat/file.c
> @@ -416,6 +416,10 @@ void fat_truncate_blocks(struct inode *inode, loff_t offset)
>  	const unsigned int cluster_size = sbi->cluster_size;
>  	int nr_clusters;
>  
> +	/* A shorter EOF invalidates the recorded zeroed tail. */
> +	if (MSDOS_I(inode)->eof_zeroed > offset)
> +		MSDOS_I(inode)->eof_zeroed = offset;
> +
>  	/*
>  	 * This protects against truncating a file bigger than it was then
>  	 * trying to write into the hole.
> diff --git a/fs/fat/inode.c b/fs/fat/inode.c
> index 642e690632d83..d8c90bac35220 100644
> --- a/fs/fat/inode.c
> +++ b/fs/fat/inode.c
> @@ -244,7 +244,24 @@ static int fat_write_end(const struct kiocb *iocb,
>  			 struct folio *folio, void *fsdata)
>  {
>  	struct inode *inode = mapping->host;
> +	struct msdos_inode_info *ei = MSDOS_I(inode);
> +	loff_t new_size = pos + copied;
>  	int err;
> +
> +	/* Avoid zeroing the same block tail for each short EOF extension. */
> +	if (copied && new_size > i_size_read(inode) &&
> +	    new_size > ei->eof_zeroed) {
> +		loff_t zeroed_end = round_up(new_size, i_blocksize(inode));
> +		size_t tail_start = offset_in_folio(folio, new_size);
> +		size_t tail_end = tail_start + zeroed_end - new_size;
> +
> +		if (tail_end > tail_start) {
> +			folio_zero_range(folio, tail_start, tail_end - tail_start);
> +			block_commit_write(folio, tail_start, tail_end);
> +		}
> +		ei->eof_zeroed = max(ei->eof_zeroed, zeroed_end);
> +	}
> +
>  	err = generic_write_end(iocb, mapping, pos, len, copied, folio, fsdata);
>  	if (err < len)
>  		fat_write_failed(mapping, pos + len);
> @@ -557,6 +574,7 @@ int fat_fill_inode(struct inode *inode, struct msdos_dir_entry *de)
>  		inode->i_mapping->a_ops = &fat_aops;
>  		MSDOS_I(inode)->mmu_private = inode->i_size;
>  	}
> +	MSDOS_I(inode)->eof_zeroed = inode->i_size;
>  	if (de->attr & ATTR_SYS) {
>  		if (sbi->options.sys_immutable)
>  			inode->i_flags |= S_IMMUTABLE;
> @@ -793,6 +811,7 @@ static struct inode *fat_alloc_inode(struct super_block *sb)
>  	init_rwsem(&ei->truncate_lock);
>  	/* Zeroing to allow iput() even if partial initialized inode. */
>  	ei->mmu_private = 0;
> +	ei->eof_zeroed = 0;
>  	ei->i_start = 0;
>  	ei->i_logstart = 0;
>  	ei->i_attrs = 0;
> @@ -1375,6 +1394,7 @@ static int fat_read_root(struct inode *inode)
>  			   & ~((loff_t)sbi->cluster_size - 1)) >> 9;
>  	MSDOS_I(inode)->i_logstart = 0;
>  	MSDOS_I(inode)->mmu_private = inode->i_size;
> +	MSDOS_I(inode)->eof_zeroed = inode->i_size;
>  
>  	fat_save_attrs(inode, ATTR_DIR);
>  	inode_set_mtime_to_ts(inode,
>

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
