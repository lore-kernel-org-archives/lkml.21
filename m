Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055028;
	b=ucjDWLidrVPhgTCQSYvslD5Ky1CvCnCoIVSgohvXvrGp6y0GqqAy2TofbHA7FEbyqpUX
	 A6ATyRbqor7BvYVEISYgG2Lc8yYNdqvubEBtFbu6wsuQYRCMVTndtHqndvtUEX5HPnwIe
	 XQOGzis2TmuiNFcNot3Rk57Uigmv7rqMNMPeuLUIVIiKAFuM46UHf/MAWZoAjgYZY1cOm
	 LQWMgeu442wgXhw4bazIoJntUUbZkST4YXdG00uATzaRFpoQo7oLrHo0jVynnxPCDzSNU
	 X+ssSHbAw2UKcoSo8+K+xeAn6v/R9/4ARY4hWwZOgC+bfIn8vEdywSJdmN5FlpvwVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055028;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2jZpbuY0pwNJYd3ifwLO0yajXSt1i/KinadI2VD9g1c=;
	b=kgzdMknWSp/FD+K+vRRi6EpNJiqm21xLIW2uw5ygFkOf4P3XzBZjSICeWcM/2DP9i4Sh
	 CpdE9OjvgEUIn/QO7SApKXD/+uvGhgcElAnE7yC7JymAUGJl7N2HDrUaCmqVnY5UxtQXr
	 8suwIxPNwIjCiMZ7fZZ6X/++hiUqdjX8lmVo8apVpLQx8/JRsVAtSjHG0UgjU8HaiG0DB
	 cDFkf2QGITA0hFRXg41wlW9zz4S54lK4Aq0q6dtM2+wWMoaTjPy8a3QtkeuGsYzW0TWew
	 E7rpcMijc0/K/IeIZdkCKMzkhmGg24K7lbMZvaderXsWJ8dmeqQe/u+y5APIj4mEN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX3wOsXj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF83606A334;
	Mon, 30 Nov 2026 16:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX3wOsXj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024A11F00899;
	Mon, 30 Nov 2026 16:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055028;
	bh=2jZpbuY0pwNJYd3ifwLO0yajXSt1i/KinadI2VD9g1c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RX3wOsXjHT8bddtLLaNiykRNqBlulqLpAVDZO5q8OCkjJqoU8TkmwsgN1oGzN/+KX
	 RH8OzKJh/XYB2Fhwm+q3wYM34+KjCy+BiJCaZi83bS6og1n225jcFe2DCCUyQJS0v1
	 VZulO4tn6qhPpCDnnIl2LrvMPJnpKrLCWfiTWZBGDm+L88U9HsY7ashjh/Hbta2MTW
	 k0RZ+XeOSZdYxX5TpMKBKXHyCiFe8yy2gFfujkUlpYMQgf2tC1karaXrwn0yWH2I65
	 AqJVGoH/zVzn4r22mwDRtGavv5PUXmWRNBSL7qIcXHq3F77pyBTYEazAvjztrs/LHz
	 TvOCrVLpJtP4A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB87239E4DAB;
	Mon, 30 Nov 2026 16:10:27 +0000 (UTC)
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
Subject: Re: [PATCH net-next v5] ip6_gre: fix changelink conflict checks for
 L2
 tunnels
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605502649.3403811.5419579055586948978.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:26 +0000
References: 
 <179535496489.1244648.10031965997557933761.ip6gre-v5@cmss.chinamobile.com>
In-Reply-To: 
 <179535496489.1244648.10031965997557933761.ip6gre-v5@cmss.chinamobile.com>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-kernel@vger.kernel.org, kuniyu@google.com,
 xeb@mail.ru, yana06070@163.com, netdev-bot+sashiko@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 21:42:44 +0800 you wrote:
> ip6gre_changelink_common() calls ip6gre_tunnel_locate(), which only
> looks for ARPHRD_IP6GRE devices. The same helper also handles ip6gretap
> and ip6erspan devices.
> 
> An L2 tunnel can therefore change its parameters to match another L2
> tunnel, and incoming packets can be delivered to the wrong interface.
> An L3 tunnel with matching parameters can also make a valid L2 update
> fail with EEXIST.
> 
> [...]

Here is the summary with links:
  - [net-next,v5] ip6_gre: fix changelink conflict checks for L2 tunnels
    https://git.kernel.org/netdev/net-next/c/e9ae02085757

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


