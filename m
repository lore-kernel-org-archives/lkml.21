Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698207;
	b=bCzZ/GdYAZrilFKowpqbZpGI8k+16EJWITz9sj1DHWIKfW+/WwTsqF1aDJfOGSN9aOXC
	 vCixGrww4zUqxJ0Yttf7YuKHYirSWGHhJj8UurZuJ69fIzz2DhfVOsM2vBVEjGtVmJbMT
	 pKz88DfBEgHdBCGhJfkDNZBZXr0ZXJHElHMOiCFa79HQ2UDCvvlNY1+C7V3dGFO5pK+CN
	 AmrW+TX4XlY6dotaMjTZbxXl0DJRL2S9Hj9dfGN8t9TOCzuiHRrE6ZKe38HLav0Z60LpN
	 guEvfLlpaNVm8AawDHL1eQbZHm+1QDlze2/IOWeyzxYlQjEBd9oHVZHQHNP//mdLDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/iFh/F/Uw5V8HgE84zD3YnBQNhZCsSytRVfkOSoEpjI=;
	b=ppYoBmqZYkwx1gN3B/4GLG5s9WYsxDO5xLH7JeOoTYoJc+OT3LnjXHGU0LEySm8cn6Dq
	 iVhshIw3G/y5EG3O+922keTR21tI/LW5xGrRjRUzXkMY6rd2kYRvOc3dTMYqQVEXKBLs0
	 m2m6b69DTHbKMZy8A7ft0OWyu+xyND4DRfDr6lyq8DgNVPosOYz/Wq7y1aMAK76Zq4MyP
	 mFRN3I0FbQ++31g/Yl+XdC6znDYEC1l1hF1P2+5ny/p5Q1RBzv00rkMTvPpbEhFnv1Hp/
	 PPRnxxQyUBFLcJ3Iy4333HgB9DfFqJfCve5R7ox6Pk3XJooGEec0fi0iQPxAeNGoNVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjSU0SpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7747B606A692;
	Tue,  8 Dec 2026 02:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjSU0SpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 253791F00A13;
	Tue,  8 Dec 2026 02:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698207;
	bh=/iFh/F/Uw5V8HgE84zD3YnBQNhZCsSytRVfkOSoEpjI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UjSU0SpWuYTFitQ2NGkByvCCq7xE89THkYxLP5MoCH1bxOTn9xT/WpGkGSnBe0j7l
	 SBEDmuX0ncZb9V41JfqsE8LpR9e43RuZ2zEkeBpXd9Wama7J43tGQfaWJJPbZRtSaw
	 J/2peBTFgxvZ/4r4y0ZLuWbn4Er6OiqUHbXhvmKN6lm5bTXto60+E52PwV9E8Qvo8I
	 Uf6H13c9hXpziXQCi58KVhZpuyVo1nFiTwHJ2CLCxwClFjp5UtuqiNWn7pTTJxBsdq
	 NEHWWGBFzdGOAdaY7GP7hW4lx2fH43mlKjpqAvibuSwBl/aHcDDl73fj7vSbp2KsW1
	 LJkoZV32CJ9+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA403924A6A;
	Tue,  8 Dec 2026 02:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net] af_packet: prepare the virtio header before reserving
 an
 RX frame
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669820565.427128.4301779480472625848.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:05 +0000
References: <20261201080829.51019-1-jingxuanxie@deeproute.ai>
In-Reply-To: <20261201080829.51019-1-jingxuanxie@deeproute.ai>
To: Jingxuan Xie <jingxuanxie@deeproute.ai>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 shaoyanghan@deeproute.ai, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 08:08:29 +0000 you wrote:
> tpacket_rcv() calls virtio_net_hdr_from_skb() after reserving a ring
> frame with packet_current_rx_frame(). On TPACKET_V3,
> __packet_lookup_frame_in_block() -> prb_fill_curr_block() has already
> incremented BLOCK_NUM_PKTS(pbd), advanced BLOCK_LEN(pbd) and
> pkc->nxt_offset, updated pkc->prev, written ppd->tp_next_offset, and
> executed prb_run_all_ft_ops() (setting tp_status, VLAN fields, and
> tp_rxhash). If virtio_net_hdr_from_skb() then fails (for example, on an
> unsupported GSO type such as SKB_GSO_UDP), tpacket_rcv() only calls
> prb_clear_blk_fill_status() to release blk_fill_in_prog_lock and jumps
> to drop_n_account.
> 
> [...]

Here is the summary with links:
  - [net] af_packet: prepare the virtio header before reserving an RX frame
    https://git.kernel.org/netdev/net/c/2a9607fbde2d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


