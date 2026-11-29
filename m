Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967407;
	b=ZaePs4KyYeUkoIT79ok9vsDBW3Bdz4oNSdPrMScbeRxk+hagrfmS4j6igysnpNgFH1JR
	 7pTPlUOsSK6FGtO1FHMzwSY2+D//cNEnRHRf/1izeGmqEGBOjCivECHCnG7wy+XatiBTb
	 m5zQ3Lo3/6+lE0RM9Rih5GPPWC5wOP+4ieHrcAsT7iu30sJRc4qOQkcBxtoPErhrOyxV9
	 KvlV03irag2jNjcdKntROGV/Tlf3dzzP+BvSNLvF7s/6B6bxw/PtHdMgQFY6ZwUz6pa2H
	 ZwDQvIGB+7yQ33QL1Dx+5ACpPeZiSxsw6bvY4bxx6119AyJ6IGl5jQdrGN60tU8f0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xTeo6h7K3M88QbQhwInRsY9M4A2a3MyNAzsh+de1xZk=;
	b=QIqp1YD12lA8rdcxQkKcUrScru8WWWhkJ15cUONFmFzQ8SDOsZzvRMhPTbkh0/qcg31Q
	 wM7SMezdpDlGEIEuKfHcKuWawaEATFsmBE1WxBHZ9n2RCnbBdSwRHg0AnwY7g13uGwKcI
	 5Y9Jycn5cglOlP/9Rm//l09ESJkPZ9lpPy71FmJG097ibiGFFeD2ht9Vwrk+ceHmL2wiT
	 ZAv1wFW+Xdc9Za7xMZi/M4RO/onmH/Lauxli+seRqXODCfqJIS9B9GftSGpOv6J3aoI7Y
	 nwFmypUK4WGVPBBMXqpWmgr5weFROTUM16w9M5xtCPpTuU6WENFn0nA2uXln/Gq4VDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5J67ymG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782C5606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5J67ymG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310561F00896;
	Sun, 29 Nov 2026 15:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795967407;
	bh=xTeo6h7K3M88QbQhwInRsY9M4A2a3MyNAzsh+de1xZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m5J67ymGsj3Lsg3YBKmstwBdPAYb/XkerZtKtw55U8wWusLmrgNKb59xxcdyXkWEq
	 7FVbQBzUOwmSfFCspXt6n13un0qA+2FmV9o25I0pf6kEI0RD6+7lc4GM5+Hg+NMOWn
	 WETO3wQS7i8pD5EkXkLYOh82N8iiGcrET0M+2BCYfoC9Qrd546gwjasB+l8inM3pkR
	 OeIcoIsnyCFkTnwUHGzD5PpTEAFK5H+vvFmwLc6pox5WyYIlLLRCBsVpDL/G1k5uZs
	 SVVkCQ2K0BVqmoTIUIpPbzLAObHX7XzQQPxOhK72fxW3ollZfEf4Ldj392qSdDUNPN
	 Lne/KrVCBGHpg==
Date: Sun, 29 Nov 2026 17:50:01 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mm/secretmem: Keep locked memory accounting until
 inode eviction
Message-ID: <awxJqR8gJLj_y0h9@kernel.org>
References: <179586776810.146060.16432032400935006500.c113-v3@gmail.com>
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
In-Reply-To: <179586776810.146060.16432032400935006500.c113-v3@gmail.com>

Hi Kim,

On Sat, Nov 28, 2026 at 09:09:28PM +0900, Baek Kyu, Kim wrote:
> A secretmem inode can outlive its original file. An O_PATH descriptor
> opened through /proc/self/fd keeps the inode and its unevictable folios
> alive after the mapping and original descriptor are closed. The file
> release path nevertheless drops the locked-memory charge, allowing the
> same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.
 
...

>  	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
> @@ -309,14 +295,14 @@ static struct file *secretmem_file_create(unsigned long flags)
>  	inode->i_mode |= S_IFREG;
>  	inode->i_size = 0;
>  
> -	atomic_inc(&secretmem_users);
> -
>  	return file;
> -err_free_priv:
> -	secretmem_destroy_inode_priv(inode);
>  err_free_inode:
>  	iput(inode);
>  	return ERR_PTR(err);
> +err_free_state:
> +	free_uid(state->user);
> +	kfree(state);
> +	return ERR_PTR(err);

I was mistaken, and v1 with if (!state) in secretmem_evict_inode() looked
better.

The only thing that was missing there was a comment how we can reach
secretmem_evict_inode() with zero state.

-- 
Sincerely yours,
Mike.
