Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704407;
	b=KgWjuaPc65IoMyN7G5ujWOkD3SCR6DLQesWY/y3CxSLSc5RyyKt6qbz/nC9cXhLNjAof
	 99QxFPaoMymwiXXYhQQOV4er4EEFkSdBvUUC0Dq9SSGJVfaBymSPAFPSKZjxxW4Uha6xR
	 nfazv7eeGDZm/xwTTLGXMAgVTOiLhkRx3PaBEic0perc00J+qeCFIsBeWBDwbL/IaWUwJ
	 LJAk8UuSM+4ECbNeYlfM07M0e1emfZLUMjMyLXl5N7WDmNsgBEWbhfLwx7ad6OwqjuOIM
	 qyHj8xehoOTOQhrqNdhMI6r8lZ787D+MxANLPtTzf7PoYYXD4rMvALbUbUquQcScMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mh80al+sfvzxnKXDpChNUubAEorM0Y1FlerRD0vedpo=;
	b=syLAqgydRRmg3+QyWLvpJPpdeu6DMZNRJXCjuf1XQOClg/IHtVkxAF+RjEtToRozlXGD
	 EWLsFDr916TTFKJsodXbirb0cS5LtrtWgsbx6Tf5rpVjyXuKVwxCtzgTnpdBbAcZu2kE6
	 vDAV9ynk+uZ+W6BXqXnoFx5WTMFa8RtC6jitwV4cXe/uWyk+DjUyB+2TanTXBnPLbdZtY
	 sOGPDpb/IyQRH1x47wigedVjCZuvJGj1wIy4rXr6v6JVKSSRNlYX6spSOOnRN772nQUi6
	 Qtwci81wfybAnoNqeKgZSrtkFWuP3IdaLqMewIQLZd3F38vkARI0Nfc2h7VAVTTHZuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ms/5aCgO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636BC606A32F;
	Sat, 19 Dec 2026 18:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms/5aCgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27521F000D9;
	Sat, 19 Dec 2026 18:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704407;
	bh=mh80al+sfvzxnKXDpChNUubAEorM0Y1FlerRD0vedpo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ms/5aCgOG7wG9FeW9fIwUdc8ICRq75O6k5ITtqa6noNBCKrWVIJ98toYvVjA+VD+W
	 eopv+mwLlol/Xb2muJoSrv6/ana3S9KukYrjivBdOs6cT4E9mCOkUJ3+nO/SySMgMl
	 MYtXLaeL+c7ZtmCUOam4K3Csh07l1CuEKuCpuMhzyB0pfYTFdVYFaXHdtH2JT6qa68
	 oVR1mkQhvo333iOkQepcB44tRV6CtEBqqm9TVILF/pOsQ7GgeSkjpZJ5b7RoYYw2qt
	 CSwW/d4P9tBUyBrLsQdBB4O2yDvad32VyJU2YjsSHmYN1PCVsYLZL75U/c1y9+Ks1k
	 4AkADLqcDZbSg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C4539D0C3A;
	Sat, 19 Dec 2026 18:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net_sched: do not defer qdisc_dequeue_drop() when
 root is
 not running
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770440552.2427616.14430055887382282963.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 18:20:05 +0000
References: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jhs@mojatatu.com, jiri@resnulli.us,
 horms@kernel.org, fmancera@suse.de, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 22:27:04 +0800 you wrote:
> Commit a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake,
> codel, fq_codel") deferred fq_codel dequeue drops via to_free, and
> commit a6bd339dbb35 ("net_sched: fix skb memory leak in deferred qdisc
> drops") gated deferral on root->flags & TCQ_F_DEQUEUE_DROPS. Both
> assumed callers execute between qdisc_run_begin() and qdisc_run_end(),
> where qdisc_run_end() drains root->to_free.
> 
> [...]

Here is the summary with links:
  - [net] net_sched: do not defer qdisc_dequeue_drop() when root is not running
    https://git.kernel.org/netdev/net/c/696879db2aba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


