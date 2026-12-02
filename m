Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232006;
	b=qgBgNHDDbGgl0fLs8G5riiSNJNhAYFEr2ZeKToLpIMyDYO7HH3Xy7mAjhPSnan9Jn2kT
	 12nehYFiIA0yUA028beOa4p+ujFuTXCTGsARmDXGqK6qlmnzOkQ5PlpTupQkJUXeKCzbe
	 JM4U1SHvSuyb21kK2Cjl0ux4lBy65Nydr2loqWQLC371nzNEh+8xcY6I9RHzD3kp5H0vm
	 mZetQUWw0Ey+qysOy3gram4/xgEwxkxvg6OpPizBYGOwz4zUiYpCplQyL8Oej4ZQZ0mar
	 evmyyjF6SHkF/Hq0GesGD3XyCjajVxp5fCHjnBKavK/WWjl9xki1qCgDM/0BTJr5JiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=69LFpNee7HFkwbbUnO9NUgiXokuyPYoGB+Zkvwuxc0E=;
	b=Y8zBkTFlbAKf2ETpGauIFRIFyKoV5VymZPyUCbqimgHHsAqNEE7FVK9DmWE8cu1hD3xq
	 cc2fdEuJhO0ztqJ9ZlJYKZyZzcVVOCKOBNW2ZEcIGs3atbNHemXQtLeEzYzjUcroZcoqG
	 rJ8vQ8Ok2U2FfmMVkULBBY3kR/W/gKB9nZNqdMPup/iBaOnS4sCfN2bpGQ6P2BsWxvA13
	 Hk1a7aMztfVtdx1alqNaNBhkRxe3yIbNn7ndErfvAsKT1g7MYZDZjti+S0+7UeWdUiPNi
	 zt+gnjItg+27QRJIcb4w6jGTst9qFXHHHaKHpo7YxIMzEg4nN+Ufw1s0OtIQW+wktfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2a6BPTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1871606A322;
	Wed,  2 Dec 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2a6BPTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD5B1F00893;
	Wed,  2 Dec 2026 17:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232006;
	bh=69LFpNee7HFkwbbUnO9NUgiXokuyPYoGB+Zkvwuxc0E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=D2a6BPTVeF0D98wuHSlbSAtFPI+0AhN9cCHzYdxZNyM7QzD1by6Zoc6/SNOpOppFg
	 jEICiOXMVtFctQ9Twi2N0xPxINqoV6WiWUiujcOwu1lW1xlwpmv/7SZCNFd16AXkiw
	 CfsjAtLMx85VcDogGU5nomATckiiWUCi9eyrgxD1u+HoLMpVkxRR9aE8fZ8si2cqe8
	 IhTFTUY1lfwbBjwy2M9knyU2M/TeUOIMuw7Lo9RIOGQH2v0rMBjeie38omvarUqYtl
	 DdpQCGLjfg9VOIwueBVLPbqPuJdKQQWpwgenxI50DJR1dkzuQmAUNXMTTbKOFtPp12
	 OdkczFk8K2NuQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3490A3808236;
	Wed,  2 Dec 2026 17:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] l2tp: require CAP_NET_ADMIN to join the l2tp
 multicast group
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179623200500.2078502.14897814888595940295.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 17:20:05 +0000
References: <20261124-l2tp-mcast-perm-v2-1-416741ccb334@gmail.com>
In-Reply-To: <20261124-l2tp-mcast-perm-v2-1-416741ccb334@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: pabeni@redhat.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, netdev@vger.kernel.org, maoyixie.tju@gmail.com,
 anilkaushikwireless@gmail.com, stephen@networkplumber.org,
 linux-kernel@vger.kernel.org, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 09:57:36 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> The l2tp generic netlink family sends a notification on its "l2tp"
> multicast group whenever a tunnel or session is created, modified or
> deleted. The message is built by the same l2tp_nl_tunnel_send() and
> l2tp_nl_session_send() helpers as the replies to TUNNEL_GET and
> SESSION_GET, so it carries the tunnel and session IDs, the addresses
> and ports, the statistics and, for L2TPv3 sessions with cookies
> configured, the local and peer cookies.
> 
> [...]

Here is the summary with links:
  - [net,v2] l2tp: require CAP_NET_ADMIN to join the l2tp multicast group
    https://git.kernel.org/netdev/net-next/c/41055751bb7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


