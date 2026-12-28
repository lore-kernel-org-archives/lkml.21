Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469718;
	b=JJJ2R7gMajfO+TV4nWEgqCPF0nap1ZNsRiXAgh2VGjTshC7dlvJ9Xh3uHjMJyTZJHz81
	 lrxYqspxole//3MWAiCjYf4ormfVe+5haTDKzoFquCk3RRjS/h/FjEs4V6BkJroeTWCKu
	 edkcOPlkNxEdgtAeHQW6ZT13TMvzbewReSEUiA28ju5+JhGxaM6tBlqsGz21wZzz9HZIH
	 z4xGA3aDS8r4p7FCjN/pKN8VXACe/0xqrrxbVuMa3gZPU+z5hkxeOPUoLJidVlgXLq+Q3
	 CgzoCevdtlsb/wl+O273+N/Z/JQk01qra01LEFlVA3yiu1VkScMjhwVr7fiIteWpJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gx5Kz+cXPjdLXwABCBqTiitu1p8gsfS+cyZNTx4NIk0=;
	b=Iv2qC48L84F9zMJab/i5HO1fA/b+l9k4Ib65Hr5bO12QVWCgR7SOaUaZC/PZ9BfIKZh9
	 4NkE+IB+0u8H3YVEUMEwah5iZfX3oP+i5Vac/T7QGGOSPPSB7qBmH78DlinueBp7hSrBb
	 qqwdYhxk6h+n48HWYPon0un4bdLd+xyrwgUtSszw6YBZ0kD7tEBm2dMD4/YuiGrRGtec/
	 odOiDzKyHbwPsQ4bEaJ+lTuR2E+bsgypeaVUjgmdx/J4f8LoCSr3jcbnsrH59ZiHuwtmX
	 tIYDMK5tixCb4Jo2rOzqG0iwN0Tld7csIJCoP8cNtExFBOHlSi37s8xnQw54EIdCEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=StZSF6UB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3BB606A6BA
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3BB606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=StZSF6UB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f076c2b102so488777f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798469716; x=1799074516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx5Kz+cXPjdLXwABCBqTiitu1p8gsfS+cyZNTx4NIk0=;
        b=StZSF6UB8fOKkGlJTscpgf4xPoClUIwGzAtAZ2gMJa6RdC7w8to3crkSWnskRRGB1u
         Vm9bq1V/EFW66I8zNvQuWCy1aatb0J1pM8Vj5uNOkdATKwOtZftCUq7nXXE12EvtNdWV
         vflqFhUXgjufcQHwKQGI6yyCBqVu/71uTX1TX10MdGGhnMJVlWuZB3LT6o2fJpTKl2NV
         qxA77EOUoKCeH4EXBcuWFzcU2T0EltH8ve1By/1bl0lJ5nAE9qRpBr5MjAQEx9SwtlGr
         ZOMXEUozf6ZduzWw8tKmA6TpumedqEZ2VnGEzyKNNatgNURc+LsKdY40h7AIxKTF9GBg
         OYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469716; x=1799074516;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx5Kz+cXPjdLXwABCBqTiitu1p8gsfS+cyZNTx4NIk0=;
        b=uv1QMQDvIxZuhYSPFh27NnnFY7K0HyPxOvBewayYAYitIBzy+vG0JXsDAZW8Y8t55+
         Itt7mmMYX3VlSXERI/BE0+ens1V2LmfOsk+QvLYWSvawPtJSPSsiTtIssOlWrKbtWkje
         DW2tDLA3mk8hBzPEyPF5bFj1QqLIr4oQYXqm44wRAWSDKQjC8/EL6bzNi4iJ84lzy/Vo
         7N/FaJ8tEiRhhbGeLNZHSSDPXpge42Nj+Z6AirtKDij7c5RZAnVAugKf/FTGP6L0wWMo
         xb1iM85ou3pgL6hrT/ZmD8svfRGAkuKt7vGiR9hiNownWY0fgXWdchQaTNqoyEncD2oS
         GYRw==
