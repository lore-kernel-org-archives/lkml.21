Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475208;
	b=0UajoI7c496Owry1MPyhcjdMISGCoW5q8ZmWcZLIFczZFZ0miM6gstwiIvgXn7PLV3qS
	 E7kSPCo2QKCmHP2juo3tT4JSMsCz8OVONSxdzvpBGVjr4gh6fSfahIuR9fVq3echGsc5S
	 XgjCm+KiSTC+oTUyHgCish9Wgb9h26wKSyWMTOiN/IDbNMN3cwq25QhaK5dlhPxaU5M/H
	 TxqUWHkcH++bhHTsEo3zBK/TQLTMW6QGo3Iya5ySgCHX9xX0LhMfVHxMi4lRBogcbxmRB
	 ICCIrFFULx43zIFTegBFqycm9S95cFVE1LVlDg2S+XG94khTiRDBMNiXHHXXOBNlt1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8uvV48zxHxXHLQsDRDF4e6dlhlgm9i1SRdPg8eshPpY=;
	b=adyLUVGlBWqVoZ+icSgPGgJvrrd2ik29G5yfgSjBokj+HKiCoU9/VTbS+duxPoKGRn5e
	 X87B14P9CZAvnuZrShodcEuF1+R7IT+ioed4WYbJP/fFE0N+CetPjbmqgUkmedru58ZMJ
	 ZLmS+ECKeppSsbqW8OU1omJWOtc3f0IGK76X4TMjyYFtn3h080niikln+bARq9nBsgeX4
	 zVgYM2Bg2Z/9m7dXsAReIdAANkqp7RIKNR7jZADth7BBGuoAhtSG+WwLu/MqooCD7thYB
	 cV3r/38g1bcCmf1bi+6Xom7T5pmBgxwDDLvLTGB22U/EKWjS3XCevrbfhSwwhIs4hEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=matqoGkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD9E606A32D;
	Thu, 17 Dec 2026 02:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=matqoGkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4761F01564;
	Thu, 17 Dec 2026 02:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475207;
	bh=8uvV48zxHxXHLQsDRDF4e6dlhlgm9i1SRdPg8eshPpY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=matqoGkCTlDD/o8bHc0rZWgmz7/EizRTfZ6mg9nsVzq66FOgcSA5og3kRD+ALQ4hL
	 oo/nm+9imCsPE8WPavNL4e++3TiNB5Nv6W4k6xxQap4lYn4bRHr2TMkLy/qCuwYM/V
	 CbfdwQV1R4f71SA3NbeRtN9xluwq7KakWY3tq+U+ua3+qBk8ial4/QsaXKo6bPa5Ad
	 cW2fbciMnjkyejzkBuv2S6Ga8EIh/ARZB8wkPpzXkjFk9Ib02lDk3vkwwo9f7aoW3t
	 mCgjV2nb5qos1k3l7MtIakDbujyfwU14XRp62peAeXT2BbijgTlXCkHMIIHWbqU2hO
	 hZc6/xxf2+fYQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B2A3808236;
	Thu, 17 Dec 2026 02:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v4] tcp_metrics: use SipHash to fix remote infoleak of
 client addresses
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747520640.2072046.12342789030098627035.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 02:40:06 +0000
References: <20261210075201.78370-1-juanagusnicco@gmail.com>
In-Reply-To: <20261210075201.78370-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 02:52:01 -0500 you wrote:
> The tcp_metrics bucket is derived from a fold of the peer address.
> For IPv4 the fold is ipv4_addr_hash(), which returns the address
> unchanged. For IPv6 it is ipv6_addr_hash(), which XORs the four
> 32-bit words of the address. net_hash_mix() is only XORed in after
> that fold, so two addresses of either family with the same fold share
> a bucket in every netns.
> 
> [...]

Here is the summary with links:
  - [net,v4] tcp_metrics: use SipHash to fix remote infoleak of client addresses
    https://git.kernel.org/netdev/net/c/49e60a8b6101

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


