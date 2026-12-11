Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973637;
	b=1mJwPFEXtxgVwC1GLpg4X+KoPq17NcqjincN1YL5CJBmzopEYxtwRAQpzT60G+GJueJu
	 5nwT4Y7nhq03b6pzU73jKiiiJohHa431sON7z5b0CFstQ2vdWdMyPTkUlpufLgL+M5VIK
	 lvNO5qy0W5CPlSX+dw1kJg1q22Wggcb+aUN0jMtll7S2Kd/49ttDFGgcI0sfMKSnwuLl2
	 Us8yr7Xv02LLpnZKOlM5uSfmGpRuWeT8rrdOIRtnAxQs5ezuj0c+dZkTgvGKUexxf/J6r
	 PiRe4Uh4jviFer1b0cTP+NuynK99ovJb3rvAxyM2Ach33wadJhRnz15bx6VMataABaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973637;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=;
	b=Wg1oB5ICz5DTEW9CmIBfUVmVtY3VFpo/pLOi+7Cb64yymG50yK1mEIo5eX/IR5eguZF3
	 s97CGtb7qh6rlhO+gNmnfoaO6FrjqgHgYLkdKDSdQYeFervw+wk2eZZg9i0S5X///JuKh
	 d5CeI4m41IYlUb66Eduozr1rSc8/6MulXo7Ks9GL1Prl6maqCoL/cb5nBhBk5WPSQf7Aq
	 elRjM8Tn5+Srz/nhTEK4dBCdsopo8LKcGErygvy60HjViI7YvaVsaz7Rborp8lA28//Ib
	 l601voqBGxdbK3qfePDdGPnMFZFjoYYPr3e0gBYZrYEqN2UIEjcMoomgCFmYUXOWXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1uRnOiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E4B606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1uRnOiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E044C1F0093B;
	Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973636;
	bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q1uRnOiPDc1jswagrKdTgaowTmIsbChBHIYNeaMu1D4/xgs0A2xjLoYSsWppi4VSj
	 6kE/8UUSVPio/SlqiyiAfiHDuxC16/wyxr4FKeAVt337Pg0fBpKqvUEFk3Fq7gtaZa
	 xVVHzp/UybYneJlY+aahiXvvW1MjqFJNn6EZs4Z6QHoro5T7NwnMXr4mtwnP3OAHTo
	 2g4T+/PKNyNQifnNtQNUStI1TSMSr2t/0jZzd5Hbx3oNZn4KI36uBPnS7+o7BKg6hG
	 FitQWG88QF+RNa2pNBP2fbwKCbCF1M0AcyOIoc5EAZVgi6MZLxQC//csaQIqJ7c+DM
	 K+H6suD+hNVcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BB8380044D;
	Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: let memory-failure remove poisoned
 page-cache folios
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363539.4142832.15933189603361923739.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:35 +0000
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
To: Kurt Lin <lylin1023@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linmiaohe@huawei.com,
 linux-kernel@vger.kernel.org, nao.horiguchi@gmail.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org,
 akpm@linux-foundation.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 02 Dec 2026 01:15:45 +0800 you wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: let memory-failure remove poisoned page-cache folios
    https://git.kernel.org/jaegeuk/f2fs/c/108bb79359fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


