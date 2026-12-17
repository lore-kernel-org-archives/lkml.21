Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501005;
	b=IPcbHWIXX/eNbgVsZiwurru7ZBQUOrFZhaLNrkdatK6LewdC6dgFpk+AT3fRXPCa6WA2
	 Tflr3nRxspMnJFeOqadMD+sZe6Cmnw6yS1DcfbBIPzpeX4DBXO82GaLURwGQp6qChrSqo
	 pFS4zayUlAhiujRwmiano/19jH5MWMBWRvLMHXdxcmYoOnJW9c/jJOurItED8T4xdQ53j
	 5phqNbxYVvNRimYQ9pAGbtKtFUjWugEsGSkC6rqn0DZtoBBG2tMfsPvANyd+luWbVrAJz
	 lIGqxN7YLsqNumhkpAkBA2267GR4aQDEoyijKNUB+Qmg37xCi3FL9m3fPr9wotf3FYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KtFpDeKm7IbCBUF86GQNgkxZYn4JuxPQWdfhNNWYM8g=;
	b=sFPJ/hyn8ppLdUgXB0IMLXMYr0D6BYH+PEkAvWQdLA+MsYEYPWZsXicaiW2iTUqN44Al
	 R7Htt9O2xRlvVxUzPFwUIl/2zuaKZbkkpSxrNrO4y7fMt2QUKb5HZj6Hcket7CxFfYJU3
	 AqO8nHF53VGIuizNInLPOeUA5fjUVTrFTO2QiT5L0C8R57xjVutlT1QL28aazuV/RzziG
	 ZkmplQ/cw4fcs2bl5MBgXelk2MqR87/Z16c4m5+t6elKtlX7yM71Vgi4Y0rno5iHePLwG
	 RrKp4EV/jxzUqropHyBd6/RbasX/Ci8Zc7Aujl3CkJ8oMVArqM30cMnGsLOZgeFnZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hioKE9eT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCC0606A33F;
	Thu, 17 Dec 2026 09:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hioKE9eT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A5E1F00936;
	Thu, 17 Dec 2026 09:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501005;
	bh=KtFpDeKm7IbCBUF86GQNgkxZYn4JuxPQWdfhNNWYM8g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hioKE9eTLnEa894g/5qpWVurui4CwZMWWlycu6K98Q5ZwZwh00k69YUR1F7VRvKg9
	 FedF9lxLtgKfFcYXiZaDn2kCVEhezC/SO6nrgu53iafbKIsTPqCkBIf8Eg+nr74HrN
	 AZTtCU+pey/Xtf+cv6Sztc10Nds9EyVmePQheo4VLWb4VvMFiDtVg0voikhU5BOWJK
	 1hsfKJq2c2QKc724k4Rq4eDbedo8MO9yoD9jkQEYhNpR1Or6RUGqLkpPwESu3GZOYB
	 o8khXnzaNmmFVycVFHCo5655+m9HjA4/qUNqRUHHsvOpe3q3411muS8ijz+gIQ8Yea
	 5MxC0mJqRRKfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599CE3809A90;
	Thu, 17 Dec 2026 09:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net] l2tp: hold module reference for session and netlink
 ops
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750100422.2274015.242341481423906992.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 09:50:04 +0000
References: <20261210074911.501-1-luob87709@gmail.com>
In-Reply-To: <20261210074911.501-1-luob87709@gmail.com>
To: Bin Luo <luob87709@gmail.com>
Cc: jchapman@katalix.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 15:49:11 +0800 you wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> Pseudowire modules (l2tp_ppp, l2tp_eth) register callbacks in struct
> l2tp_session (recv_skb, session_close, show) and in l2tp_nl_cmd_ops, but
> their module lifetime is not properly pinned:
> 
> 1. l2tp_ppp takes no module reference at all for sessions created via
>    netlink (pppol2tp_session_create()) or during asynchronous
>    l2tp_session_del_work() after a PPPoL2TP socket closes. Unloading
>    l2tp_ppp while an L2TPv3 PPP session exists succeeds immediately; the
>    next tunnel teardown, debugfs read, or received packet then jumps into
>    unloaded module code and panics the kernel:
> 
> [...]

Here is the summary with links:
  - [net] l2tp: hold module reference for session and netlink ops
    https://git.kernel.org/netdev/net-next/c/21bb17ea170e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


