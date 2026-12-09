Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820241;
	b=O+EJSdYzFGhkW4HA/wew/2ISt/FqfGEcDxKPotsLZvTyhNMPb/ZkLxR8gPsZBTxKjFbs
	 jlm5bYh1ApiFpxRfWaboW0rDwZ29GtEJVbEyVYpmeuQ1JKI1Yjn/A7Y6qZfj4H6TKZgJ0
	 4IsW6rdbPv1auzLOA7em55dBZPNwV3qJ41RozbmRAsjRvcTyoqfHHf5EeAgcC5b8D9rcK
	 ZHqPERbDyNgensFpl5HNaK2bq4nspkjtOlXJ/DiRU6FSMANsRFOw31mQxhZzxumqIcPK5
	 aKBIe2pzXH7wjfFHLBSyPvfs6rnKzCpXqTtbV/rRJm2CgOh/Avk7TZG1ck/0XmubkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820241;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kt7FZ1k5KVodlMlLsaO2oGvnDL7M+T2H1TZ3D5eq6Sk=;
	b=c5O3JTFhB83QiX0iZn+JnN+kKwE3On3Ug5AZtiM+UhtASamadKQuEz6qcQXuxsgnAnxq
	 2cRtv8NsJipkc4OcLpEubslTRDEY2MjWySEHF1F2ApikZhyz/0eJKhfJsxfjT39kyXGc7
	 f5s7rsmNLGRcrPbKgCU+w95NRztkJllpVfO50/1fxzR/1jY4D0N97XD8uA4z6jPCcVaCI
	 QGTRy6woEZsf9OcBKqQ0z+fyYdqmdMJCLDdM934NXdnkmcztwP9kK5F0E07aSFJKJ5YN4
	 NMQegFUCgOIA1KZDePwHfGJlJpEEZWpslN4Fp/dgczC5RLN8p07JX9uzkdoTKyIWL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JvXSoCbO;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66FF606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JvXSoCbO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820236; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kt7FZ1k5KVodlMlLsaO2oGvnDL7M+T2H1TZ3D5eq6Sk=;
	b=JvXSoCbOlthphteDZg1XYLRcnyNzMwC5tNJ12tcpl6vo/3KevKd+sBF4G1645tj9V+wi/bEcsS4XgQrxOdUk2/x7Qy5GDmSQWuXAJv5aJ90MI9GoTI940N0tASTomA5F7BYYZGeIEstasbsojiEWjCBFujWG8+nmlnCXE8MN9Aw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R791e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtlVZI_1796820235;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtlVZI_1796820235 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:43:55 +0800
Message-ID: <3063deef-be66-420f-b1d7-116a3263577a@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:43:54 +0800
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
Subject: Re: [PATCH v6 06/12] ocfs2: validate the extent list in external
 xattr value roots
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <8bc5529b9c381f6d19c154acbe2a52925579e5bf.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <8bc5529b9c381f6d19c154acbe2a52925579e5bf.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> OCFS2 stores a large extended attribute's value in data clusters.
> After the attribute name it stores the root of an extent tree that
> locates those clusters. The root has room for one extent record. That
> record describes a contiguous run of clusters in a leaf root or points
> to a child block in a deeper tree.
> 
> The root can fit in its block even when its on-disk counts are wrong.
> l_count gives the root's capacity and l_next_free_rec gives the number
> of records in use. If the latter exceeds one, getxattr() can scan past
> the root looking for a cluster. If one record is in use and l_count
> is two, the allocator sees a free slot. Growing the value into a
> second, noncontiguous run can then write an extent record past the
> root. If the root ends at a block boundary, the write goes beyond the
> buffer.
> 
> Validate both counts before passing the root to the extent code. The
> single slot is in use when the value owns clusters. Check the depth
> against the extent path capacity and require an interior root to have
> a child record and a pointer to the last leaf block. Inode deletion can
> journal a zero-length external value after freeing its clusters, so
> accept its empty root with one unused slot.
> 
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
> ---
>  fs/ocfs2/xattr.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 64 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 249202f1f315..999586166fb6 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -265,6 +265,58 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
>  	return 0;
>  }
>  
> +static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
> +					   struct ocfs2_xattr_entry *xe,
> +					   const void *value)
> +{
> +	struct ocfs2_xattr_value_root xv;
> +	u16 count, next_free, depth;
> +
> +	if (ocfs2_xattr_is_local(xe))
> +		return 0;
> +
> +	/* Name/value pairs need not be aligned for 64-bit accesses. */
> +	memcpy(&xv, value, sizeof(xv));
> +	count = le16_to_cpu(xv.xr_list.l_count);
> +	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
> +	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
> +
> +	/**

Mix kernel-doc and plain explanatory comments.

> +	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
> +	 * the header. An empty root keeps that slot available for growth.
> +	 * Once clusters are allocated, lookup needs the record to find them.
> +	 */
> +	if (count != 1 || next_free != !!xv.xr_clusters)

xv.xr_clusters is type of __le32, so le32_to_cpu() would be cleaner here.

> +		return ocfs2_error(sb,
> +				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
> +				   (unsigned long long)blkno, count, next_free,
> +				   le32_to_cpu(xv.xr_clusters));
> +
> +	/**

Should be "/*". 

> +	 * A leaf root maps the data directly. An interior root uses its
> +	 * record to point to a child and tracks the rightmost leaf in
> +	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
> +	 */
> +	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
> +	    !!depth != !!xv.xr_last_eb_blk)

Use le64_to_cpu() instead.

Thanks,
Joseph

> +		return ocfs2_error(sb,
> +				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
> +				   (unsigned long long)blkno, depth,
> +				   (unsigned long long)le64_to_cpu(xv.xr_last_eb_blk));
> +
> +	/**
> +	 * Inode deletion can journal a bucket after truncating an external
> +	 * value to zero. The entry still has a root at that point, and
> +	 * truncation has already removed all its data extents.
> +	 */
> +	if (!xe->xe_value_size && xv.xr_clusters)
> +		return ocfs2_error(sb,
> +				   "Empty external xattr in block %llu has %u clusters\n",
> +				   (unsigned long long)blkno,
> +				   le32_to_cpu(xv.xr_clusters));
> +
> +	return 0;
> +}
>  
>  static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
>  					     struct ocfs2_xattr_header *xh,
> @@ -1178,6 +1230,11 @@ static int ocfs2_validate_xattr_entries_flat(struct super_block *sb, u64 blkno,
>  			return ocfs2_error(sb,
>  					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> +
> +		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
> +						      (void *)xh + value_offset);
> +		if (ret)
> +			return ret;
>  	}
>  
>  	return 0;
> @@ -1299,6 +1356,7 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  		size_t block_off = name_offset >> sb->s_blocksize_bits;
>  		size_t block_offset = name_offset % nv_limit;
>  		size_t value_offset;
> +		const void *value;
>  
>  		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
>  		if (ret)
> @@ -1325,6 +1383,12 @@ static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
>  			return ocfs2_error(sb,
>  					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
>  					   (unsigned long long)blkno, i);
> +
> +		value = bucket_block(bucket, block_off) + value_offset;
> +		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
> +						      xe, value);
> +		if (ret)
> +			return ret;
>  	}
>  
>  	return 0;

