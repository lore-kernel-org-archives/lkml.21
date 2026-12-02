Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179216;
	b=JdVwFOJBOvKOYcnuXpJYd4sQrDhEZYQvkW1jRidMFEK5hrlMr9iNs8MKbKV//TKyvA/X
	 poUdbPfJ10412vA886Wn07PiMU4gxzbTXdPOVTCBQf+pX6EORPOzk1IGkK61e5U4s/Jwp
	 QaRWzUbGqSFf7vT/FDW5lvGG/jeOoNQOcC5AE+37Stpq5bJaLDA4ojdG97bJkH8hnC2ab
	 QcYk9OSV/GjdHFWBGeLbUrNi8D4HInrrX6qZTs279mv/FZEfcEHt14Oc42p+KZrdMF4kt
	 CB5AzgWqfQFXdSNc0gPPzD8BUVkDGDQg3djOmr20R/yw01og1wYZzm5+LO+/z5nimFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XDZn7x0yFqhxbE3WOoJKCEF+N+rdU8rV1PrrmR+lhUM=;
	b=xiAYJqqS+Gf0By6hcdKQgd4MxFOBX8p4lUw4ypKu3NRFaXR3sY61LQAcNppn/gXkSA0C
	 ocDdfHVUeOm6gxiqKqOCL3zv+tkzYAuu85/Qkk1dvXSFdqT4URWrucSo/vysQVKMrx8Zc
	 gVJyni/lm9jp/PtVTuIjULOGFTL95ssXEgJfF+6QteY8ckHvNC61YU6Gm4BPvCxdpfdJ2
	 uv78pSP0EwzzO/RkE1X5ouv2JaD5UGnccPc0qMvyPfsVjdWg1bR8xnuB0ixj2MkGnnRDm
	 TjTo+QJ3M4D+PxdvsViSa4QDSXgYMqz22pLzhLS0M5K2vZDKKOy1UIv1BMxRYFUwL9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqUQ2OTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D3606B7CE;
	Wed,  2 Dec 2026 02:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqUQ2OTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBFF1F00893;
	Wed,  2 Dec 2026 02:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179216;
	bh=XDZn7x0yFqhxbE3WOoJKCEF+N+rdU8rV1PrrmR+lhUM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iqUQ2OTwnr5Iji+fWZI+PkCdEx7WNTgKgmllSgZj2G8ATxN9xixu7M6b3c0WhrgsH
	 BABwxM94u5ynpdp5rWJJK8jXYHO4HeIvsQQdhDrZqaSDpLufUFTm11BwTAzK5ghedJ
	 XTT1Itp6r2u85vIuCV2ylhlAiR1kFW0JOrI3QU3K+7acWWZgo7mzX9RnJX7L5I5+TX
	 05p8BOoYOV7Qna4l6UP6Rt77voyxo5iR9D5tYktbjE22Q0gCfd8mqakZkl3CuwVDxv
	 uDps+afHYLrpMF7IGUo2qZ8HqjIMhgoj++I7QfHqMNXAMuGVNdE1BQC0Zb6SgLAceb
	 M3gr7kM14jyxA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34878380821E;
	Wed,  2 Dec 2026 02:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net] tap: do not take consumer_lock in tap_sock_destruct()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921474.1132066.3701624530643818552.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:14 +0000
References: <20261126090306.3416278-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261126090306.3416278-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mst@redhat.com, 847807867@qq.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+a2220efe757ca2a7358d@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 09:03:06 +0000 you wrote:
> syzbot reported an inconsistent lock state for the consumer_lock of the
> ptr_ring of a tap queue:
> 
>   WARNING: inconsistent lock state
>   inconsistent {IN-SOFTIRQ-W} -> {SOFTIRQ-ON-W} usage.
>   (&r->consumer_lock#4){+.?.}-{3:3}, at: tap_sock_destruct+0x13b/0x330
>   {IN-SOFTIRQ-W} state was registered at:
>     ptr_ring_consume include/linux/ptr_ring.h:363 [inline]
>     ptr_ring_cleanup include/linux/ptr_ring.h:700 [inline]
>     tap_sock_destruct+0x13b/0x330 drivers/net/tap.c:444
>     __sk_destruct+0x85/0xb70 net/core/sock.c:2386
>     sock_wfree+0x254/0x7f0 net/core/sock.c:2754
>     [...]
>     llc_rcv+0x4d5/0xa70 net/llc/llc_input.c:112
>   Call Trace:
>     tap_sock_destruct+0x13b/0x330 drivers/net/tap.c:444
>     __sk_destruct+0x85/0xb70 net/core/sock.c:2386
>     tap_put_queue drivers/net/tap.c:179 [inline]
>     tap_release+0x2fc/0x450 drivers/net/tap.c:517
> 
> [...]

Here is the summary with links:
  - [net] tap: do not take consumer_lock in tap_sock_destruct()
    https://git.kernel.org/netdev/net/c/b0d3ff0f5a22

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


