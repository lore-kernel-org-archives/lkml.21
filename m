Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815613;
	b=weraRV8dbrPBoFnLD8ttBEBVp11GLjoy/ZH7EBE+6V3sYHs72YD0EZfCS9bLdcSwdGQb
	 vxcZdixy9080lprHnsrlybc0G7BxABbx+CrAADVuDVSVXjzFFU/CtJpVPupy2Yx3qobWr
	 LCJoRSY5Ud1ICfvtsQme9ACkGHW0/0BJ13FC+tV4/ZjRpgOUj3fuDejG/c2FiLu7+zR8R
	 XOxPWJvi4sXUya+4iBvj3NJpGc2sr9Ge3drTFHIq7RptOoUARQktynULuedDIuaaUI4sB
	 vLjIog3SBLvK0+6FpySHursoWhPEHffQ5yqtNQ+Ojacfz4ULjoWMqK0byoZa4TVoKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
	b=ZkHp+z93gsVBQjn5ylFVsGtTaQ7h7mCLuyTklasochufWIldjRJvHRiZW0qR2+TcOMvz
	 FaXlCXX8dB4jgkHhkjIY9s4UNje7EqBT6nOTE5l0cHNNlvcHn6RcGutsPR6n0diw9gtZ0
	 /6XEYlGyiHSXizhN3Z0qHpztQ8daKqdPCMXSmXZ3rFqzV48cphOMKZSX/a4Lp9igUDFCG
	 WIM1NYL8zE31zYE7uRlZPaU3EkQNqKNGVNewUX8XJz2pOncINDblskEjiPzD3nLT7qvO5
	 VTKoUvmcvFLrMgrxd1dJc2KmN159nlAhuAr5SF3KkKHKzxR/A/AazimH5r5Ee7KKX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DTytBJIv;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0824606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0824606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DTytBJIv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3498765e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797815611; x=1798420411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=DTytBJIvdIarnsx35o6WDvfEbFRf4OY/3gdViNuq8ZjVTLU7x8wM6hU+XSX6agYMBn
         3zYAo+/lcCgbzS7rin7m1eBbpznoEBofYvMGhiOPbDnM561TfpFhK/la8g47ooXfVZeh
         mGrNnZtdpJbSWg/x0DWZJu1c9PxEnoxgA90R9Nq8mJ1+jR9qhvvOe02bNbmcGoz8ko/E
         63cnm5OXURCbZ1bIO/SKXZBg9MJ1+TnGOyPFD9eerXJBIU99cLFMmr19gBC7urWBYVEU
         /lNiEhObCJn6Qdjinpzur2QkUd3CjDgzWD72ZjenfBa9hiujfkts62aFZDTlyNcBzB6G
         Nnzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815611; x=1798420411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=rJywEfLxHCITlUZFYlDPX0VAB/uj8FLm2VU6D1zs1Gym4jdR5jSioX19NxhN/FadNY
         8G9CKmaDRKyTndjH24t+6HhyuPNFXRv7No5hm5xaE2BLxLnug9dTL5J302MqXBQrb95U
         UbazYvD9FUNL9VlCZZVnRwe8uP/Qv9tHK/gjpsredwZfbn1ZsZvKTd6A05uM9EgWZyCU
         gnmg8T7TViDbM4u3H5gnetlYuILYhZDsqMdVh1fXfhAWnhHvvaA/QyfDrGp/lKppw1CT
         MBkayz9nOpW8vc2k1/2SeW8SBfUaDNgo2M+tWEZdjqMLSzRCKvzCwtu0zoNcGohijYWq
         fC+A==
X-Forwarded-Encrypted: i=1; AL+hErGq1zXR41KOKQRl+wSUnRzcSK/eTqKDzp0AelQ26H2l+XthnSawUGfaC9jQYx9PcUcWGlKvAUopLPEbkj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6T1UaxEeStfgtQv0325hSDJXLYTGr8G87p4fOD3YdgNGB/Uow
	xhygCgpfv0EDi4R2VEWnBpPyR5Jpxp9kVvY+f5TNFahSZzQ5gC3osu2ZuNBun99rs1J7xtYSTm9
	h1DkjSwq7dA==