X-Forwarded-Encrypted: i=1; AL+hErHeB4db7Ob3wIEM1irjj2yFXTEvZbAa9lWi2xnO0I0t3r3z6qE2LIGsyScEbmdZn+8Z1LecT0mTxk/NXDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN0XyxryPklHtzzkKsWuZV0kXPFwrQ5LObvaFmmYiEPikCA2OD
	Ik+FT4Nf5ZTJ8E24GBWUURIHAuWjahHOGTQQnrdd4G6l4HTvje+/pW486oiAL8n4ClQ1wA/sfvK
	FNbEObI4=
X-Gm-Gg: AZFdTZcTZDlt56F2Ix8zzJEOgWUM5A3rkOy6zZel1/aFvPoOzFHajguuBgSL9yUtz/p
	J/XaJhPqVpHwRiHdKDScL2ptmcMHIGZT9fQI8gXuhafjHRMNYo4twXiBGWNVsxOjxAyO7SKsY7u
	0Uofk4acsEPSbYMod9EaYDQtVDWafn6PR5UVFQGgBC36qRdoZTBIoc8+ByCMHBs6WAa2YRoc1ec
	H8JCqHEwmX8uncMEPaIqfxFFAbvyR8dUUv21FLWZD44C3mlXVtI0uvkOF1boizqvw5rLab/F3tS
	v1ochugH67q6t4EK7yo2l+W2C1gW+EcsKxIH5skWPu5o6ehbpYM82ieV5skEyxnBj6vs5jjU/l+
	xEvchzrQNJz7dBTteeKGsSz9hDNdrHigFBb0aijeCADSuEDodolyJXk0h5gHWKUqu9q0FAN/8HY
	VYIsJ5eZ9gUDWXEcEogpV+taZFNfHDYFL4vPaJIT8HeUt5uGDab9SCESpXIXmRD/z3Fahgw6/lV
	OYZOFJF7MlHAlzizuf3IdyY9RaRTv6C7n+yae3pJuNDwG5rCOjzt9lyYmxIE/rd6Dq1bqJQqZqx
	JX6TZTOpMZFDc6Zk/WAmu6fthzNFvJEwqfhSeN7bRcrO9f//LdFbmtiw
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr257461635e9.1.1798469715864;
        Mon, 28 Dec 2026 06:55:15 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm43211431a91.5.2026.12.28.06.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:55:15 -0800 (PST)
