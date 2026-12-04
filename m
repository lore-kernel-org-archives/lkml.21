Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378126;
	b=dRydL+oBwVt6drmOYdtKAJkCIODgzMQMUWemN/7paJt/hX5gAI6ZBh+4tVfzLWyHk3gd
	 eDWT4tqkGCDit7kIyhGFrSxtq8HNQ6W0AIfSIkaSmiAh+f3J5GAIMOApoIuViFv0g2clC
	 lKlfvJky7Y+GdjjZJdkmW9Khy7pQ3V78t+O8d/cS6mbrE2sV2D/OkZdgbOJ1J6Nw0/5Ty
	 tJ/gWOUxuDhG+41JBE+aAixLiDu6j16MDi50HDlWHvgvnxAx4mckreEh1OaBKRlBfSJ9m
	 IBPBKLwaXSlpDJiHMeehlFW3RG7bVGhS4JJMTjFSEoDy4upeHkXhVlYFjsoytYNyhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
	b=sQeun0VAr++Ds8bHg8akcgNpPwCrtqQ7UhDuTxG6uMndul/37e4bRHqSlwC/b5+FhZMP
	 Qf3I8atnuhj24+blzawkjU9oRShoy4hy9XHlN+K0OjrKWoU3N3cBL16n5C2L/LJTToLsj
	 Z5hI/YTL2XbYDuBczMvGjOnJRumpfeUxSIajyZaaupiQWDFRR2Hx6NktrDDGeu1LcFLUY
	 nVJmx4M+MC0DCJDBBZVtTaobOq7ox8KtSJi5JB9gqs7/hyTAy1/wtAI2XsFjpYVS45bfe
	 w4IuW7uqFc3ZtSRf6+VDvTxIhHBQft7qBQavpUvzVcwRW2SWY5vEGHD7UI/GVPNcDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFjuX23L;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8512A606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8512A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFjuX23L
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f03eeda984so4650155ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378125; x=1796982925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:from:subject:cc:to:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
        b=EFjuX23L2b//ggVEeK1Y/WHVXWbhz3298WTL3gTBwomgFqt/5tnhkFpNN0OySMcmo4
         0n0CSuG19Yd/wYjRlsgIt5NvVGisXY39aAWfpmDH7q9toHLICJGObqfON5UEAxTo5DSX
         MlLvO/lH21L7TdlFUDYRAxmQdZL6BzH0lVxdsu6YxTPCfQ3v+fDvwUM5ZyN3KDRN4pAq
         yK42s13Iv6+w47Z0XNWp4wfZAgqDqNDWtTV35+yqTxV38fljteb8H7W9IKyP2HwtZtqf
         0IGlt5YzbU+NONGj5PixhLOZ+BZwBI0a6AbtzCDz9lfEaL0M4PYRVIu9U7ugVnXZL3yg
         eadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378125; x=1796982925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:from:subject:cc:to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI9QPI6L6Qy5xMOBPhZMBOsih8AnCnZVb3ZcI8Bwt/8=;
        b=SLLUVBSrfLxkeweDih8LM86gXJDwxiQT/jyHqVTLggs8Yh6vR6PaGopoaCha56+vaR
         vMA8tLtwBImwyc8wvuBEmWK/hnyODLd7CAJxq6iAeDRlRsDda3FNt6NLdKx7GIMhn2Pt
         CfQyzC+sAAbyPkAxYwXA+ER5DDfmrk5o/2LICjEibo/i95Y1zyLyg2pIdcRJJOXMQU8l
         ALuTiIvcMCqbXJfDDkymX9RhwP8U2bzzoGshBebi/9x2o3mj/H6WrpQOgUsg7FRWcVAL
         BK0oczfx7+0wjaqaI+QdT7aH0bxvqNi9OAeEk/qfkLuMjQ/1QpNFT1OelHjII6a6WUw5
         Z9ig==
X-Forwarded-Encrypted: i=1; AL+hErGcTq1O96XSm0rgt/2tkWY8maOCVPGtfWEFlary9+C75P8m89GccpWdqZc5fofjSwN3DKYbXbPH2PL6lxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dQmzuj1oayXf96A0ZSbqSHlTd2/MgHtVCzxJlaUCK9hVskVD0
	f8ypisjOckveRCNDw0zImMz27c3HtLu1zEGtzj68DI13pUElpb1NQxFzQ1Qx3Q==
X-Gm-Gg: AZFdTZcVzenKe/p/z9VxN5HbRP/U/IH7VaQAkLysS5ZWLgwU9zUwNo42/ZHmZOI+Way
	9C0V7LNRtfmYOzs1sqIzm6+rnnIyJlIkuLRGdmwr/Y23wP7EXSJnebg426cDsnzfORf2XKzYr3o
	0hCVH6WIClQEdyBesEnAt2mlP7FczASpDTNBD8tr9kr+y1hLbBRJZL4sGecfixWhcXMXEORRiMo
	O7s/4JwJUwJcFibbu0D+7er52Hx6DVnLFzreWpNIYCvSNXEeYWigzH9JyFtr+/5ngBWnen/4hL9
	oZwJnD1C4Q8gt5KlZJBVHGJIw+xdgRdn4WLIRluElcJfzdo7dzNU6eRKpfIBNCDD7w+jVvicK6/
	o2sUwkyLadQqj74X/q2NhUroQh8a4xHAgCtLNmwVI2AI6/jbZTTxki0Oq84MZSIuz6IJKYDZEOS
	FosBDJuUyRCKEdYFGQXCqbU2n0r52oOmWQQJlnboosC1TTbpzVj7PUnayP6RF22KlmaBQwdrsrP
	3Xb+dHy0GtcqIl+PWF25fagyxwoxX/g9iTFozu2D2h2ggNKY+ztY5RqfN/9hwkWFaewkKezBU1B
	rRhmsjBrYpMkE9UqtPq178QIGt1kpR5/LhVUWw6y8XgeBhx8aHbuRQBuVvuo
