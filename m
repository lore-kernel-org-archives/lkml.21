Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653190;
	b=yAToDqUqzqOEvpa69Y/fj/DiMK4ugT3QnVLWg54s4tsPt5HRBDMVPsT96an7b/idgpro
	 qUXAzAxb7gh94pL/CgMZlyg+P2/bhwsra3Ey+ND1xtTR+KyOVZ0rPyzrF5O68e2MIHU9f
	 EgG6AXe29dczWvQQbFk0UQkaqFzAQMpfh5gXpXE5/HL3ctGOFGqSSKsCISWhBZ4xQaDiU
	 DO2da0G9OMe3zUPUi7JWIpI/erluNeqpMQGa4b+VyytCYVYK3kJ2tkQ1Cnrv4ttygjU9x
	 ZJ+re0yVvcL1EyiPVyZkyCYAsgxHMzIubtoTeYJTidj8sseoUurUXTt0PDqSWP3oD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653190;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=VW1PqqlKm8zC352Ak6qdNz8V7cGT5OCxDH+Ato/5Zmc=;
	b=I6f8w+WL2Wr7h/n3aBGY/qIBGKKHwZnZ5Ngosu/s+VxBd58vyhjVH1QQlCrwj7aVBYZb
	 Idgw2mScA7NyTea+q/AcC9Wj/GFnWSJyRT4mTFkcXuuzG1p8fp/Ck1nbkINpfstkBfUP7
	 DWUYLqgpNiZg/1BztEnDsP0tZ3SvNjx0mDYWB++TT7uA5flJkyQ8IHsfCgTUrAwvlrnDZ
	 BSzIy2JuwPODfisUxmpoUJ+s6iK7snh1tv9EgNSrGq694ddPl/XDc9VmEHfwl57arklVX
	 aYa3FrqyHJwl3FPdScPDVp49D6XN7cO8bb30oq7KZBd6Qt80UXagEXDwQKTr8z7KWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aMwcSuWL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WL3wGX1o;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Xj68M0Kr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YnU4+r6x;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0077C606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0077C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aMwcSuWL;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WL3wGX1o;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Xj68M0Kr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YnU4+r6x
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 236E834D02;
	Mon,  7 Dec 2026 14:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796653188; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VW1PqqlKm8zC352Ak6qdNz8V7cGT5OCxDH+Ato/5Zmc=;
	b=aMwcSuWLT+0fXMPumc6lSpeRebXAzwuLFUWCUopHXX75NH1XZEW1xSLG22Jw52f61qIxnn
	yURM4iCZkRSCUbujyxY4Po0zXal4aY9WJQxzpArUS5hlcdAto9apbVE4SVq2HbRrJRXG3W
	ulpUX69vykgiS3tSr0Pi1bdQl+w1l34=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796653188;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VW1PqqlKm8zC352Ak6qdNz8V7cGT5OCxDH+Ato/5Zmc=;
	b=WL3wGX1o4BFzQbNiBofVenBKLJ60mJMIsgAds5vpOD5uEv72QuJrI+a/oIcja5TbhM5UMb
	1BMF+WU7VVZphcAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796653187; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VW1PqqlKm8zC352Ak6qdNz8V7cGT5OCxDH+Ato/5Zmc=;
	b=Xj68M0KrokTOH0zAl9WcwCC/nKa/vWMngVaKciCey6yjDdVq6Lvi7E5Q6t50yz62CAerha
	barlXsweYAthwydZJUPQHDBvtg6AeBSmH9aJ4ZMls2Ex5m+jLW38Q+cxA1rLaP3H9JzlG8
	Fkjum/+bucf2o//agDYgB0hqoUyxcb4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796653187;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VW1PqqlKm8zC352Ak6qdNz8V7cGT5OCxDH+Ato/5Zmc=;
	b=YnU4+r6xu8P2lNWncTmsZ6Xvz3lDL6fwwAOT9PaZ/j/Ja9BFNyWIMffuhPVTghZJg6SaHD
	uWW2CO0wjTDJRqBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EDDEC134C6;
	Mon,  7 Dec 2026 14:19:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id CHgNMoLAFms9YAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 14:19:46 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 75570B03D5; Mon, 07 Dec 2026 15:19:38 +0100 (CET)
