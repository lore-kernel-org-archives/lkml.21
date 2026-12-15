Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310414;
	b=RJhe1nRLz+Ee42lenUFjKjTVA/a77Xq30UX+xyDDAwRVzFODtpEshwfLZTXhJXJuEg1T
	 Q1TCMRHi4PAvAjOlxgz/3V7W/J4IRkBbniTtMdZNtRtj0FdP0xHW4/Kpxz9FKxTy163qn
	 WqMfGGvHRJDz66w+bKHAKDbvgSn6SYNLko32xf9rEfrY4h73V2BlL/yvkRX4BlUAGE/W+
	 OfcgNXbeT5sMzDJYC/ipXNYRg7VS5vstTLjXfjdFtE3dFKs/hzu4+Pupp0FTFlpeqyXUD
	 H4khnslGZNPwaEyfCLl+IXQWcBi5LBHG0DnyOSXyGP5HTUQ8/AUzE/MgAeCQMgfitwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310414;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wOgIwoRH3e3REf5WIZxVSWbcG+m7esJDCosdDoodXNs=;
	b=0OirS4xjVbqhJx3pZk7RLNbLHMzCWXatDZAZXRiM49fEI14iySmv+902dYNyJvgQ5TQA
	 Ci0pFnakbiHx7TJATVtnDvfPFkF4Z56HS8TvQmrknNC1VmQLWAnBiLev402wPkpbCqff7
	 VIJXYMnOfsMHPc9tMVNIaenq8hs/yxB/ZWmcbHIrBMIi3JhO9nj/1yYnZZVKLQ+O4n6uN
	 HJxiIzwNCcis+Y6p5Zby0ei33C16VktC0+gwTirJMwi1dG0hiAJjZlc4RwfzcOTvFxXyl
	 ZZO4h/2kt+/k+3t4vR1/RBUK3HBW7NXXUvxrxubzOJH88TfEhk1MVBY1agDrr92PiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbcNvN88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6635606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbcNvN88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E231F00936;
	Tue, 15 Dec 2026 04:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310414;
	bh=wOgIwoRH3e3REf5WIZxVSWbcG+m7esJDCosdDoodXNs=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=NbcNvN88ZxpyMFrnqDvVObQyx1ZSYfXkYOvFquCWKh2XWyOO3EOIywG7cvA4rddKF
	 b6ZyPWIUwO5mdcDalGFWcfYukzrdF/KAgaps3Q0QLRy7V2Mi5GtsQFSqX0UhwkjK8y
	 CTx5hUgNSW39rpxU2NYaq9RPa/qgwwZeV0O+J2gQQwccZSldajpbCnXfBmVYz3zxXW
	 s4PhW/7qOP79cG1MBD6/s2K3BjWPzYNZtsA7C6nJygbLo7TqEJ3pwW9bU2xI0izvsm
	 d3BxwqrzgDYEfK+LAvO62yG1Y+wmLFGibs1OfL9NsNFomaB8zEplrx3maKrT5tajaK
	 Na3UdR6z1DlDw==
Message-ID: <ad2d456e-4c83-407b-adfc-ba22b85dbeb5@kernel.org>
Date: Tue, 15 Dec 2026 12:53:31 +0800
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
Cc: chao@kernel.org
Subject: Re: [f2fs-dev] [PATCH 1/2] f2fs: fix swapped arguments in
 __get_secs_required()
To: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 12:19, Jaegeuk Kim via Linux-f2fs-devel wrote:
> get_additional_blocks_required() takes (sbi, total_node_blocks,
> total_data_blocks, total_dent_blocks, separate_dent), but
> __get_secs_required() passed &total_dent_blocks and &total_data_blocks
> in reverse order.
> 
> When active_logs != 4 (including the default active_logs=6),
> separate_dent is false, so min_free_dent_blocks stays initialized to
> CAP_BLKS_PER_SEC(sbi) and is subtracted from the caller's
> total_data_blocks instead of total_dent_blocks, underestimating the
> required free sections by up to one full section. When active_logs == 4,
> the remaining space in the dentry and data current segments is applied
> to the wrong block totals.
> 
> Pass &total_data_blocks before &total_dent_blocks to match the callee
> signature.
> 
> This patch and changelog were drafted with AI coding assistant help
> (Jetski) from bug investigation and verified by compiling fs/f2fs with
> W=1 and booting an arm64 16KB-page kernel in QEMU.
> 

Cc: stable@vger.kernel.org

> Fixes: 4a210a5be279 ("f2fs: improve check for enough free sections")
> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