X-Received: by 2002:a17:90b:2748:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b5e064ece0mr1190881a91.40.1796378124553;
        Fri, 04 Dec 2026 01:55:24 -0800 (PST)
Received: from localhost (madb688455.ap.nuro.jp. [219.104.132.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd23a70sm1194964a91.2.2026.12.04.01.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:55:23 -0800 (PST)
Date: Fri, 04 Dec 2026 18:55:20 +0900 (JST)
Message-Id: <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
To: kyuwon.cho@skku.edu
Cc: slava@dubeyko.com, konishi.ryusuke@lab.ntt.co.jp,
 linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nilfs2: validate segment summary sizes before recovery
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
In-Reply-To: <179621427629.2668950.8242567196312880856@skku.edu>
References: <179621427629.2668950.8242567196312880856@skku.edu>
X-Mailer: Mew version 6.8 on Emacs 30.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Fri,  4 Dec 2026 01:41:04 +0900, Kyuwon Cho wrote:
> Recovery trusts ss_bytes as the initial offset into the segment summary.
> A corrupted value larger than the filesystem block size reaches the
> BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can likewise
> place the recovered data past the logical segment.
> 
> Validate that the header fits in its first block and that the complete
> summary starts after the header and fits in the declared log.
> 
> Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> The reproducer mounts a crafted NILFS2 image whose segment summary header
> size extends beyond the filesystem block. Mounting the image requires root
> in the initial namespace.
> 
> The decoded trace is:
> 
>   kernel BUG at fs/nilfs2/recovery.c:268
>   nilfs_read_summary_info (fs/nilfs2/recovery.c:268)
>   nilfs_salvage_orphan_logs (fs/nilfs2/recovery.c:355
>                              fs/nilfs2/recovery.c:693
>                              fs/nilfs2/recovery.c:832)
>   load_nilfs (fs/nilfs2/the_nilfs.c:352)
>   nilfs_get_tree (fs/nilfs2/super.c:1069 fs/nilfs2/super.c:1222)
>   vfs_get_tree (fs/super.c:1881)
>   fc_mount (fs/namespace.c:1282)
> 
> With this patch, the reproducer completes without the
> nilfs_read_summary_info() BUG on fe6ff8d5d675. The patch also builds on
> the current NILFS tree at 0a99f20855ea.
> 
>  fs/nilfs2/recovery.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 

Hi Kyuwon,

Thank you for the patch and the detailed report.  The validation logic
looks good to me, but I have two minor requests.  Please see my inline
comments below.

> diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
> index c384325a57d0..b09a2e512e16 100644
> --- a/fs/nilfs2/recovery.c
> +++ b/fs/nilfs2/recovery.c
> @@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector_t start_blocknr,
>   * Return: 0 on success, or one of the following internal codes on failure:
>   * * %NILFS_SEG_FAIL_MAGIC	    - Magic number mismatch.
>   * * %NILFS_SEG_FAIL_SEQ	    - Sequence number mismatch.

> - * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
> + * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of range.

Since you are already updating this line, could you also fix the
pre-existing typo in the kernel-doc comment ('NIFLS' -> 'NILFS')?

>   * * %NILFS_SEG_FAIL_IO		    - I/O error.
>   * * %NILFS_SEG_FAIL_CHECKSUM_FULL  - Full log checksum verification failed.
>   */
> @@ -217,6 +217,7 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
>  			      struct nilfs_segment_summary *sum)
>  {
>  	unsigned long nblock;
> +	unsigned int header_bytes, summary_bytes;
>  	u32 crc;
>  	int ret;
>  
> @@ -234,6 +235,15 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
>  		/* This limits the number of blocks read in the CRC check */
>  		goto out;
>  

> +	header_bytes = le16_to_cpu(sum->ss_bytes);
> +	summary_bytes = le32_to_cpu(sum->ss_sumbytes);
> +	if (unlikely(header_bytes < offsetof(struct nilfs_segment_summary,
> +					     ss_cno) ||
> +		     header_bytes > nilfs->ns_blocksize ||
> +		     summary_bytes < header_bytes ||
> +		     summary_bytes > (u64)nblock << nilfs->ns_blocksize_bits))
> +		goto out;
> +

The check itself is correct, and it is nice that you accounted for
'ss_cno' being a historically added field.  However, the reason for
this lower bound may not be obvious to general code reviewers, so
could you insert the following comment right before the 'header_bytes'
assignment?

	/*
	 * Validate header and summary sizes.  Allow the header size down to
	 * the offset of the ss_cno field for the earlier format lacking it.
	 */

Thanks,
Ryusuke Konishi

>  	ret = NILFS_SEG_FAIL_IO;
>  	if (nilfs_compute_checksum(nilfs, bh_sum, &crc, sizeof(sum->ss_datasum),
>  				   ((u64)nblock << nilfs->ns_blocksize_bits),