Date: Mon, 7 Dec 2026 15:19:38 +0100
From: Jan Kara <jack@suse.cz>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: reserve extent slots before insertion
Message-ID: <jki3ff3wuffczgpu4tk5pj6pebcjlhjx6sihmbb222zkf7k7jq@ody5rjswjkj5>
References: <179614474316.1073625.8098996749392452258@skku.edu>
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
In-Reply-To: <179614474316.1073625.8098996749392452258@skku.edu>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,skku.edu:email,epos.bh:url,reserved_pos.bh:url,end.bh:url]
X-Spam-Score: -12.80

On Fri 04-12-26 01:50:21, Kyuwon Cho wrote:
> udf_insert_aext() shifts allocation descriptors in place and only then
> calls udf_add_aext() for the displaced tail.  If the file entry is full
> and allocating an indirect allocation extent fails, the old tail has
> already been overwritten.  inode_getblk() returns -ENOSPC with a
> partially shifted extent list and also leaks the data block allocated for
> the failed write.  A later truncate observes the broken list:
> 
>   WARNING: fs/udf/truncate.c:225 at udf_truncate_extents
>   RIP: udf_truncate_extents (fs/udf/truncate.c:225)
>   Call Trace:
>    udf_setsize (fs/udf/inode.c:1326)
>    udf_setattr (fs/udf/file.c:238)
>    notify_change (fs/attr.c:556)
>    do_truncate (fs/open.c:68)
>    do_ftruncate (fs/open.c:194)
>    ksys_ftruncate (fs/open.c:206)
> 
> Reserve all descriptor slots at the end of the list before changing
> existing descriptors.  Roll back any partial reservation on failure,
> then rotate the new descriptors into place only after the reservation
> succeeds.  Also release a newly allocated data block when the reservation
> fails with -ENOSPC.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Right, this is a bug. I have some comments regarding the fix though:

> @@ -929,8 +931,20 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
>  	 * of extents is greater than the old number, and deleting extents if
>  	 * the new number of extents is less than the old number */
>  	ret = udf_update_extents(inode, laarr, startnum, endnum, &prev_epos);
> -	if (ret < 0)
> +	if (ret < 0) {
> +		if (ret == -ENOSPC && newblock_allocated) {
> +			struct kernel_lb_addr newblock = {
> +				.logicalBlockNum = newblocknum,
> +				.partitionReferenceNum =
> +					iinfo->i_location.partitionReferenceNum,
> +			};
> +
> +			udf_free_blocks(inode->i_sb, inode, &newblock, 0, 1);
> +			if (isBeyondEOF)
> +				iinfo->i_lenExtents -= inode->i_sb->s_blocksize;
> +		}
>  		goto out_free;
> +	}

These changes to inode_getblk() are really independent and should be a
separate patch. Also there's probably no good reason why we should be
freeing the block only on ENOSPC, I'd just free the block on any arror.

