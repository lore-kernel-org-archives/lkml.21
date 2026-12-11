Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028810;
	b=YH3Loc0P+FuhUDfJf4syB6uHPtM0Cgmz3ZM4Z6bu0qun9Ke/z35iHEugFE9zAKkjMP/v
	 sFlbv4I00PPIV8gwS1plzhxD2bd5em2Z7F8vnqNlzQZM2xL5N3t+a5fPJetZjDUpqkV0S
	 IojYpVufIx8mrN7rEeyFsv0eGe2C93BVw584Xy+tcLI2Cx9z91lS1Odzz4GtUu8sXvpDC
	 NDsgP1FnIASitY+eKRNDuI2TmYUCX9WlB5PPrWmoyc8jokHlD/IWRsEzb4cIRCIzWO5Gw
	 dQQHLi7ZxLqxZN3F7ELwxPiEuaxolF9qPFRqdpK/h6eFbBufQ6E9ecc6b4vJUUGc7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LyPLqPgqN/gLpXjCl8Eq3dOJZ41icrwPgKz0Gj5jhhw=;
	b=W1T4rn+gETZjxBO9CVLV1OAlYO2fVJxjAGkFoT1Rp6VyDjxQK5JjeBQitFseipCFugX6
	 sYrKQrF6x2I5kldmqAOyrcmnO7rf5AtFxETnC/4balETepZpBPcQu+BK3M4bL14draaeY
	 iPrq7lJiUOyI55khSa82i5C9TkhZ5ugjdS7ZOodE25MkJkW6sCVpKusteqmi/FW2CKsZf
	 Apoqee2MmfCIo0YPtSqg9OwKVEoxIW6uSUbClCrhaQBl47BxsG/3+kyeNzZ6CgjreyqaE
	 8iOxJnGCoLldW1zeDrhjYULzY7BNkcQzIbzGbJp4Uopor8t6yyeaN1y3SSIONdMUnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fubx0xmL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FCF606A32D;
	Fri, 11 Dec 2026 22:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fubx0xmL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E7F1F01563;
	Fri, 11 Dec 2026 22:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028810;
	bh=LyPLqPgqN/gLpXjCl8Eq3dOJZ41icrwPgKz0Gj5jhhw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Fubx0xmLVV7jKnI88eN0zr57oc/DFjKt16qN9DH80QWMdiEDFKfTFdV1uL3bMADAU
	 0J71OQoNFAAq/ZAm3fnxydBowMSNMikvDQC8/GjZRSxR3o1/Czn0EG6qwfUMoi+zlN
	 /VGQ2EUYdKzZACfsYiytsFfxLA4umi170fAr41ugnLmLKRELGNQNA1/zLb2u+3krFz
	 NXFj0GSr+++ll6UbBmRPfRfaad20fgf/12c3nAEs1jmb26HzPjZf9zkzYGqxULfp9S
	 tvpnEX2LxQsrORsgasiHoLtnD3nwaoFWnTp/EtqkwDbRJZFwAANv43a/zhnx2Cj39i
	 3CbCNR328JjiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAA23808236;
	Fri, 11 Dec 2026 22:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] ipv6: keep fib6 node serials from going
 backwards
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702880864.989612.4954324217932139737.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:08 +0000
References: <cover.1796737684.git.ralf@mandelbit.com>
In-Reply-To: <cover.1796737684.git.ralf@mandelbit.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 16:53:36 +0100 you wrote:
> Hi,
> 
> Two writers can give a fib6 node a serial older than the one it had,
> or one that fib6_new_sernum never allocates: ip6_link_failure writes -1
> into the node of a default route, and fib6_flush_trees allocates its
> serial before walking the tables, so it can overwrite a newer serial
> stamped by a concurrent route change.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ipv6: stamp the default route node with a fresh serial on link failure
    https://git.kernel.org/netdev/net-next/c/84c2377be889
  - [net-next,v2,2/2] ipv6: allocate the flush serial under each table's lock
    https://git.kernel.org/netdev/net-next/c/c1e75c1847f8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


