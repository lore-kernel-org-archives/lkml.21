Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331213;
	b=uWBgVXnpwI+zjYRdxiSdw7FJjZUJvx+5EgJ80+3aE8usWwslt2y7cQpfYlQoVhUPa+Fm
	 w1BnGWGtjJx8XCkFIqG88i5DQ45bCcDd85uELduscUCby5BqxpwTef0iTy/uFCzAwWTPZ
	 oDEDwP+WZCUw5kNH1rBsArbeHy8X+qhrUpvgI0NjtcRrJMRxOGP9X0Xp2g2SBowVP9MFJ
	 JE9oWDyNUYmR10auW6J4memwMOBhvW3EdkeY99MgbPzWQ6/7zgkgIjXpsHd5Z9JpSwWLH
	 Xv8yYkuv7Z/a6zEXj6XmRIg6AV5AFjcsGXMETntne66u2hQlx8o6E8RocnvE9iABYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331213;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=aSy7Y4gayEPEaUh32BjjrxowJDbZqSWIuy+XwUiPY78=;
	b=ApK0GvP567pHhdixkPshAOYJn0pWdtVwsuzAIPs7a8ufI0pE6sg5a2mwfAr61c3b++Fi
	 3Wg3BVWbnDRmUUs5s8oVzw5R5aTr1XQkWrI0LNO/OxtZFbsb6JgeCshpoh81Z0bX8Ksbi
	 3Z8y/r0ORjBT4acimmaPbGnWimA+472TIij9+ZJkqwDB1J6cdKHOSkK9Li+dZLKpn613x
	 J2hcwWiamOGcPEXHuJse0Yvo2lPY8BccgonxpdeC1xuLdVMQt8aD0OAUX8T/bViSPV2jZ
	 wCcGyu1El9tcA0wbKHpb31kLjDyzBYBjp5AE6jy2IJ23f8HF7pS9TVMgkBnMGea8Oeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uSGCAQni;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6rgWLuAz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tmoxFmlH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qiPlxfhF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB2B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uSGCAQni;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6rgWLuAz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tmoxFmlH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qiPlxfhF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5A5F621BA1;
	Tue, 15 Dec 2026 10:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797331209; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aSy7Y4gayEPEaUh32BjjrxowJDbZqSWIuy+XwUiPY78=;
	b=uSGCAQnih8BSCRzztQZW6Ykoqrhx0jfFoeUqiFzSLtUCTj2bW0QDfMovjJw/iByiX1yYKu
	nZGMyfvEs5QMnl2G/KBxJYcDkLfGRaymPdheBHViNy8LpbYndsYEZFNISmkqSS/t7AoIer
	vUiySNuJGBpj41YwXkp6LLw8Vt2yzCA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797331209;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aSy7Y4gayEPEaUh32BjjrxowJDbZqSWIuy+XwUiPY78=;
	b=6rgWLuAzv00P4MVTafW+sLsoYCrHcaSspXEdUqh5PZJKX55+ZzQOC3HcDjmNkBLRdn+z6E
	y+INZSqDpfhnLKBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tmoxFmlH;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=qiPlxfhF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797331208; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aSy7Y4gayEPEaUh32BjjrxowJDbZqSWIuy+XwUiPY78=;
	b=tmoxFmlHnNuaq6+JZ7A2Noi5rFrBuYIhF+G4i2cUmRCpQZgbjkctcrboTZjY3i4xsXJIcV
	YnxD/9UITHxp3WHEvNThm31qWTOcT796SMFQfJAfPYjm8C6bJQxcIBATpwISNOf5IH7cPz
	GeVMfVXMndopzTnpCZACn3qMYJYhWjM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797331208;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aSy7Y4gayEPEaUh32BjjrxowJDbZqSWIuy+XwUiPY78=;
	b=qiPlxfhFjhhr4+qPFekROIPZZpLqv7nBaXETvagPqYbeKZV8LIOcLQ5TPwG4e96eWghu9G
	E6isRdXjjzQ9ehDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DCC4D1344F;
	Tue, 15 Dec 2026 10:40:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /GnUMQcZIWv5bwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 10:40:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7652E11E861; Tue, 15 Dec 2026 11:40:07 +0100 (CET)
