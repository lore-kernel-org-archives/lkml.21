Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658837;
	b=U7hnTHAuwP8aYZeKr/5cwFcqSBWtbbi3OuatAO2Su40IQm5Q/3gtO3E0hIT+mfiGaAc5
	 SUjmRclhkMMz5z8vP9ZR++Pc8Ojw3ZOoyapoL0JZuvRxiN2ell+VhJ9u4/HIl0bLLqoZS
	 9JCvMcl3HCxtGnHENBmqvVbZJQIJHTplsD5V40opLFgdBEUBSfsYG0DY2HQov3zpW+bih
	 Y+0RqYKpJkkmfW+jda9V/n2GWMiI+HTq5ppke3Gt6iPGQ/xtwqGqtbaGJH0C24tdfPHbH
	 4Phzrdndmv/Rqjma6Bsjs5fRvzKmwYYK7zaApdpzxnM3w4vtB0fh3kTKNd44cMx7WqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658837;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=vAV6CoYDx/tsHCXkNgUvw0Ei8UmdM7PxKebo6cO7nDc=;
	b=RAudoJTMlnwQU4CHYowkzTrEY74PpEkUbG0CnAEs35sdOANQCSuddGj7QsecwwTQuHvI
	 oMfJMcZd7Ljz5BDBCaayCAiRKA1Jheju4r9AYwnjp9jeCDMYHYwP4pDFYf7ixqe3TWRtX
	 QY85FurugFctO1QZhMTP4vkMhRAXRcoLcIydbamtPpC0rvLa6o8GCpnbEsVCyPHg5qUHu
	 dBbNPCbncYA/QRDEKL9gNeIS/zqimpLo+xqVdhgnKZ9Ug5dFJONmOZLnSbihHUvMLVE47
	 cw32IHINSu8exfVUQg4GgNWpR82WWtd7aavjtKtPxrb3HJZrvRuys9UGlqhmmaEYavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zzK6cgs6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MetaMkEk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zzK6cgs6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MetaMkEk;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E53606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zzK6cgs6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MetaMkEk;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zzK6cgs6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MetaMkEk
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2990433872;
	Mon,  7 Dec 2026 15:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796658835; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vAV6CoYDx/tsHCXkNgUvw0Ei8UmdM7PxKebo6cO7nDc=;
	b=zzK6cgs685MREryMSkbX1yrbqZsyf1HheWS1xINgVmwZUYeuez6ucnA8FRnJ2jIPhKIxv/
	P0/gEFawI5GibMzKStzhFLur/9/y8gIFbzHKOqgyOc1KuGlzT13x92EAVoFZn6miVjDGdI
	i2gYOLU31oVStyXX5bd2jtsfqk2m1u4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796658835;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vAV6CoYDx/tsHCXkNgUvw0Ei8UmdM7PxKebo6cO7nDc=;
	b=MetaMkEk/JnL9NZMe4G9S4vz45DlUIiVZG4AyvotFrsVfsh9yXFLXwop86wg5XkAyZcV4Z
	6kVsoEP+5MD7pUAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796658835; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vAV6CoYDx/tsHCXkNgUvw0Ei8UmdM7PxKebo6cO7nDc=;
	b=zzK6cgs685MREryMSkbX1yrbqZsyf1HheWS1xINgVmwZUYeuez6ucnA8FRnJ2jIPhKIxv/
	P0/gEFawI5GibMzKStzhFLur/9/y8gIFbzHKOqgyOc1KuGlzT13x92EAVoFZn6miVjDGdI
	i2gYOLU31oVStyXX5bd2jtsfqk2m1u4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796658835;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vAV6CoYDx/tsHCXkNgUvw0Ei8UmdM7PxKebo6cO7nDc=;
	b=MetaMkEk/JnL9NZMe4G9S4vz45DlUIiVZG4AyvotFrsVfsh9yXFLXwop86wg5XkAyZcV4Z
	6kVsoEP+5MD7pUAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 023BE134C6;
	Mon,  7 Dec 2026 15:53:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id E6FVNJLWFmvHPwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 07 Dec 2026 15:53:55 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 80130B0409; Mon, 07 Dec 2026 16:53:50 +0100 (CET)
