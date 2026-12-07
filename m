Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613614;
	b=vh9BqRTh+9UiLmwHHlyuoZsImLR4omWoEwRnX5h7vQU2+T6z4mkmR9ly7Zrt0bEOJHv9
	 Zh0747wpdQ/Pr5Xd7H7KvdkghpJQJR5WnXJsY90/+8q4W20zNnqCFPXs5XmlSVUjPFQ9X
	 Cy0CmlVY0Xhm0/0LVFVmt1ZWJmMK5v6KQL6YJ8pGryBWlmwrUGFuLmGtrWwGX9exAv96M
	 vQ+rh4E4p5IBfkAp504puyVh+XXr3aQnH18x9wrnMctdbb8lJzEL7ZB1OdKA0ncqM4iLl
	 CmtQYsvgStcLLenJB6N1QwiscV0gvFf3NSyIjM4RLa0lP1Mh1IHp9hvqW5uJNp+Tv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=laCHZAxrQch4d+RJMN2HU4IKXzipJbjQJbSS4SvNd/s=;
	b=SXIRNhcF8E/o4DndmgnjxYyEmAsJH9zIfiKCICbPDKmRQjUyZJ4H0bU/+X2IG6A32OWf
	 jtpbEhkX/i29KHMvOLCucCpAQvh2Ew7G39fsgZ7X2/0gzp/UrssjqrDpoYGzjjBVc/n1X
	 iq0mZ3S1tzP6l7FPBytVp+LBFjocNaUi33/UU6Gz+AkkoJZvDOmx1bmBjo4KoOmOAtqct
	 gXDVBPxC/nAt8M6ZDNOZKIwhjCP4uMW+ep07XmzUqC9e19o2VuuniMiLE8pAiXs9/M1/m
	 oE9EEWHiZoghd9L1diyhPB4YUFTck9N+7Nkdg1KvyLYXEreLrjDcJix/kILfFsWPGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/fJ8mgb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623ED606A335;
	Mon,  7 Dec 2026 03:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/fJ8mgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2737A1F00A07;
	Mon,  7 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613614;
	bh=laCHZAxrQch4d+RJMN2HU4IKXzipJbjQJbSS4SvNd/s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N/fJ8mgbnnUjw+R4HMdzKX7Dxv2KwYknYER7ZZR20mjhPbbluyH+icn7qtCzkM1kw
	 ShpsEV0fWaUtwXzOLVdT2rcom22TrLvIB+0l4NHj7BtWowc1RyHT8tq6TeKc6C9/XJ
	 nshTdTJ4ZUa0cFhj6do/NRarvl+8TWphn2m8WXzx68OkVW4fcBKjMMFSWBi71Esb9N
	 4F90hvbzSjOq3KDETGUsFn5FkqPL3SD+hj8F6I2aGFRtfRjppNy1BDWzNoRllOQkzP
	 VMU9UgSUB46C5n3gtmH/DrQ+oxqww0Vkg+7T5Lx9DuvKL+miz+JKEIxJjBpkfvn4Jo
	 R7ictaIIqrKdg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA0B3808236;
	Mon,  7 Dec 2026 03:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: team: wait for RCU grace period before rehashing
 tx
 ports
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661361265.3364559.17406104363253332749.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:12 +0000
References: <179602873965.13688.342290887566008585@126.com>
In-Reply-To: <179602873965.13688.342290887566008585@126.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: jiri@resnulli.us, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 16:52:19 +0800 you wrote:
> In __reconstruct_port_hlist(), when a TX-enabled team port is disabled
> or removed, every subsequent TX-enabled port is unlinked from
> team->tx_en_port_hlist with hlist_del_rcu(&port->tx_hlist) and
> immediately re-inserted into another hash bucket with
> hlist_add_head_rcu(&port->tx_hlist, ...) without waiting for an RCU
> grace period.
> 
> [...]

Here is the summary with links:
  - [net] net: team: wait for RCU grace period before rehashing tx ports
    https://git.kernel.org/netdev/net-next/c/9a8d0f5d720c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


