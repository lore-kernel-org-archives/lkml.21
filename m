Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640067;
	b=eD6oUJ7j+9iVipZacSDUYCgSNhQC8NVgEN8iaBtrxP4ylFaHwyvdz56rK908GLvCtOyS
	 JDM1NwxEgsrFf+89npAC0+deOe4BK4CtL8x+GgxvCe6I9lzKNkWAVA06Zqxc4gFtcQgG3
	 Llz6mfsHrOCpZo5BybE5O2nH2Sndj6cjtL8oCadHnw5QW6cQKzAknimx9ISJPunY/zRpg
	 y50QE/gMQQEL5o1eVeVTXnNUpSvsxiG437OsJ+XOxtLRgN4bcpdc9/71rcDB66d+d0Iy7
	 WfA6Xt/Kq7C+1uHqJ04Ia4GDOvsr0gvdI/IgkqwnCZAzpJdbmn0n0zDBLp9ZHaP4/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640067;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TTzoZYoNbtE2B/Rs49cQCgJCHtlNg9tsJLcTB2nZljM=;
	b=AxZhQfywlisNm1j7AvVEndRX7X+iBCOe33TIcdl1Fhxytq4/ljShGGe0OxO7bvk69tjo
	 sgJLBZGjLkpKhxXaeK50XmEBv5xIMiU3gTScCoI6UFD/bELdpxeTXt5YEECI6/5GLWzRr
	 xeswbs2RX0AARCRW4tIVgeESSkeTVwZZeaQVAzOs5wsT5wx4d97tnHDckp2WMMkUDsR5a
	 P+cCIVRDl/11cOIMQ+0ydzer+mkLEaQ/dvcDCoBVv4jeU7LV+cJiaT04J10pVfGwDoGQ7
	 PAobXFD2XpzsChv0Pd1HrXEt7IO/2BLK+oaXI29dSJd3jmvF0uBirAD0Tg5OydWhVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wxL+32e3;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526B2606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wxL+32e3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797640064; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=TTzoZYoNbtE2B/Rs49cQCgJCHtlNg9tsJLcTB2nZljM=;
	b=wxL+32e3JB2bwZCxkpZR9OMYh1k/sVL2HF9PoPERqnCCBua+sQM8WYw69fD5rD+MsldhY8cCbT77QZnPsHx34j4L6Cq0Jhcm37hYtn44VcvNi1nhS2ugs+zgPj1jFEQa4+STn4MIE8nCgzhlrqQgiHDceX2Fhjb1sryneRAAEkE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R551e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHfa8HX_1797640062;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfa8HX_1797640062 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 08:27:43 +0800
Message-ID: <656bbbf0-9c98-4862-bd3d-ad5ff9f1459f@linux.alibaba.com>
Date: Sat, 19 Dec 2026 08:27:42 +0800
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
Subject: Re: [PATCH v8 04/12] ocfs2: check the layout of cached xattr blocks
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
 <18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 4:32 PM, Siddh Raman Pant wrote:
> An inode's metadata cache records disk block numbers. A cache hit
> skips the read validator, even if the block entered the cache through
> a different path. In particular, an external xattr value is plain data
> and reading it does not run a metadata validator.
> 
> On a corrupt filesystem, an inode can point to its own on-disk inode
> as its xattr block. Lookup then interprets inode fields as attribute
> names and values. Another way to reach the same bypass is for an
> external value and the inode's xattr block to share a disk block.
> Reading the value first lets subsequent xattr operations use entries
> that would have failed validation on a disk read. If setxattr()
> reuses an entry whose value size is zero but whose extent root still
> claims allocated clusters, resizing can fail. The error path assumes
> the old size was nonzero and hits BUG_ON(!orig_value_size).
> 
> Reject a pointer to the inode itself and check the block layout on
> every xattr block lookup. Keep the layout check in the disk validator
> too, so a malformed block fails before the read can mark it cached.
> Keep checksum verification in the disk validator because a dirty
> buffer can carry its previous checksum until the journal freezes it
> for writing.
> 
> Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@oracle.com?part=7
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/xattr.c | 38 ++++++++++++++++++++++++++++++++------
>  1 file changed, 32 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index d9ce7a79a92f..3b895e26cb2d 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -416,6 +416,8 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  					     size_t region_size);
>  static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  				       u64 blkno);
> +static int ocfs2_check_xattr_block_layout(struct super_block *sb,
> +					  struct buffer_head *bh);
>  
>  /* Read the xattr bucket at xb_blkno */
>  static int ocfs2_read_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
> @@ -497,7 +499,6 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
>  				      struct buffer_head *bh)
>  {
>  	int rc;
> -	struct ocfs2_extent_list *el;
>  	struct ocfs2_xattr_block *xb =
>  		(struct ocfs2_xattr_block *)bh->b_data;
>  
> @@ -514,9 +515,15 @@ static int ocfs2_validate_xattr_block(struct super_block *sb,
>  	if (rc)
>  		return rc;
>  
> -	/*
> -	 * Errors after here are fatal
> -	 */
> +	return ocfs2_check_xattr_block_layout(sb, bh);
> +}
> +
> +static int ocfs2_check_xattr_block_layout(struct super_block *sb,
> +					  struct buffer_head *bh)
> +{
> +	struct ocfs2_extent_list *el;
> +	struct ocfs2_xattr_block *xb =
> +		(struct ocfs2_xattr_block *)bh->b_data;
>  
>  	if (!OCFS2_IS_VALID_XATTR_BLOCK(xb)) {
>  		return ocfs2_error(sb,
> @@ -613,12 +620,31 @@ static int ocfs2_read_xattr_block(struct inode *inode, u64 xb_blkno,
>  	int rc;
>  	struct buffer_head *tmp = *bh;
>  
> +	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
> +		return ocfs2_error(inode->i_sb,
> +				   "Inode %llu points to itself as its xattr block\n",
> +				   (unsigned long long)xb_blkno);
> +
>  	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
>  			      ocfs2_validate_xattr_block);
> +	if (rc)
> +		return rc;
>  
> -	/* If ocfs2_read_block() got us a new bh, pass it up. */
> -	if (!rc && !*bh)
> +	/*
> +	 * A cache hit can return a block previously read as external value
> +	 * data. Check its layout before interpreting it as xattr metadata.
> +	 * Only verify ECC on disk reads because the journal updates the
> +	 * checksum when it freezes the buffer for writing.
> +	 */
> +	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
> +	if (rc) {
> +		/* The block may later be allocated to this inode. */
> +		ocfs2_remove_from_cache(INODE_CACHE(inode), tmp);
> +		if (!*bh)
> +			brelse(tmp);
> +	} else if (!*bh) {
>  		*bh = tmp;
> +	}
>  
>  	return rc;
>  }

