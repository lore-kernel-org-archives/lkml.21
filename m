Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397209;
	b=n9+WGRwIY5S41jbKgEU4QAUK5ZGLDPyWLz6EWpga8YJSG+UYyLzxvobLOLIBfYnLcp3n
	 auK1szKmQWIT0bEEg2jI3+bqKWu0VFi5m6f16yGhC4MgrnAMtQY4hD8ZHBVUfQL090g1F
	 PJ/aF90XyHJ4MnxH2rpacgiEfla9ckyZRjYMoD+Phjdra+JliQpCthPkm9OgwOyS0NW39
	 B4ThFbZtJs1A9At6WUw8KrvAFiAIdE/MaEgXw4TkfuDvEHZ7hoVYrwAUIRPi3uenJifgg
	 Hi7+aN6FWkrnNQzkVnOqSpfagOshm1AmUDDTwBjyV2oaW/e/RlUTUTnxwj+AS+MwBsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=N23gFzS5teG1SecLikPgSHBqzgEhhVXZnEvEYX6CHm8=;
	b=CsuWF/3yvBXNmnw68EzPicOYXfpsrRV86SLtPBumCLYuHKFX4cvvV6WO8E8ScV9QYdA1
	 dlmEXbO6FqbQJMuOZ0/m2aH8kempm8SmF1ZcH72FZ1nCAyI3oS3OZ8fO2oldRQz5sjJW2
	 0GX+U0gE3lgrueU7IliazwaaoE5SVeS9JsbU/h8k7trp0LsHgvk5zbYLQuFuvrlJQ1bEI
	 d+Y/4bqIzjm6VUHt5RkMntIhysIUiqIFLyvAOpYcOBVLms5xq3QUk/1WKuCHm6v6tiYzb
	 ytt1QD3jUbjQuOCeJiLfsV8bh/zCzn2rE+1I03RVtDvcgh8qNrievdoq/2B5+oqO66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtQ1soTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCC7606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtQ1soTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B661F00936;
	Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397209;
	bh=N23gFzS5teG1SecLikPgSHBqzgEhhVXZnEvEYX6CHm8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LtQ1soTyyHZE/qRQqR9UXoNvTNCAPZ1a7AEuluDySy9rbHHFEUNjwmJSLbcgSR3uP
	 1hzENM4BO3RsuAZWfWYjKEl/+xVUKWFpcQ7mt8r0winfQRjtIuMHNzdxe0PE6YV97p
	 MOFZ6HIpSSYxSRylVvh8tPoiY3gfM8kqY4uqqkfmkgpdU3QlFA9Y7tlC7fpcFzxioF
	 TVFmqXazLBWxCPV5Yjw1mvLmgRPtTXNT4zxi7wOGuOpC3+uqYR5E2AwrlSfxzGldCi
	 6w8v2G0KDyydRV5pPO8q1hI+iP0v26Yh5j6wPSNsiiPlH7asRUQBB4yLxDeQkgYpAb
	 LtwZ+m40KctPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA0C392ED48;
	Wed, 16 Dec 2026 05:00:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: cache: use refcount_t for
 f2fs_cached_block.refcount
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179739720764.867303.2568616211019270488.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 05:00:07 +0000
References: <20261216025121.2720621-2-chao@kernel.org>
In-Reply-To: <20261216025121.2720621-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, lkp@intel.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 16 Dec 2026 02:51:22 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Kernel test robot reports a coccinelle warning:
> 
>   fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test variation before object free at line 148.
> 
> Convert f2fs_cached_block->refcount from atomic_t to refcount_t and
> initialize the radix tree reference with refcount_set(&e->refcount, 1)
> upon insertion in f2fs_insert_cache(), so that refcount_inc()/
> refcount_add()/refcount_dec()/refcount_dec_and_test()/
> refcount_sub_and_test() can be used for reference counting and
> saturation protection.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: cache: use refcount_t for f2fs_cached_block.refcount
    https://git.kernel.org/jaegeuk/f2fs/c/0d74b4b56758

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