Message-ID: <8815a420-a0ae-4c91-aaf8-257e4aca63b9@suse.com>
Date: Mon, 28 Dec 2026 22:55:07 +0800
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
Subject: Re: [PATCH] ocfs2: fix inline xattr space accounting for fast
 symlinks
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yifan Deng <cucdylandeng@gmail.com>, stable@vger.kernel.org
References: <20261228111412.3681598-1-joseph.qi@linux.alibaba.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261228111412.3681598-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 19:14, Joseph Qi wrote:
> A fast symlink stores its target in id2.i_symlink, which is the same
> inline area that inline xattrs use, and it stores the terminating NUL as
> well.  The target therefore occupies i_size + 1 bytes, but
> ocfs2_xattr_has_space_inline() computes the free space as
> ocfs2_fast_symlink_chars() - i_size, one byte too many.
> 
> With 4096-byte blocks and the default 256-byte s_xattr_inline_size,
> ocfs2_fast_symlink_chars() is 3904 and the inline xattr header starts at
> dinode offset 3840.  For a 3648-byte target ocfs2_symlink() copies 3649
> bytes, so the NUL lands exactly on 3840, yet the free space is computed
> as 256 and inline xattrs are still allowed.  ocfs2_xattr_ibody_init()
> shrinks nothing for a fast symlink, so writing the first entry sets
> xh_count, whose low byte overwrites the NUL.  After a remount
> ocfs2_dinode_has_unterminated_fast_symlink() then rejects the inode:
> 
>    strnlen((char *)di->id2.i_symlink, i_size + 1) != i_size
> 
> For longer targets the free space does drop below s_xattr_inline_size,
> but ocfs2_calc_security_init() never learns the target length: it
> predicts inline space from the parent directory's blocksize and the
> xattr entry sizes alone.  So it reserves no external xattr block, while
> ocfs2_xattr_ibody_init() returns -ENOSPC and __ocfs2_xattr_set_handle()
> falls back to creating one with the allocation context that was never
> reserved:
> 
>    kernel BUG at fs/ocfs2/suballoc.c:2213!
>    BUG_ON(!ac)
>    ocfs2_claim_metadata
>    ocfs2_create_xattr_block
>    ocfs2_xattr_block_set
>    __ocfs2_xattr_set_handle
>    ocfs2_xattr_set_handle
>    ocfs2_init_security_set
>    ocfs2_symlink
> 
> Both need an actively labeling LSM (Smack or SELinux).  The NUL is
> overwritten at a target length of exactly ocfs2_fast_symlink_chars() -
> s_xattr_inline_size, and the BUG_ON triggers from one byte above that up
> to ocfs2_fast_symlink_chars() - 1.  With 4096-byte blocks and the default
> 256-byte inline size those are 3648 and 3649..3903 respectively.
> 512-byte blocks already reserve the block unconditionally, and a slow
> symlink uses an extent list which leaves plenty of inline space, so
> neither is affected.
> 
> Count the NUL in ocfs2_xattr_has_space_inline(), and pass the target
> length that will become i_size into ocfs2_calc_security_init() so that it
> reserves using the same expression.  Reserving the metadata block alone
> would not be enough, because the set path would still prefer the inline
> area and overwrite the NUL.  The reservation takes the existing branch,
> so the block and OCFS2_XATTR_BLOCK_CREATE_CREDITS are reserved together
> and the fallback no longer runs with a NULL context or on an unextended
> handle.  ocfs2_symlink() already frees xattr_ac on both the success and
> error paths.
> 
> The runtime setxattr path does not have the reservation problem because
> ocfs2_calc_xattr_set_need() conservatively reserves a metadata block
> whenever the inode has no xattr block yet, and ocfs2_calc_xattr_init()
> likewise forces an external block for a new inline-data directory.
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261226064408.564922-1-cucdylandeng@gmail.com/
> Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
> Fixes: 534eadddc1de ("ocfs2: add ocfs2_init_security in during file create")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

looks good to me

Reviewed-by: Heming Zhao <heming.zhao@suse.com>

