Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780005;
	b=OLbCKpnYLDYG9Cg3v09aGfLw/xgqmC5CVhdRlM1HwbYyD4/5FnAVm95KTEzK+dgJuKdx
	 yZhVlElvj55m2oNp/FCxR7D7//bYLn8sudou/kiMn4eK49vIUEBERwp6jQuTstrWFAbk9
	 HSETOmwMd6niInsb4RdaufEMazSwUqVBAAn4aQuT7j3acIpg6wrA9N0NyZAQaS7DQUfUJ
	 KGqL+QpIpWpM1MMShoVjT69etOmv+999aqyQoLbWH+cuHQMUA9L78usCAdxRJaQFMoEqE
	 eiLpLxrQm0c4jmuvUw5iniQ5sQswTdwVKP8HbSfqdSHiyqv+DbQyUCzxgqZu6E7rrrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5K5va2GU84oYXltiWDuo4Al7/KhV1xoGC9j9PdkZOFY=;
	b=xMa73BBjZTMI2lttJlMMUlSIf9T35F2x2f4VUkUfMvunCNbRB7qp6lIIaMteBi4neOOF
	 J1ETOS1OTzVcwAB9H96nUAvPOjLxqbDmUxEAd63ERJIZWldgA6dBbV5Dt/HtBrdmqFxsU
	 IwVoNXb+Ebh0P9l9K2Vh9JyYzv5Ce9dT4TVTD9i8O1Yz8W6SWhG8zPbuDch2kW2huta4f
	 j31zz7dZcdlp9C0mX9T9aCw3CLVS6luNV8GoefHtHs0STtKaZG8f/AHnkWdmlIFaWVIuc
	 /Sr1DWWXbuoajsqOIEV0N/t5Q7AGeCNavhiylEHr1Em7Rs3yQJYXWfaAw+/ISN3VQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jShO4I+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31B8606A31A;
	Sun, 20 Dec 2026 15:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jShO4I+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790071F000DB;
	Sun, 20 Dec 2026 15:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780005;
	bh=5K5va2GU84oYXltiWDuo4Al7/KhV1xoGC9j9PdkZOFY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jShO4I+T2NvFMhFY1os1mGtgKnXqGfN8yEQTJ61I3otMCZMFkupsqSY7+/b5oGumo
	 TEZhtCC2zO8btYJ5DnJCz8E1W9FQNI+4rNsYJN6J3nvkxCPsTIdLE1AUoJZRSqJiie
	 hHPoax53cf4ub4ODtCuRFor382IHnbl2s59ACpNf9ePmukvwPdLTqYqr1dUtPLnyHr
	 y4fMbHfiKvY3pWWkegFCoqax50UgbaxSksmzteghE0NcE0XzgQwyh5h51HbP0A5C+R
	 n3gay+YWKmU+O+qOnRePqyjcRVv9J5g7L7pZsyH5+OURAbobt6xrKIfrz4FlukqroR
	 swUypav3pT2Pg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC543AA93BF;
	Sun, 20 Dec 2026 15:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ipv4: protect skb->dev access in ip_mc_output()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778000425.2825810.7139788953355196731.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:20:04 +0000
References: <179747892670.67561.5549392180937640002@mediatek.com>
In-Reply-To: <179747892670.67561.5549392180937640002@mediatek.com>
To: Qian Hu <qian.hu@mediatek.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 srv_heupstream@mediatek.com, chuanbing.xiang@mediatek.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 11:42:06 +0800 you wrote:
> In ip_mc_output(), skb->dev is assigned directly from rt->dst.dev without
> holding an RCU read lock. During concurrent device unregistration, the
> route's device pointer can be replaced with blackhole_netdev and its
> reference to the old net_device dropped while ip_mc_output() is still
> using skb->dev.
> 
> In the multicast and broadcast loopback paths, ip_mc_finish_output()
> replaces the cloned skb's dst with a loopback route while keeping the
> original skb->dev, and passes the skb to dev_loopback_xmit() -> netif_rx().
> With RPS enabled, get_rps_cpu() then accesses dev->_rx on the stale or
> freed net_device, leading to a kernel panic.
> 
> [...]

Here is the summary with links:
  - [net,v2] ipv4: protect skb->dev access in ip_mc_output()
    https://git.kernel.org/netdev/net/c/806a860d1e7a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