Date: Tue, 15 Dec 2026 11:40:07 +0100
From: Jan Kara <jack@suse.cz>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] udf: validate partition mapping inode extents
Message-ID: <6nqa24m6v7alclvffwuy2is4g6b5ijho5v5lnzq633ufzk2bja@zzhnwt564fe4>
References: <179667007695.285824.8515013499126626881@skku.edu>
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
In-Reply-To: <179667007695.285824.8515013499126626881@skku.edu>
X-Rspamd-Queue-Id: 5A5F621BA1
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,suse.com:email,skku.edu:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Tue 08-12-26 05:49:18, Kyuwon Cho wrote:
> VAT and metadata files translate blocks for other partitions. If one of
> their own extents points to a virtual or metadata partition, resolving that
> extent can recursively map the same inode until the kernel stack is
> exhausted.
> 
> Mark inodes used for partition mapping and require their extents to
> reference a Type 1 partition. This covers both VAT and metadata mapping
> inodes.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Thanks for the patch! Sashiko has some good suggestions regarding this
implementation. One area when I'd expand its comments is that
i_part_mapping needs to be set inside udf_read_inode(). You can detect VAT
inode or Metadata / Metadata Mirror files by the FileType field in the
icbtag in the FileEntry.

								Honza
> ---
> Changes in v2:
> - Mark partition mapping inodes instead of checking only the VAT inode.
> - Require extents of both VAT and metadata mapping inodes to reference a
>   Type 1 partition.
> 
> v1: https://lore.kernel.org/all/179620182404.1864269.501775410872007864@skku.edu/
> 
> This issue was found by an LLM-guided test generator used in our research prototype.
> 
>  fs/udf/inode.c | 10 ++++++++++
>  fs/udf/super.c |  3 +++
>  fs/udf/udf_i.h |  3 ++-
>  3 files changed, 15 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/udf/inode.c b/fs/udf/inode.c
> index 8f1f7c3da725..b9c58aaa8cc5 100644
> --- a/fs/udf/inode.c
> +++ b/fs/udf/inode.c
> @@ -2373,6 +2373,16 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
>  			  UDF_SB(inode->i_sb)->s_partitions);
>  		return -EFSCORRUPTED;
>  	}
> +	if (iinfo->i_part_mapping) {
> +		u16 partition = eloc->partitionReferenceNum;
> +		u16 type = UDF_SB(inode->i_sb)->s_partmaps[partition].s_partition_type;
> +
> +		if (type != UDF_TYPE1_MAP15) {
> +			udf_debug("partition mapping inode extent references partition type %u\n",
> +				  type);
> +			return -EFSCORRUPTED;
> +		}
> +	}
>  
>  	return 1;
>  }
> diff --git a/fs/udf/super.c b/fs/udf/super.c
> index 42d6aa339ce5..310e167147ba 100644
> --- a/fs/udf/super.c
> +++ b/fs/udf/super.c
> @@ -162,6 +162,7 @@ static struct inode *udf_alloc_inode(struct super_block *sb)
>  	ei->i_strat4096 = 0;
>  	ei->i_streamdir = 0;
>  	ei->i_hidden = 0;
> +	ei->i_part_mapping = 0;
>  	init_rwsem(&ei->i_data_sem);
>  	ei->cached_extent.lstart = -1;
>  	spin_lock_init(&ei->i_extent_cache_lock);
> @@ -969,6 +970,7 @@ struct inode *udf_find_metadata_inode_efe(struct super_block *sb,
>  		iput(metadata_fe);
>  		return ERR_PTR(-EIO);
>  	}
> +	UDF_I(metadata_fe)->i_part_mapping = 1;
>  
>  	return metadata_fe;
>  }
> @@ -1293,6 +1295,7 @@ static void udf_find_vat_block(struct super_block *sb, int p_index,
>  		ino.logicalBlockNum = vat_block - map->s_partition_root;
>  		inode = udf_iget_special(sb, &ino);
>  		if (!IS_ERR(inode)) {
> +			UDF_I(inode)->i_part_mapping = 1;
>  			sbi->s_vat_inode = inode;
>  			break;
>  		}
> diff --git a/fs/udf/udf_i.h b/fs/udf/udf_i.h
> index fdaa88c49c2b..bc9c8bf22b1d 100644
> --- a/fs/udf/udf_i.h
> +++ b/fs/udf/udf_i.h
> @@ -45,7 +45,8 @@ struct udf_inode_info {
>  	unsigned		i_strat4096 : 1;
>  	unsigned		i_streamdir : 1;
>  	unsigned		i_hidden : 1;	/* hidden system inode */
> -	unsigned		reserved : 24;
> +	unsigned		i_part_mapping : 1;
> +	unsigned		reserved : 23;
>  	__u8			*i_data;
>  	struct kernel_lb_addr	i_locStreamdir;
>  	__u64			i_lenStreams;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
