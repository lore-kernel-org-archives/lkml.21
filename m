Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537007;
	b=oJBd4UVlf6z/nXt4jYAy6WXpOHmLP85L3uqZsvbM7fIml5Pzk32hFLPcLVK9BPSFveWR
	 /sgaAj9WG92HZg4ENhtUNvgazWt3WYE56enOzxOuV0ls2ihn3j2VMjEV8nzRh6WUS73zq
	 OmP/GbV5JZ9z5CuRUwMA6pms8hRyoqH3jyn5BjrOS5lXxho+QcxscFqsf88y07RTlht1K
	 pFgbMbUKvz0bQsE3+gLjphGWJqkR0NY5x0eu9Zq7WB4S1ZyGkkzVRe+DcRSMXOZTEUz+I
	 avX7m9AyjyfPyCVr4pQ0acAvhc5bmNvkUEYozfLp5/zz+tPJAAexVcbkWWT9LqiaZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XlI/Vpex+TWa4ReEb4INPMXlN5hAXTx9YqqRZSnNjCI=;
	b=1/hdRyDm417l7DQdP2yHQ+pBlqEWQOwYkh7E45pUBKdHzCH1ydK/NFhbxRbBCHF4QHqN
	 5ckMZhngG9nJBe8tBz7Emca+eBfbd4i7JcB+MJAPC/kyDn8QgxJMjcLlXuIkdGNvWgOMh
	 JY8K6z793EmqRYcZuikkT6Cqhn3j0M6kWJHaBxyVLiuWVaLfr8NqMKF1L1ucCuUXTjGBK
	 pmwMom/5uO3H9OP4kRVcZno64v0PqhLPn/MGYNnfxTRoY+fvikZJ7b+s/v5qRtjjiR2a4
	 X7TYH8naz78ntquy19XmWW689kgrJVz9uMMG2pjleSe2ae9rU/Gg1vkSjzmS4EyEMWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzlC3qnV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02B4606A32C;
	Thu, 17 Dec 2026 19:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzlC3qnV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B835E1F000DB;
	Thu, 17 Dec 2026 19:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537006;
	bh=XlI/Vpex+TWa4ReEb4INPMXlN5hAXTx9YqqRZSnNjCI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MzlC3qnVSlkc9WoVjkBYL1G0ARHuv6ybzgwzKnk/ckP/nZQYoruuqPn46JSHZguf1
	 CjOkZiV+C2ofebpahWepcxj/4CjbnsiP8wsF6JNWcal6o/nYj9/0Ov8ELYJs6dhSVg
	 fAPzp6R7uw+WDSeMmx86Al7jdCVxGkFP88ap/mwDvUw+/b0c8Pmn5i4WZJ6hD3y1en
	 SfNfK7ilywCR6bTeWfDTNRHDE5gnoNbLwsa71nRSpeL4TONTZ7S7lfGSvjM5zpmNcA
	 TILUxWqu8n6e+Yd+yygigSYAhMtAXsVJe1uEWg0lofJtHmyEfT8DakdYhxwFCgKkEP
	 tG6TBsXEQZNvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACD91380823D;
	Thu, 17 Dec 2026 19:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179753700524.671388.12384098891138525204.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 19:50:05 +0000
References: <20261211172730.32051-1-mason@kernel.org>
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, davem@davemloft.net, david@kernel.org,
 netdev@vger.kernel.org, kuniyu@google.com, horms@kernel.org,
 pfalcato@suse.de, hch@lst.de, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 12:42:55 -0500 you wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
> fails with -EFAULT, even though a copy would work. nvme-tcp then gives
> up in the middle of a PDU, and the target takes the next PDUs for the
> rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
> connection.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fall back to a copy at the folio refcount limit
    https://git.kernel.org/netdev/net/c/165445225ae2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


