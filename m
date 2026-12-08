Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693417;
	b=OXsS1bkEyWE+yDyVSCctccVqCRaEWTJUM6SEPwExqaf06Titly9LWbaF1ST6xsxwg/oY
	 s7StEb+hneTNetvjkzP2w+zzMmOsXUBnwqqDCeu8qdy1lb8XaOXuXdMW3XpT6drPSwtv9
	 qgasK6/7sMbwsGoNiJw1gyWIwEF9+1isqGU+Cbi9+VRHCTC79ssexZC3QtVM6BwxUr89c
	 TxnlLG826YDxNeV7GbJwIn/b7t6teCmEKSq8DtAQknm4lBNE1ZdWmdtBsuxo5pfN44L/+
	 ohxyj2l6JOs0XaBZBM/1JNVPerM17TLE6wCyffNYX/JkIXHtWXd6uDxEKY7w2yo4ZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693417;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tu57y0P+oVkFhXt716xokwAtyFb/8DGCxsmb5VLeIDU=;
	b=3VvayNk+qEcdhrV4mlfeSuyUwQ8nXBewReNeyouJvwSLwL5HhE08nV13I3BiWEMxkk5r
	 K46E6+yeII9W0RaWFO8Iw7lktTp1vrm+qM7lnsyIJAVGD5A77HIh6TfjhypP9C9T0Iy+z
	 BPHiCGeKNY6VwLntngbtvbiw8kTivZI+kDe6RAIGbn8FnbFeTew3ldpz7AEifUbAezie5
	 2gLUkNukuCRnq1zig/n7dDypLQhDYH/2Gimgv2aSrpDm1BvhBMa9eC/sp/q2j+nHSEwlm
	 DXppj9Wl5IY2wWUo9oHGFpwk9jJtgyRNwOstj4OLBRrd+2GZSstff/0PJcgwjiwIpwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDC7BTaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51683606A699;
	Tue,  8 Dec 2026 01:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDC7BTaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8BA1F00A12;
	Tue,  8 Dec 2026 01:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693416;
	bh=tu57y0P+oVkFhXt716xokwAtyFb/8DGCxsmb5VLeIDU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WDC7BTaUmmzFyoSXOuHlF2R7GJpCYM66WmPSBVM2UmvoCyBOwRgMmwFzHQrzFGUBA
	 Mn+LhTnVCaUllX/UGqNkt9+Mk2LYb+IXJaU6YCjlEIcBBQBoroerLdZ9aW/ur4JBOA
	 dhPyKpNO2xxETgiSVVkIQWOv0OK9/Q4fyTDMo+w+98OEZb5YLZkQj0hNRmpDZMcqKC
	 7PNNO1Yca+HeG3jaPl+wYse3ULe0c6dVFaAZTa+M+wxXRDC4RVKq7Ml0vMF5xfSkx5
	 gkdeWP7AvLvKW9P8q5Ogf0Ez9Q+hzAKupaZkzNvoe0KF8aj9CZZRxB+s2KniTFUwrE
	 Hag1UzFpsiolA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3E813800466;
	Tue,  8 Dec 2026 01:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: sched: fully initialize tcf_chain before
  publishing it with RCU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669341540.393359.481583746747053398.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:15 +0000
References: <20261130090211.153867-1-18983559317@163.com>
In-Reply-To: <20261130090211.153867-1-18983559317@163.com>
To: Binbin Deng <18983559317@163.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 17:02:11 +0800 you wrote:
> tcf_chain_create() publishes a newly allocated struct tcf_chain with
> list_add_tail_rcu() before initializing chain->block, chain->index and
> chain->refcnt; mutex_init(&chain->filter_chain_lock) also happens after
> the publication.
> 
> tcf_chain_lookup_rcu() walks block->chain_list without any lock and
> reads chain->index for every packet that is classified with a tc chain
> redirect (TC_SKB_EXT) attached. A concurrent lookup can therefore
> observe a half-initialized chain, e.g. match chain index 0 against a
> chain whose index has not been stored yet, or fail to match a chain
> that is being created; traffic falling into the window is transiently
> dropped or steered into the wrong chain.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: sched: fully initialize tcf_chain before publishing it with RCU
    https://git.kernel.org/netdev/net-next/c/975481cbbeff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