X-Gm-Gg: AZFdTZcpSNPvOvhG/5hHQqef3TKC0zr5wgROZPWSVex2tcTGStgVxgykuUIQV34j4Ou
	trOJ0I6aC11iCmeQzTu++rY9JDqsltBbeJWM8b+/cRsiezezW5EwD7k79PsgUFQ7dL2U8mSWvI+
	nvz7ECmkqw6WnHZQ79d83sP/RnBnurmetZt53nU2mcWFzz1P7wZMQ7Xk2/wrqoY82ModFWav/Wb
	H0vlubh7v8UQwj6YDRnaGgcq0kt/Ylvhv2oWOn9IVd1vx5WHycJDCHmoXOSeUfGpu9qf9U+pq/Q
	zLTi6DAYUSJvydm92d6WjSO0b4K5L+BeH4mCf9hszK0dmb1+hV7kqqDkyS/W8GfEAITiIa/MymK
	TkD7D1JH/drxJtP/q0zJ81Nwzivo2YaUiD51ejGj90Eod7XDBCrpOUTl5CPhfgtM9ollNLDDnTW
	NIGLn1UieuMeR8djWFNVrnZ/g8LElXkS1IqkdI0B7rXancpUq/O7UswZCAKkfUT6bB4IEAUMXBZ
	p0Ubrs7l13HsHKK57ivFKSKKnpuMhCtxJrQChkzUV4ntuV+80BfNpK86EpifKl6gwYvGLoJ0phv
	bz62of3051YVVc/sqzKoXb5QUsqmXLuOY/erGgvmtfn5s/jy8G7KaqvS
X-Received: by 2002:a05:600c:620b:b0:4bd:b2e4:9899 with SMTP id 5b1f17b1804b1-4bdb2e49954mr90318875e9.2.1797815611300;
        Sun, 20 Dec 2026 17:13:31 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm4463864a91.5.2026.12.20.17.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:13:30 -0800 (PST)
Message-ID: <d1a2cc6e-be32-4181-86de-7eec1e199526@suse.com>
Date: Mon, 21 Dec 2026 09:13:25 +0800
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
Subject: Re: [PATCH] ocfs2: reserve extend credits in
 ocfs2_add_refcount_flag()
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yifan Deng <cucdylandeng@gmail.com>, stable@vger.kernel.org
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 21:39, Joseph Qi wrote:
> ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
> split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
> transaction with only credits = 1 plus the refcount-tree credits from
> ocfs2_calc_refcount_meta_credits().  It never adds
> ocfs2_calc_extend_credits() for data_et itself.
> 
> ocfs2_mark_extent_refcounted() can split data_et and grow the tree
> (ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
> When the extent list is full, dirtying the root, the edge blocks, the new
> extent block and the suballocator bitmap consumes more credits than were
> reserved, so jbd2_journal_dirty_metadata() hits
> WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
> aborts the journal, forcing the filesystem read-only:
> 
>    WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
>    ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
>    ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
>    ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
>    ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
>    ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
>    ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
>    ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
>    ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
>    vfs_copy_file_range (fs/read_write.c:1581)
> 
> This is reachable on a clean refcount-enabled volume with no fault
> injection: a file whose inode extent list is full, reflinked in a way
> that splits an extent.
> 
> Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
> instead of 1.  That already accounts for the root_el / dinode update plus
> the suballocator and extent-block updates, matching what
> ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
> Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Looks good to me
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> ---
>   fs/ocfs2/refcounttree.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e352..9aab4de178b3 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -3768,12 +3768,13 @@ int ocfs2_add_refcount_flag(struct inode *inode,
>   {
>   	int ret;
>   	handle_t *handle;
> -	int credits = 1, ref_blocks = 0;
> +	int credits = 0, ref_blocks = 0;
>   	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
>   	struct ocfs2_alloc_context *meta_ac = NULL;
>   
>   	/* We need to be able to handle at least an extent tree split. */
>   	ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
> +	credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
>   
>   	ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
>   					       ref_ci, ref_root_bh,

