Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.81.181.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492367;
	b=p/5MyBgN3K2skuktWX/R3+KxANSNR6ZeAAcg98KF81bDPQIr65yaSElrACND6x1xxrOQ
	 qseYIOvfsEr87MCdoqFo3jmcl0RazTIGdHmvOcCVMkC4qVX5aJoviAsZhe7DKGdUmrPZC
	 cZrhedyRtX55SbuHj+GW46yF1vAiFgj1mcOyCskbih3R6lywiUf29nLMW5Oay+mr6YNyq
	 56dlkit4xlAtZk9lXFlFsx7i6dh5w4ylZivOdu9AcCLhDNwC9LZ80SKoEAPSfpxVbZrk1
	 wz7DbNmOFY6NpuiLowq1ffcaLKyoBTnK4d+DwQtx9/grZsg55TR/IU6s4aWx2FqdfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492367;
	h=DMARC-Filter:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=GzouR6v413J3QVOwzozAwmpHY6MuTWEuta9ghsHCQro=;
	b=f3rWi1FPgABp2K2iCOevPiZpIfNUVVUx5Mr2S81chhEir+dsbiXmfmtUQ2pTtY0BdTfy
	 6pfrQrXsTVLsoHQd20K4DqLSBGb5VNq/ehn+3uLLCBcmPoDeC+XqR+/u8Ymzs6J+h6zam
	 OslVC3NdUnt6b7NjnpY/+rLrBj2VZGhBZuw6RIxX1SBEgbYY3PhryOHh3HgeN8vp2GCKt
	 wZxo1yi5CK09Ou8Iop0nSLIrhBD/bQe09geil3AxBpAMCTNfuV3TGndLL5svIffYseo2C
	 48FgsOSqvhzcxJ9sa01sth53Ss0A3gB2/ISxhfL3NwhU9YDNhOQE1wpV4ITJm0UwiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=twibright.com;
	spf=pass smtp.mailfrom=twibright.com;
	arc=none smtp.remote-ip=109.81.181.203