> ---
>   fs/ocfs2/namei.c |  3 ++-
>   fs/ocfs2/xattr.c | 32 +++++++++++++++++++++++++++++---
>   fs/ocfs2/xattr.h |  3 ++-
>   3 files changed, 33 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
> index f3ec348eb709..d6f324c79ee6 100644
> --- a/fs/ocfs2/namei.c
> +++ b/fs/ocfs2/namei.c
> @@ -1917,7 +1917,8 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
>   
>   	/* calculate meta data/clusters for setting security xattr */
>   	if (si.enable) {
> -		status = ocfs2_calc_security_init(dir, &si, &want_clusters,
> +		status = ocfs2_calc_security_init(dir, &si, l - 1,
> +						  &want_clusters,
>   						  &xattr_credits, &xattr_ac);
>   		if (status < 0) {
>   			mlog_errno(status);
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 6019744df719..92e7b2779f26 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -683,6 +683,7 @@ static int ocfs2_xe_entry_usage(struct ocfs2_xattr_entry *xe)
>   
>   int ocfs2_calc_security_init(struct inode *dir,
>   			     struct ocfs2_security_xattr_info *si,
> +			     unsigned int symlink_len,
>   			     int *want_clusters,
>   			     int *xattr_credits,
>   			     struct ocfs2_alloc_context **xattr_ac)
> @@ -691,19 +692,39 @@ int ocfs2_calc_security_init(struct inode *dir,
>   	int ret = 0;
>   	struct ocfs2_super *osb = OCFS2_SB(dir->i_sb);
>   	int s_size = 0;
> +	unsigned int fast_chars = ocfs2_fast_symlink_chars(dir->i_sb);
> +	bool want_meta;
>   
>   	for (i = 0; i < si->count; i++)
>   		s_size += ocfs2_xattr_entry_real_size(
>   				strlen(si->xattrs[i].name),
>   				si->xattrs[i].value_len);
>   
> +	want_meta = dir->i_sb->s_blocksize == OCFS2_MIN_BLOCKSIZE ||
> +		    s_size > OCFS2_XATTR_FREE_IN_IBODY;
> +
> +	/*
> +	 * A fast symlink keeps its target, including the terminating NUL, in
> +	 * the same inline area that inline xattrs use, so a long target leaves
> +	 * less than s_xattr_inline_size bytes free there.
> +	 * ocfs2_xattr_has_space_inline() then refuses the inline area and the
> +	 * security xattr has to go into an external block, which the set path
> +	 * cannot create without a context reserved here.  symlink_len is the
> +	 * target length that will become i_size, and the free space computed
> +	 * below must match ocfs2_xattr_has_space_inline() exactly, NUL
> +	 * included.  A slow symlink uses an extent list instead and has plenty
> +	 * of inline space left.
> +	 */
> +	if (symlink_len < fast_chars &&
> +	    fast_chars - symlink_len - 1 < osb->s_xattr_inline_size)
> +		want_meta = true;
> +
>   	/*
>   	 * The max space of security xattr taken inline is
>   	 * 256(name) + 80(value) + 16(entry) = 352 bytes,
>   	 * So reserve one metadata block for it is ok.
>   	 */
> -	if (dir->i_sb->s_blocksize == OCFS2_MIN_BLOCKSIZE ||
> -	    s_size > OCFS2_XATTR_FREE_IN_IBODY) {
> +	if (want_meta) {
>   		ret = ocfs2_reserve_new_metadata_blocks(osb, 1, xattr_ac);
>   		if (ret) {
>   			mlog_errno(ret);
> @@ -3036,8 +3057,13 @@ static int ocfs2_xattr_has_space_inline(struct inode *inode,
>   		struct ocfs2_inline_data *idata = &di->id2.i_data;
>   		free = le16_to_cpu(idata->id_count) - le64_to_cpu(di->i_size);
>   	} else if (ocfs2_inode_is_fast_symlink(inode)) {
> +		/*
> +		 * The target is stored with its terminating NUL, so it takes
> +		 * i_size + 1 bytes.  Counting only i_size would let the inline
> +		 * xattr header start on the NUL and overwrite it.
> +		 */
>   		free = ocfs2_fast_symlink_chars(inode->i_sb) -
> -			le64_to_cpu(di->i_size);
> +			le64_to_cpu(di->i_size) - 1;
>   	} else {
>   		struct ocfs2_extent_list *el = &di->id2.i_list;
>   		free = (le16_to_cpu(el->l_count) -
> diff --git a/fs/ocfs2/xattr.h b/fs/ocfs2/xattr.h
> index 1dd08f979e3c..63751cd20a0f 100644
> --- a/fs/ocfs2/xattr.h
> +++ b/fs/ocfs2/xattr.h
> @@ -62,7 +62,8 @@ int ocfs2_init_security_set(handle_t *, struct inode *,
>   			    struct ocfs2_alloc_context *);
>   int ocfs2_calc_security_init(struct inode *,
>   			     struct ocfs2_security_xattr_info *,
> -			     int *, int *, struct ocfs2_alloc_context **);
> +			     unsigned int, int *, int *,
> +			     struct ocfs2_alloc_context **);
>   
>   struct ocfs2_acl_state;
>   void ocfs2_calc_xattr_init(struct inode *dir, umode_t mode,

