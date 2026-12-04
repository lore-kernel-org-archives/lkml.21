Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360426;
	b=vNnNFMC+4fFJACC6us50pZHfJydpSz8kx3QzArmqef6bwuOZb9vBGtb+ELKQxmNip9dT
	 vLC6ybKbhhNNsbrbEcvSX9UHi059GFvB6ofQFloDuecukmdswLxgYIbPerk+Fhjw2bvAR
	 oI1Ng1rk2/8QdnmjuE4cvLj0ZfSYrlxTyzuAHlL6s/pWnBb1hW7csQIXC9kIMJ9IsXZn4
	 D8JAEyyfvy0IM2Bky/tedb6Ktpo53TNXDmYnzx8PJ+H+20c2WLGtDK+eCWzJ4Sw1+el28
	 mZ0eUUwkmAlUvNeSQYbMIvtN9yf8rlN7jvUrr+GeMObdnXCsrdLFp8/WmXV27yRj/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360426;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6fMNZJRtKTg93iBWzIJ7BfiPntRd6MZE3iNBzl2fQts=;
	b=VGLe0cqn1LIEP2b7h61V2kCHS11TUvvUsr6fZgwnnr2OTLCf/GqXnMXQk46SZVzjCuRQ
	 hbZAGsHudSRSaTwxe4jyTZxd0xJZsQEGmXL8B6ML7BuEXQNddKeSnsn5fFbX6rFLO25od
	 0R0L99P5rgmWgoGWti7LcRKEZmkQGArZ0hzYxoBHPOCjkKwrc7/GQ2YPcBnEAhQRhuq27
	 uhLDgiPqNNVS3EbYFjtpgNyR/YtgSwCeYgGMnlAHbLgyItz9t3+TlT9smj5Sqxfu98/FW
	 ddLkmj6aX8Ad98ueetzBq4kzUiIxmze63jFUVLHiTEyGZNOykRMw1zvd7Vh/lvBc7sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmb+OPtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43B3606A69E;
	Fri,  4 Dec 2026 05:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmb+OPtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294AF1F00A11;
	Fri,  4 Dec 2026 05:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360426;
	bh=6fMNZJRtKTg93iBWzIJ7BfiPntRd6MZE3iNBzl2fQts=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rmb+OPtPQ8dnMNcgyXBvCJjKryUYTwrRPo54eEFYzaYw1xck3T/lJle/gHVcoyg2U
	 2Rj5wizdd2Vpc24Ti+rIe3HJERcsodki+1NCNaXAdb1vkQtiZgRshCz4kflxb/1bzc
	 LQL+5/eIh+xEKwxZibkE8FvccLxmiou4Zov5ibCwi1IKK0CEtiGZ2X+cHzISlFBljs
	 Rbm5+jnEl6QHTUt2+R8hV+UzPrgONyebpK7GuIopI3YKt0Wr7MbpV+wCCkvhO3kEES
	 dclJn65Bw149HpmfA95zTnvlurG+ZMeB2q1xhObaInbh2XpRtLMnJA4NYni9JW8rHA
	 at77kjb6270cg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4F3924A7A;
	Fri,  4 Dec 2026 05:00:26 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] lib: objagg: Fix stats imbalance on
 hinted-parent
 error path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042464.834438.17738191030813731972.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:24 +0000
References: <20261127071449.551-1-tongzhiwei@cmss.chinamobile.com>
In-Reply-To: <20261127071449.551-1-tongzhiwei@cmss.chinamobile.com>
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
Cc: jiri@resnulli.us, akpm@linux-foundation.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, jiri@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 15:14:45 +0800 you wrote:
> This issue was discovered by an AI code review agent during static
> inspection of the hinted-parent error path.  It has not been
> triggered or observed at runtime; the analysis was confirmed by
> inspecting the code, pairing __objagg_obj_get() with
> __objagg_obj_put() on the success path.  The fix has not been
> runtime-tested.  Its only build validation is the automated netdev
> build tests run on the v1 submission (identical diff), which passed
> with no new warnings.  The fix and this commit message were
> prepared by the same LLM agent and reviewed by the human submitter.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] lib: objagg: Fix stats imbalance on hinted-parent error path
    https://git.kernel.org/netdev/net-next/c/9f21f1f7c311

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