> @@ -1210,17 +1224,11 @@ static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
>  		for (i = 0; i < (startnum - endnum); i++)
>  			udf_delete_aext(inode, *epos, NULL);
>  	} else if (startnum < endnum) {
> +		err = udf_insert_aexts(inode, *epos, laarr,
> +					 endnum - startnum);
> +		if (err < 0)
> +			return err;
>  		for (i = 0; i < (endnum - startnum); i++) {
> -			err = udf_insert_aext(inode, *epos,
> -					      laarr[i].extLocation,
> -					      laarr[i].extLength);
> -			/*
> -			 * If we fail here, we are likely corrupting the extent
> -			 * list and leaking blocks. At least stop early to
> -			 * limit the damage.
> -			 */
> -			if (err < 0)
> -				return err;
>  			err = udf_next_aext(inode, epos, &laarr[i].extLocation,
>  				      &laarr[i].extLength, &tmpetype, 1);
>  			if (err < 0)
> @@ -2367,27 +2375,93 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
>  	return 1;
>  }
>  
> -static int udf_insert_aext(struct inode *inode, struct extent_position epos,
> -			   struct kernel_lb_addr neloc, uint32_t nelen)
> +static int udf_insert_aexts(struct inode *inode, struct extent_position epos,
> +			    struct kernel_long_ad *extents,
> +			    unsigned int nr_insertions)
>  {

I wouldn't really complicate this with multiple extents. Just walk through
extents to the end, call udf_add_aext() to store the last extent one
position further, then walk again from the start until the last position
shifting extents by one. That should be simpler than what you have below.

								Honza


> -	struct kernel_lb_addr oeloc;
> -	uint32_t oelen;
> +	struct extent_position end = epos;
> +	struct extent_position reserved_pos = {};
> +	struct kernel_long_ad carry[EXTENT_MERGE_SIZE];
> +	struct kernel_long_ad old;
> +	struct kernel_lb_addr tail_loc;
> +	uint32_t tail_len;
> +	unsigned int nr_extents = 0;
> +	unsigned int reserved = 0;
> +	unsigned int i;
> +	int adsize;
>  	int8_t etype;
>  	int ret;
>  
> -	if (epos.bh)
> +	if (UDF_I(inode)->i_alloc_type == ICBTAG_FLAG_AD_SHORT)
> +		adsize = sizeof(struct short_ad);
> +	else if (UDF_I(inode)->i_alloc_type == ICBTAG_FLAG_AD_LONG)
> +		adsize = sizeof(struct long_ad);
> +	else
> +		return -EIO;
> +
> +	if (epos.bh) {
>  		get_bh(epos.bh);
> +		get_bh(end.bh);
> +	}
>  
> -	while (1) {
> -		ret = udf_next_aext(inode, &epos, &oeloc, &oelen, &etype, 0);
> -		if (ret <= 0)
> -			break;
> -		udf_write_aext(inode, &epos, &neloc, nelen, 1);
> -		neloc = oeloc;
> -		nelen = (etype << 30) | oelen;
> +	while ((ret = udf_next_aext(inode, &end, &tail_loc, &tail_len,
> +				    &etype, 1)) > 0) {
> +		tail_len |= (uint32_t)etype << 30;
> +		nr_extents++;
> +	}
> +	if (ret < 0)
> +		goto out;
> +
> +	for (i = 0; i < nr_insertions; i++) {
> +		struct kernel_long_ad *append = nr_extents ? NULL : &extents[i];
> +
> +		ret = udf_add_aext(inode, &end,
> +				    append ? &append->extLocation : &tail_loc,
> +				    append ? append->extLength : tail_len, 1);
> +		if (ret < 0)
> +			goto rollback;
> +		if (!reserved) {
> +			reserved_pos = end;
> +			reserved_pos.offset -= adsize;
> +			if (reserved_pos.bh)
> +				get_bh(reserved_pos.bh);
> +		}
> +		reserved++;
>  	}
> -	if (ret == 0)
> -		ret = udf_add_aext(inode, &epos, &neloc, nelen, 1);
> +	if (!nr_extents)
> +		goto out;
> +
> +	memcpy(carry, extents, nr_insertions * sizeof(*carry));
> +	for (i = 0; i < nr_extents; i++) {
> +		ret = udf_next_aext(inode, &epos, &old.extLocation,
> +				    &old.extLength, &etype, 0);
> +		if (ret <= 0) {
> +			if (!ret)
> +				ret = -EFSCORRUPTED;
> +			goto out;
> +		}
> +		old.extLength |= (uint32_t)etype << 30;
> +		udf_write_aext(inode, &epos, &carry[0].extLocation,
> +				 carry[0].extLength, 1);
> +		if (nr_insertions > 1)
> +			memmove(&carry[0], &carry[1],
> +				(nr_insertions - 1) * sizeof(*carry));
> +		carry[nr_insertions - 1] = old;
> +	}
> +	for (i = 0; i < nr_insertions; i++)
> +		udf_write_aext(inode, &epos, &carry[i].extLocation,
> +				 carry[i].extLength, 1);
> +	ret = 0;
> +	goto out;
> +
> +rollback:
> +	while (reserved) {
> +		reserved--;
> +		udf_delete_aext(inode, reserved_pos, NULL);
> +	}
> +out:
> +	brelse(reserved_pos.bh);
> +	brelse(end.bh);
>  	brelse(epos.bh);
>  
>  	return ret;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
