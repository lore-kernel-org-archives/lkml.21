Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657207;
	b=PZoxfidT2f7dp7x03C9e2hP0KdR7IYJNdRrUEy5Iwofj4IsQcWEEFSUHzDQxB7nwBFmC
	 RCvePvK8YOH5LUPRZiINRFAMmdY3zJUNDRZ1vhmt9p0MnYZM+rHmaSR6IunRz8WKQOs2r
	 uG0od9ZX3wfE3da0wmwP+mwiccrzvXDI51KWwIvOx9ljm850dP7au+Cf5lCi3pG5MnB5i
	 YAXEqPuYL9e7egkwqEEvpBCQGOPa8MRCujnGRvStsdB9k2a+ngc5Gju6P57pGjZ8XDth8
	 sFP0JKA6TDo+WrZjX+w5dEs3YtTEPWLpWtIs80APyubSwWwx76k7v/SSm67La2dQ55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=m3E4C+isBEouAP3uwMejRuv0QNX3jvuMGOjxKTpox8g=;
	b=TW9qfPh+dR8tGBokgr9QzJsy+UYKDneT4HPtXGzmoCrT8d3A/ts+EApxtyEUf+9exSxj
	 TyaS2fWVg2BxHoa2teMtBen+J6g3QpU3v9Ux293FlNn6ULmRq8WW89hkGfAa31quqBdGI
	 jqjuzSXqtfLlHThr61YK8AZzRc9fi3Oqpav3SXI72dvv3/x2jP/wgajIOGlolRSHDC1sR
	 hdn1L6mrVHKqafkaY0tdtZdo0lfTQ6RrEX+QddU4Vy14oSS6B8HrtKRhOpqDngx3SsXD5
	 241yIiq/X6Wj9XCkFtqmX9onsjgOmG1lXedhPD4aKNTh0TloNXnL9jmN39n4RFlhoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcf9PObw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F2E606A683;
	Wed, 30 Dec 2026 19:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcf9PObw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448E01F000DA;
	Wed, 30 Dec 2026 19:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657207;
	bh=m3E4C+isBEouAP3uwMejRuv0QNX3jvuMGOjxKTpox8g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Fcf9PObw7nJt5jN1g3TFIWSJ5aqoZDs+fhIZru4/LNdAhJDJBmYVlkKddO+TAZrMy
	 ZDmPs8BEhXSSu8JvOM5t9VcYgN9yF23Xhxq4AdvCL0JBtFv0UgM9RsBm1nbuOY8cfW
	 0qwECca+JWk5ZTXMuKvAmvPbF+UF85H1wUosP+CF7yAjdx1In18fDG+80bMhBUQNpq
	 2d6T/8QNJX54wKQrVTvE+xajTK7DouW2+7jaRPO2VQq/7Cn8SCgHClMszonRlzZpn6
	 FP8fDIaHwNUf38rO1ZU2/TmTf3RuD4r9/18/yaJsQmyIl1gyskA8djagdSUdH/nbKH
	 xBsgt7MR0YbHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D337380820F;
	Wed, 30 Dec 2026 19:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: jme: pair full memory barriers on TX queue
 stop
 and wake
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865720579.3634766.18362882933571648976.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:00:05 +0000
References: <179810094454.2581819.15035146297755516847@otcaix.iscas.ac.cn>
In-Reply-To: <179810094454.2581819.15035146297755516847@otcaix.iscas.ac.cn>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: cooldavid@cooldavid.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 24 Dec 2026 08:29:04 -0000 you wrote:
> In jme_stop_queue_if_full(), netif_stop_queue() sets
> __QUEUE_STATE_DRV_XOFF via an unordered atomic bitop, followed by
> smp_wmb() and a re-read of txring->nr_free. On the completion side,
> jme_tx_clean_tasklet() updates txring->nr_free via the unordered
> non-value-returning atomic_add() and then calls
> jme_wake_queue_if_stopped(), which issues smp_wmb() before reading
> netif_queue_stopped(jme->dev).
> 
> [...]

Here is the summary with links:
  - [net,v2] net: jme: pair full memory barriers on TX queue stop and wake
    https://git.kernel.org/netdev/net/c/605a43f9ad30

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


