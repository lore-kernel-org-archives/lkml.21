Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179213;
	b=yhxwUvncGXmK0lbKnYckB/Ab0pZg305Gb+anXI/tSNOy+Sa/GUUdzuMn23H9V2mv3AQQ
	 2r3O5X2MQmNxA8l2OdQhauZkr+NcStPOEZCTUxHREaRnfSrDT8AzhK+iTJXMn8cfdQuUK
	 mcRE9GpmC7bBh7eVIx+3u5c/SpQMeMarvUj+qDAxbYWf8IpFT23izAWknsYwcg8dR4NqN
	 zy9VbG2OqdKBWKkdqKWOl+fMiah0OdmuFHrm2Nv370szsgBMZa+hww+rT9CUiCWe5b6nf
	 qQrEK4PrJS/atKMowP244h9ps6XKvGn0js0Dfoy4k3XVmDRjFCpMytgcr2D4vAXrGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Sqf0Kfn+g3qDIjn3llkYcLmZHhU5g5qjwGLRwu0GfNA=;
	b=eECyGRhdL4nZr/nD+IHPsyMJX0sol9TinGdLiXKXVg+Hog6XGy36Z4MAOC37n3Err8oG
	 4/qnNHxjnNY1kRfVaQ3aPXvxXVWo1BgRwrz2kHVciUbZdXujz2p/miZmbuwtdePa5cb1p
	 58PTgxY2FI6tCVRlejm8GWovhr6homsB+C1by5EL9GVew4R+6ygIBEOOAsblnOY6CwvTw
	 nT5GmaQfb0Idzyy5/+mNOb6TWoKRDGE6ifKWcgs3EIiLs2pLCQd8IqOdeX+nZ60wflfmn
	 tdaw51pFTkEwzmXHHuk02GmphxU1XKIG7oNpU566AtZPO8Vjp/60t1u2kCTFQ/Uprug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvrIMqrR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D72D606B7CC;
	Wed,  2 Dec 2026 02:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvrIMqrR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B70B1F031EB;
	Wed,  2 Dec 2026 02:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179213;
	bh=Sqf0Kfn+g3qDIjn3llkYcLmZHhU5g5qjwGLRwu0GfNA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OvrIMqrRTaqqabEad2IXBTxaRcSI9/bVI2nXqtijgoM364vpHZ/G0L3gYeDPHC3z2
	 6Xp19lO2FdHVNPS7NxJ09k8eTRptzBX+ltyT3/WXuxuf9cE3AF7NcN+872uR33Rv8u
	 SM4kKx6vkhtUNFMXMI3dX1YcrO6PywLKLKM7gx6pi95KBB5PFVD+mLnTe9Ui32iVCs
	 +rpFeCzZGfpml4wDVPuqPao/LWpPqhb2KG4Za6HtQTnjBtDr9AXxsX3uAoc7C8TYWL
	 4diwQyiDCJWruRAhgh8ihgLIQY0rOgIXwJepnlASa0kjRmKH8qacaAw6+2ZBYmzxFd
	 uXG0L9f7oa4qg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3472A380821E;
	Wed,  2 Dec 2026 02:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net v3] tipc: free the tunnel packets when failover
 tunnelling
 stops early
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921174.1132066.11488497911544105764.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:11 +0000
References: <20261125155411.66090-1-astellman@stellman-greene.com>
In-Reply-To: <20261125155411.66090-1-astellman@stellman-greene.com>
To: Andrew Stellman <astellman@stellman-greene.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tuong.t.lien@dektech.com.au, ying.xue@windriver.com, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 10:54:11 -0500 you wrote:
> tipc_link_tnl_prepare() returns from the middle of its tunnelling loop
> when a packet does not fit the tunnel link MTU and the peer lacks
> TIPC_TUNNEL_ENHANCED, when fragmenting such a packet fails, and when a
> tunnel packet cannot be allocated. The tunnel packets already built on
> the local tnlq are leaked, and for FAILOVER_MSG the receive side
> hand-over at the end of the function (drop_point, failover_reasm_skb,
> deferdq) is skipped.
> 
> [...]

Here is the summary with links:
  - [net,v3] tipc: free the tunnel packets when failover tunnelling stops early
    https://git.kernel.org/netdev/net/c/1ad5ef488d42

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