Received: from leontynka.twibright.com (leontynka.twibright.com [109.81.181.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3E3606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=twibright.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=twibright.com
Received: from mikulas (helo=localhost)
	by leontynka.twibright.com with local-esmtp (Exim 4.96)
	(envelope-from <mikulas@twibright.com>)
	id 1xiI1F-000EF1-01;
	Mon, 28 Dec 2026 22:12:37 +0100
Date: Mon, 28 Dec 2026 22:12:36 +0100 (CET)
From: Mikulas Patocka <mikulas@twibright.com>
To: Aayush Khanna <ayush25khanna@gmail.com>
cc: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
    syzbot+73a381cfd08e614ed5e2@syzkaller.appspotmail.com
Subject: Re: [PATCH] hpfs: validate fnode EA bounds even with check=none
In-Reply-To: <20261228203428.282331-1-ayush25khanna@gmail.com>
Message-ID: <44e25711-3e25-8761-ece2-77155944a3bc@twibright.com>
References: <20261228203428.282331-1-ayush25khanna@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hi

So, don't use check=none when fuzzing the filesystem.

check=none does what it's supposed to do - it disables the consistency 
checks.

Mikulas


On Mon, 28 Dec 2026, Aayush Khanna wrote:

> hpfs_map_fnode() validated the fnode-resident EA area (ea_offs,
> acl_size_s, ea_size_s) and walked the EA list only when sb_chk was
> enabled. With check=none, hpfs_read_inode() still walks the EA list
> through hpfs_get_ea(), and hpfs_read_ea()/hpfs_set_ea() use the same
> loops. They trust on-disk u16 offsets and per-EA namelen/valuelen, so
> a crafted image can make fnode_ea()/fnode_end_ea() and the
> strcmp()/next_ea() walk run past the end of the 512-byte fnode
> sector buffer. syzbot reported this as "KASAN: use-after-free Read in
> sys_mount", with strcmp called from hpfs_get_ea during mount.
> 
> Validate the EA area and each EA entry in hpfs_map_fnode() regardless
> of sb_chk, because the EA list is parsed either way and its bounds
> have to hold. The entry must fit in the remaining EA area, its name
> must be NUL terminated inside the entry, and indirect entries must
> have valuelen == 8 before next_ea() advances. Four loops walk the
> fnode EA list, in hpfs_get_ea(), hpfs_read_ea(), hpfs_set_ea() and
> hpfs_remove_fnode(). They all use fnodes from hpfs_map_fnode(),
> except one hpfs_set_ea() call on a freshly allocated fnode, whose EA
> area is empty and whose loop therefore does not run. The extra walk
> is confined to the EA area inside the 512-byte fnode sector.
> 
> Before the patch, mounting a crafted HPFS image produced a KASAN
> report in hpfs_get_ea. After the patch, the same mount fails cleanly
> with "bad EA info" and no KASAN report. A valid EA entry still
> passes validation.
> 
> AI tools helped with the code, and I reviewed it.
> 
> Reported-by: syzbot+73a381cfd08e614ed5e2@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=73a381cfd08e614ed5e2
> Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
> ---
>  fs/hpfs/map.c | 49 +++++++++++++++++++++++++++++++------------------
>  1 file changed, 31 insertions(+), 18 deletions(-)
> 
> diff --git a/fs/hpfs/map.c b/fs/hpfs/map.c
> index 9cfda4321..c903e1da8 100644
> --- a/fs/hpfs/map.c
> +++ b/fs/hpfs/map.c
> @@ -157,6 +157,17 @@ void hpfs_load_hotfix_map(struct super_block *s, struct hpfs_spare_block *spareb
>  	hpfs_brelse4(&qbh);
>  }
>  
> +static bool hpfs_ea_entry_valid(struct extended_attribute *ea,
> +				struct extended_attribute *ea_end)
> +{
> +	unsigned int remaining = (char *)ea_end - (char *)ea;
> +
> +	return remaining >= 5 &&
> +	       remaining >= 5 + ea->namelen + ea_valuelen(ea) &&
> +	       ea->name[ea->namelen] == '\0' &&
> +	       (!ea_indirect(ea) || ea_valuelen(ea) == 8);
> +}
> +
>  /*
>   * Load fnode to memory
>   */
> @@ -168,9 +179,10 @@ struct fnode *hpfs_map_fnode(struct super_block *s, ino_t ino, struct buffer_hea
>  		return NULL;
>  	}
>  	if ((fnode = hpfs_map_sector(s, ino, bhp, FNODE_RD_AHEAD))) {
> +		struct extended_attribute *ea;
> +		struct extended_attribute *ea_end;
> +
>  		if (hpfs_sb(s)->sb_chk) {
> -			struct extended_attribute *ea;
> -			struct extended_attribute *ea_end;
>  			if (le32_to_cpu(fnode->magic) != FNODE_MAGIC) {
>  				hpfs_error(s, "bad magic on fnode %08lx",
>  					(unsigned long)ino);
> @@ -192,24 +204,25 @@ struct fnode *hpfs_map_fnode(struct super_block *s, ino_t ino, struct buffer_hea
>  					goto bail;
>  				}
>  			}
> -			if (le16_to_cpu(fnode->ea_size_s) && (le16_to_cpu(fnode->ea_offs) < 0xc4 ||
> -			   le16_to_cpu(fnode->ea_offs) + le16_to_cpu(fnode->acl_size_s) + le16_to_cpu(fnode->ea_size_s) > 0x200)) {
> -				hpfs_error(s,
> -					"bad EA info in fnode %08lx: ea_offs == %04x ea_size_s == %04x",
> -					(unsigned long)ino,
> -					le16_to_cpu(fnode->ea_offs), le16_to_cpu(fnode->ea_size_s));
> +		}
> +		if (le16_to_cpu(fnode->ea_size_s) &&
> +		    (le16_to_cpu(fnode->ea_offs) < 0xc4 ||
> +		     le16_to_cpu(fnode->ea_offs) + le16_to_cpu(fnode->acl_size_s) +
> +		     le16_to_cpu(fnode->ea_size_s) > 0x200)) {
> +			hpfs_error(s,
> +				   "bad EA info in fnode %08lx: ea_offs == %04x ea_size_s == %04x",
> +				   (unsigned long)ino, le16_to_cpu(fnode->ea_offs),
> +				   le16_to_cpu(fnode->ea_size_s));
> +			goto bail;
> +		}
> +		ea = fnode_ea(fnode);
> +		ea_end = fnode_end_ea(fnode);
> +		while (ea < ea_end) {
> +			if (!hpfs_ea_entry_valid(ea, ea_end)) {
> +				hpfs_error(s, "bad EA in fnode %08lx", (unsigned long)ino);
>  				goto bail;
>  			}
> -			ea = fnode_ea(fnode);
> -			ea_end = fnode_end_ea(fnode);
> -			while (ea != ea_end) {
> -				if (ea > ea_end) {
> -					hpfs_error(s, "bad EA in fnode %08lx",
> -						(unsigned long)ino);
> -					goto bail;
> -				}
> -				ea = next_ea(ea);
> -			}
> +			ea = next_ea(ea);
>  		}
>  	}
>  	return fnode;
> -- 
> 2.53.0
> 
> 