Date: Mon, 7 Dec 2026 16:53:50 +0100
From: Jan Kara <jack@suse.cz>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: reject VAT extents on virtual partitions
Message-ID: <szg2ogpqboyirrsojnl7t5jhzhno5jecodnyqugk45ycbtxkfh@jh2dciz2kfk2>
References: <179620182404.1864269.501775410872007864@skku.edu>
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
In-Reply-To: <179620182404.1864269.501775410872007864@skku.edu>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Fri 04-12-26 01:39:38, Kyuwon Cho wrote:
> A VAT inode is addressed through a physical partition. Its recorded data
> extents can still name a virtual partition, however. Translating such an
> extent reads the VAT itself and recursively re-enters udf_map_block() until
> the kernel stack overflows.
> 
> Reject virtual-partition extents while mapping the VAT inode.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

In principle I agree the problem exists. It isn't a particularly serious
one and I find the fix is rather narrowly targetted at the case you've
found but I suspect there can be more possible loopings with partition
block remappings with things like metadata files etc.

So I think a more robust fix would be to introduce a new inode bitflag
i_part_mapping and when loading extent start of a file with such flag,
we validate the target partition type is UDF_TYPE1_MAP15. Finally we'd set
i_part_mapping for VAT inode and for metadata mapping inode.

								Honza

> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> The reproducers create and mount crafted UDF images whose VAT inode has
> a recorded extent on its own virtual partition. Mounting either image
> requires root in the initial namespace. Both the UDF 1.50 and UDF 2.00
> translation paths recurse until the kernel stack is exhausted.
> 
> The decoded UDF 1.50 trace is:
> 
>   BUG: TASK stack guard page was hit at ffa0000000e87f68
>   RIP: udf_map_block (fs/udf/inode.c:349)
>   Call Trace:
>    udf_bread (fs/udf/inode.c:1252)
>    udf_get_pblock_virt15 (fs/udf/partition.c:79)
>    udf_map_block (fs/udf/inode.c:370)
>    udf_bread (fs/udf/inode.c:1252)
>    udf_get_pblock_virt15 (fs/udf/partition.c:79)
>    udf_map_block (fs/udf/inode.c:370)
>    udf_read_ptagged (fs/udf/misc.c:256)
>    udf_fill_super (fs/udf/super.c:2392)
>    get_tree_bdev_flags (fs/super.c:1821)
> 
> The patch was tested on v7.4-rc5 and rebased onto linux-fs commit
> ffe1e23e5036 ("Pull udf partition freeing fix.").
> 
>  fs/udf/inode.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/fs/udf/inode.c b/fs/udf/inode.c
> index 8f1f7c3da725..c3a54f32847c 100644
> --- a/fs/udf/inode.c
> +++ b/fs/udf/inode.c
> @@ -369,6 +369,21 @@ static int udf_map_block(struct inode *inode, struct udf_map_rq *map)
>  		if (ret < 0)
>  			goto out_read;
>  		if (ret > 0 && etype == (EXT_RECORDED_ALLOCATED >> 30)) {
> +			struct udf_sb_info *sbi = UDF_SB(inode->i_sb);
> +			u16 partition = eloc.partitionReferenceNum;
> +
> +			if (inode == sbi->s_vat_inode &&
> +			    partition < sbi->s_partitions &&
> +			    (sbi->s_partmaps[partition].s_partition_type ==
> +							UDF_VIRTUAL_MAP15 ||
> +			     sbi->s_partmaps[partition].s_partition_type ==
> +							UDF_VIRTUAL_MAP20)) {
> +				udf_err(inode->i_sb,
> +					"VAT data extent uses virtual partition %u\n",
> +					partition);
> +				ret = -EFSCORRUPTED;
> +				goto out_read;
> +			}
>  			map->pblk = udf_get_lb_pblock(inode->i_sb, &eloc,
>  							offset);
>  			map->oflags |= UDF_BLK_MAPPED;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
