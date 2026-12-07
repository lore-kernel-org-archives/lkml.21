Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653210;
	b=SG41Y+FFh754lBXTcM/zuQbWnuTWLxvDAHPUnWQTfysiOMJBwgps/qP/7u7ewJ8XKUrF
	 v5AWU+Ao6yQlxaZ2aX/2Rx7bmJz+ReOA9iuPwBdbQlF10F5O66CUg5LMlRIvF0+CoeO18
	 5hEry3qQwUUd+urZA4LKJOaNxfDmE2lizUUKwyuGnBpqWXryLCTnwT9dBpuHGJ5MWUFCp
	 NxQhbRCUIBUp19Ab4UWkyu46FhI6HS2ZZ870GJhVGgpGCy+h6ScEN8kqMIdfza0cb6la2
	 LNWOcbRbVnIzPHr6GRLYS8RxFF9HhxvMJ5Oy+Z5ACrWMPxtN/R/bBK3V0hsoyNLRsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7tbJMIuKLSvaNQJBW6EqUQhKQhJ9Zaczt1iGBO1wCEY=;
	b=iLlF5MQVXaYkPHH+v1aGYsYeOPgbQcD7UEqkmKhe24gGY+nzhJ658AF53hTqgpGx/6ky
	 LCj+4OwSB2IP9bBHy3B2PBB2RVC+C6Ik0i00U4QyoK5yb5K8QfRmfOCAwgShFQ+id1HRO
	 RkXC80RhsiFQ5H3R0M1tOpQTfHCjOFZXMT8PyiF+MY7DYCbpXOwEduxiTO/KMydnLoxLu
	 yDHmyTnQQKWX6N/Ory9Jb9wXuvvNEGHtdVO2Evnj9rnrZezGl+VCGyVucFpI9ahR4puYP
	 FaqsXRkkMmWDklFPyEHgk5GWt+JEP9m5nswhpdiybHaarxtZ5B29Aoc6gGk2OXxJIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLUMVoqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE32606A321;
	Mon,  7 Dec 2026 14:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLUMVoqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A271F0093B;
	Mon,  7 Dec 2026 14:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653210;
	bh=7tbJMIuKLSvaNQJBW6EqUQhKQhJ9Zaczt1iGBO1wCEY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jLUMVoqwWTQehXDNrcSvmT4sjjH4GVkPIGFpaAWyDjhxN+mqTH/BrasPyZ/O1Nh8I
	 +FggYCSH+zMYuH1mkpfHYRbIGzd9abzYChSf12xD7nc2T1gbH5H3VgUYZV2QCkaPnF
	 V0s9cOg4wSbtEIUqs4zks2aLbanRQXPasYafPHuhg9q8ALOrmlhyD+EnYhC8FqlMLY
	 3ANWc1g9WwcBeFdnNGFr3DxulHHo629lkVcic+0DtCw5+NhyIfWfcrmNHk2B0m8GtZ
	 RPMK888GYDljgwPSOCAz80vXl2wXRxYy+yZ/FER29BurpNgQSTF0j1hpbmokUBFJ7U
	 81dU07m3TLwxA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9A73808236;
	Mon,  7 Dec 2026 14:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/1] netdevsim: fix the inverted queue count check
 in
 flow control
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179665320864.3699870.7345897368966636161.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 14:20:08 +0000
References: <179601706910.5004018.0000.310885856232254824@gmail.com>
In-Reply-To: <179601706910.5004018.0000.310885856232254824@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, leitao@debian.org,
 willemb@google.com, jiayuan.chen@linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 14:56:49 +0900 you wrote:
> nsim_start_peer_tx_queue() can wake a TX queue past the end of the
> peer's TX queue array after the device is relinked to a peer with fewer
> TX queues; KASAN reports a slab-out-of-bounds read in nsim_poll(). The
> cause is that the queue count checks in nsim_start_peer_tx_queue() and
> nsim_stop_tx_queue() compare the RX device's TX queues with the TX
> device's RX queues. The patch compares the right pair, which also keeps
> the woken queue inside the peer's TX queue array.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/1] netdevsim: fix the inverted queue count check in flow control
    https://git.kernel.org/netdev/net-next/c/d61ae230f2f0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


