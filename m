Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501808;
	b=1lnrj6focabiZwfGn4tqwY8RSrghYnyO8eueJ7ZPVm7JXAh3fdRBJyCuiPN3E/D6Ckfp
	 vgMl7Cbs6CYrdLGxyimEo60kbGZbCyzFqRsZ30BnEsDpyekoLIfEcs9l3d6GOl0vgmKyL
	 qZJAHyPfqHb61KCE8NYWHyw8mB11kGdppiLCZyWlG/ct4HvuS47d+gIU1aFwVLXpVRdp6
	 25jiJzr1r+djC7L2O9z7NRpOikoPg27WRKyAhA16SmGaOLSZ0VMQHlmN3BfTWrbKu/twd
	 9F5C8t0uuXXWkbgMOHDjdP0zdLQLyUmEjpoJmr6k1vg3sMgutbOLqBVnXIEpSoGKvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rRFUQsWhk3djo5C9EDg9CrAmZOvYfHcNgmIW1MRZKaQ=;
	b=bYRsBvJrCyqRBd20TOz4E4yJYFODZDhsn+iDUaLkBo9u5PakrN3QrzRVexla83QADT82
	 qdmEZ+/smSm73Wgi0NaQnBkEJVPzg4tc3lpZqQR8fNYXEWfFXkrUk309uuTSepbf977n1
	 ipVfrtyK3X6rSzQtaffY0vU17Lk4cKiXf4VO0TQqvMROJir4V8aqCvt+YQyA/l6FJonFr
	 MP7wcMTT4W4Awj9xWkl58gK5lhyDTJa68a77eCGQ5kyC7wZTkI01W+5SnrqLclioRA/2A
	 VWxOrz9Vv2HW1jY+jcAjSr0EVzOYyBXhKgy2wjGJQ2zzIKoa4CC+beDShJZXZfuPQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QpCLpqH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EC5606A31F;
	Mon, 28 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpCLpqH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848231F000D9;
	Mon, 28 Dec 2026 23:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501807;
	bh=rRFUQsWhk3djo5C9EDg9CrAmZOvYfHcNgmIW1MRZKaQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QpCLpqH/umE1tahB/JhB3Xy8IyPDNoU8eaJrZxhW8RhjhP4uqNTaB5XwtvC3clSS4
	 m+v5g/ArEyAnh6/j9BA6LSas9Ok23TwNkmlFEK37J0OLEVY+Jh/GVJmRJvLqN27YZX
	 oSTkU0QLW+Gc6cYfFx68GzKOunr7iq/8OTSm3IY49Y/0wTxrl2uNpi8fmuDKcDn4S7
	 lydBuD4mL94i14R20hnC4Q/akjhxbVeKCubysIXdgKbd+JGxuvj7BtuHYMEnkKHpzy
	 H90UWwjmDduxQHQxzXBkJVrhhXeSN32H1K8orbon1gnlpv9MO2FSGUnMSa+as8C0RP
	 QzjtGqGNjl6MQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C54393106A;
	Mon, 28 Dec 2026 23:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/sched: sch_htb: fix deficit underflow and
 negative quantum
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850180631.2068650.2737907541353446420.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:50:06 +0000
References: <20261220183654.419829-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261220183654.419829-1-jbt24@mails.tsinghua.edu.cn>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 02:36:52 +0800 you wrote:
> In net/sched/sch_htb.c, HTB stores signed int cl->leaf.deficit[level]
> and cl->quantum for each leaf class. In htb_dequeue_tree(), there are
> two related bugs. First, sustained packets larger than cl->quantum can
> drive deficit below INT_MIN and wrap positive, starving sibling classes.
> Second, a user-specified quantum above INT_MAX turns cl->quantum
> negative, corrupting deficit updates and distorting borrowed-bandwidth
> sharing.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
    https://git.kernel.org/netdev/net/c/5c30b18f54e0
  - [net,2/2] net/sched: sch_htb: reject quantum above INT_MAX
    https://git.kernel.org/netdev/net/c/101c268d2495

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


