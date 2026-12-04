Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360421;
	b=TdOWeeJqIDLVihDYYge99bGsP8273qCck+bxOngwrRYrjxIgGd7HenKo0FZfhfu1yg7R
	 EWv4FQmEDu59lSD4Uw6nkyyPgx6Xhlt+4tBGbDH7Xs6pBMJFKGJXkSOmRUHZkBOEPU00r
	 3OELvltxf+pn13CXFHev6/wubGo8A9k0FHslz73131PaujjcpRU2RjtD1Db6mT784+yWB
	 TD7n6Y3C2daMNyMWSCiRhu945LC7NW1lW333DPoXM5idjMKFSqBFOKNZWfTytsHVvUIWQ
	 tmP8Q6btByNSbh6PWT7sCHFVis3H3x89FPKJ9b41mcUxOfqZTYozyrzgwNcHLOwdbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360421;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Tjco7MciXZ7SZmaYTiqJl9WmolAV/xo3on4H6P9LVkA=;
	b=eVR28LQ8qgXAPvPiPsVnUPx3eEqMQ11lifaT0PbwXmXrtiChwuBDR+bAuk3x1XOSfAku
	 UcJaCUzfdQpwIrP9qb+98qaeq4jKLP9sLlmfUpPEwzThjuqf1hBzJZx0+nUGflWq+LSl8
	 Bo6nYxSo4h8EXNNSG4edzGz+P/2t9WqhqNA/P9/3qRqxp9L31dG7ESIkqbRXH7OQcfD/d
	 IcO3WZd25/G5Gv/fPAPGELacCrAxIcENdLzTf6Hs8tJ8+6inTJBkLc90ECEAqLHVzDxAz
	 Eji+GJgvdoOxEqR1CeYGEumhFidVi5/ZIoaW26cwvLK27oh+BVdrc96GgTs8xTwLDtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1sODNCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE355606A6AF;
	Fri,  4 Dec 2026 05:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1sODNCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A424F1F00937;
	Fri,  4 Dec 2026 05:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360421;
	bh=Tjco7MciXZ7SZmaYTiqJl9WmolAV/xo3on4H6P9LVkA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=d1sODNCqBhFBSE8sucBQaTT1FNYmsUG303G3sy23CXlXZFc6F90sDz2/ScHRXgSan
	 jwQ6cq6PfDblJQLk9Xep8xO5Po7jlUHspHz6WxdgnWASquY/+/LR5wvTKDKvPc5p5y
	 It/TrH4YYCxtgBPridIcuLmDdD8SKIsF4carWHnHgYl7A5wksUrHSLNEZ7d6vJPHKj
	 TTwHWCWYLitFNR7uwkAD3CFwe9R1K6umI7fGSncj24Iu2dhsoNV5u03TJgdZZYMCJ0
	 o4wdJ0rdIw2lMiNf63nHXTk4oLctL01b2o9kS5CXu2xPpEaq9y6do1eRshXXEJ/wPL
	 HmjYDga1BmWrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C0D3924A7A;
	Fri,  4 Dec 2026 05:00:21 +0000 (UTC)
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
Subject: Re: [PATCH] net: page_pool: Drop fast and slow from the params
 kernel-doc
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:20 +0000
References: <20261125184640.2407270-1-takano32@gmail.com>
In-Reply-To: <20261125184640.2407270-1-takano32@gmail.com>
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: hawk@kernel.org, ilias.apalodimas@linaro.org, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 18:46:40 +0000 you wrote:
> struct page_pool_params groups its members with struct_group_tagged(),
> so fast and slow are group names, not members.  kernel-doc does not
> expand the group, and reports both as excess:
> 
>   Warning: include/net/page_pool/types.h:105 Excess struct member 'fast'
>   description in 'page_pool_params' (did you mean one of: 'flags',
>   'offset')
>   Warning: include/net/page_pool/types.h:105 Excess struct member 'slow'
>   description in 'page_pool_params'
> 
> [...]

Here is the summary with links:
  - net: page_pool: Drop fast and slow from the params kernel-doc
    https://git.kernel.org/netdev/net-next/c/e35fcde45de3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


