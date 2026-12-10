Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885932;
	b=LN0ddMiVTr75SV+sbTjFHSHSQyuBCisX+Mf0irWgpJ12JAUko9IJRFlaRQeC8UVM+OX8
	 6vOJI3wVhiNTwF2Q9Lzv8XgiyzQWxBU/eIdOspwXlDzFOtdWmhy97my8+KrbKtikFhg+O
	 Inzq8dChId4B3eHBLdYMWwadTxiwopszlWC1sH2LBGG+h9MgPQE4XeC67ElAn9oHNc5AM
	 p96H2upjLV+6Hgd7B8GIz2csNIwxXB+T6ggTEShCbBtSKLT7t2n9aTVQ80ssQ6aqwZ+Z2
	 FpEiju4O3jRVGdvFEKXXWvz9hr4qfZoz06y29BE8CYg9bJhlouo8vSGMx2h0IpzC38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885932;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h8FgZr3zkZTdJwk+frMRF0janMMg5cGuJrEr1Nzipr4=;
	b=1mQn+0zOT7G15bKXX//FEj9uU6DuBLWomyOmQSLCxsYRVnyXGsxcjlvpnzXC3TeFlwbZ
	 JPA2gz7ppGJ78Ghaa8nh3Up0Uh0Ask1J1iFWi4xokV4r0/iStEIouo/z+klByD1k4d1W0
	 gqceaQ9KLgBIWMtY0qRjK36Jw1qmgAc8jye+u62fFrWEInkFcUuvTaLZzbNqNR98zwUj5
	 ZOPH4hJNgo3A/vJ6e1GX+Tx1WmmbLFgm88f+2LrcAPBsWz/GrvEaU30alxPFyxuQBjZgW
	 6Att9B6KlWBm8Hl+2uHMve/DBQcTRCVNPrijUmm6f3kHfWc9lFrCn63gz06jvjjSh3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFLlA8Cl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D98606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFLlA8Cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82FA1F0092B;
	Thu, 10 Dec 2026 06:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885931;
	bh=h8FgZr3zkZTdJwk+frMRF0janMMg5cGuJrEr1Nzipr4=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=oFLlA8ClTe22Y0+7pPLzTPc7WUBZpVWJU0+GGjodX25Ec0iTPvIMZa1K+Z6vh/wgd
	 qcXYXBHNhgZKn3hYyQdwbn7VZShZdGy/3RHz90/xz1J49mq9jh8jNB3d7/ciZl1YEF
	 QjOFj2RWNlYadoDmJ6D0CT7SCaKMbTQGdYi2o3XqGheN/YLwKT9sG+KX5/9j8vZ8LV
	 tlORFpDtjUbLEzNR84dzf9VVnS5WNlS8uqlKfzO3Yi5bWAo6xjYjgv98ccOa8IJJpX
	 Hgw+kVfEqrhdc2Ks4bMEIilR+ogK3DkMhczHyy1kwSA6rQKGdsqqJieD8pN5aqrGT5
	 sR8gmESTUXQxA==
Message-ID: <5283d1ea-f87c-48b6-a75f-5748141ac590@kernel.org>
Date: Thu, 10 Dec 2026 14:58:49 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: avoid false corruption report for stale file
 handles
To: Jiahao Luo <luojiahao.fs@bytedance.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/24/26 19:43, Jiahao Luo wrote:
> File handles do not pin inodes. Once an unlinked inode loses its last
> reference, F2FS may free its nid and later allocate that nid as a
> non-inode node belonging to another file.
> 
> f2fs_nfs_get_inode() currently uses f2fs_iget(), which requests an inode
> node before it can compare i_generation. If a stale handle's nid now
> identifies a non-inode node, footer validation reports an inconsistent
> node, sets SBI_NEED_FSCK, and records a filesystem error even though the
> filesystem is consistent.
> 
> Add a handle-specific iget path that reads the nid as NODE_TYPE_REGULAR.
> This preserves the generic node footer checks, but allows a valid
> non-inode node to be recognized and returned as -ESTALE without parsing
> it as an inode. Keep the existing strict inode lookup for all internal
> callers. A nid reused as another inode remains subject to the existing
> generation check in f2fs_nfs_get_inode().
> 
> Fixes: e34438c903b6 ("f2fs: fix to do sanity check with node footer and iblocks")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Jiahao Luo <luojiahao.fs@bytedance.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
