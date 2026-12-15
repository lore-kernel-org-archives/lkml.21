Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303606;
	b=PLuaUy9uf8dzagLt7fDqVmvACt3btiv+DdiCR28YJgqtIyS8B1rcIparcEFnVpxJe8rw
	 xyFfzgNFmA+d5MVN4UnMmYkp0sqiBbVv0jpQg9gybenVMdcp4DvH42w2+dMtu+jwuFARq
	 S9jmeimxBaaVwt43s0nBuqTiB4xbmB2yENbbUw3OCv57fY7E5h8FAOlchntR5pvSc5Rv1
	 bg5hzTKLNarqB8PPQ8N9T83I+1z069+hJfoXIBVOxj0e0SAGWDoPlOoXleBB12gFYwIfw
	 diFDh3VxF81i7wboc674ObTB5KNRzGr5F0Jb8yDC6Xhhs8TGLzltgkvX+vZjXVG5DBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8+r8SdFixeXUU00NEx5N+CFeAEUVlr4VViqZpJZloSM=;
	b=w4DiyyazJSo12sy+R0uOBzNIxb10Oi0ujqmd3xLL6dZ54xNiOTIN7DeRpvaSRIs/6JA0
	 DMH7XlEsrdqEG+0RBWXQRKPR0C/sLbc4M+RNCrbxOlhYfzKbrf4feqbmaekkaTurHFeQ4
	 CcqTmLQi6j5PARAKttyOpt3IPoojfB7jyfwD0i1djdxBwz0STP2R6qFVWi4DH5sTgCmHY
	 2x6V14T4rjx44NvcD0pL56Hwu4qGP+RXhtkdAVAfjRO4MWHqFOIMA4NvW5n8k00Wge+9Q
	 yT4sgCqn/3krck6Ya2GOHllWJD4QwsNLOI1HP67N0JULsXu9D4ZRNgcfKrhBzxwd6ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8hEYJXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D171F606A31F;
	Tue, 15 Dec 2026 03:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8hEYJXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6358D1F00936;
	Tue, 15 Dec 2026 03:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303606;
	bh=8+r8SdFixeXUU00NEx5N+CFeAEUVlr4VViqZpJZloSM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j8hEYJXwCuVac8yUKL0u2pZwBnFR4POo/3PqzbmkHQVn1r4gNtnC1KGXWRbwM7SVD
	 Cypvz5OgcgtY/ZHt7Ry2jGQFHDGTMNT56koExmwPw0F0l89eevDCHIVHwopB3MmkJN
	 1MKZa+CoDhht/juimywInIuzYqsBnWhZSEx8InygE3RkdgXspUrPKNvz50VBDUXCCy
	 w6eBzl2HmKQ6MEba17uF80BFchNeaUZ+AsM0rxkLR3EePAZAGwd67BkVjJJ6lVXhu0
	 FwOKpTiHVUXIKUfs12NtZrAoFSutPvLUq/9Swr8csock5cjyVUb+W48zIs98C9bWf4
	 hrKPP4/J2KzYA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BB13805CDB;
	Tue, 15 Dec 2026 03:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: dsa: lan9645x: add port statistics
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730360490.3819725.4145613117681542899.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 03:00:04 +0000
References: <20261208-lan9645x-add-port-stats-v1-1-5986379a9777@microchip.com>
In-Reply-To: 
 <20261208-lan9645x-add-port-stats-v1-1-5986379a9777@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: UNGLinuxDriver@microchip.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 8 Dec 2026 15:21:17 +0100 you wrote:
> Add support for the port counters. The chip counters are 32 bit wide,
> so the driver keeps a 64 bit software copy of each counter, and a
> delayed work reads the counters of all used ports every 3 seconds to
> catch the wraps. The fastest wrapping counters are the octet counters,
> which wrap in 13.7 seconds at 2.5 Gbps.
> 
> The counters are reported through the standard ethtool MAC, PHY, MAC
> control, pause and RMON statistics and through get_stats64. Counters
> that have no standard place, such as the drop and per priority
> counters, are reported through ethtool -S.
> 
> [...]

Here is the summary with links:
  - [net-next] net: dsa: lan9645x: add port statistics
    https://git.kernel.org/netdev/net-next/c/7a02f53f22e1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


