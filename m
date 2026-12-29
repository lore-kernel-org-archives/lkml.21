Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514414;
	b=sPapkPQP+I87F5h+9Rs3ncHNXvTIC20z2aF35Z2i4qla7+qAkY3XCXNeU2T++xxdBeI1
	 ksNbSy2n0RXi9qQ60XYJ+OYaXQ66FZSSWKDEXY+aCB0v37MvAVBYWiozMHBO1H6s+uj6h
	 FXpshRO9h8zuIuZN/pes6oLRY2ideLI3DXe0KFl74UuGeuqg6pR8SSbz6fMirIjTildNj
	 XbN7RVCzcG9lOKiL1PIcKPv3LlIhr8XxflMIzUtZ+ZjSkWTTmidKw7o0loWxc2mUGEDKB
	 BhcKHWUdf7vf2jrc+9FMSOuhN9Q5QbJ/pB3mNBLIv3D05KlOKVPWNUNB2CrDu9CpkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1e/JQ86e+x7c4v2ACaeGK3oVjrPxu2bOqhKb8xOiYgY=;
	b=iBhsEwmGceeKqzsvKMErFzdD86mCr0hktEm9TKrVhUZWQ6VQ+JEuLC+l7INuCBcCBFsI
	 P3ceBj0EscYYr/eLwGKsOHSwAkYY5IEPuY9lx5n2xWO+uiMb7whVgQilWcLqBRqrJ3B8v
	 Lvp2nbGfvlPmroPvO6FGUrRaTk7/8h6BsmIcLxqDgENAA1urZ8r5ZfBySHlzRob1XdDy5
	 Obcm/GpGkYTLeuohVJYYlt6KsMowUN/DOaxmuTOQZyjgo+i3+u8nQBWf4nbpmF67DspUq
	 nFWc3rRloNkeKVFViti2aqByxtmwJ/5oFLCoY9NAFtF0sEb4bwQAm2mEk3d9JtjPPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm1hD5YS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1066606A6A9;
	Tue, 29 Dec 2026 03:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm1hD5YS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7161F000D9;
	Tue, 29 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514414;
	bh=1e/JQ86e+x7c4v2ACaeGK3oVjrPxu2bOqhKb8xOiYgY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jm1hD5YS3/VsSIJCSSCV5eO9csQacMgQOZt52WsYDiM76Bfl2aBZDqnN1kVxP+Tra
	 5cF4wEjYjIIFoprmjyu/xyajGvuqvW2/2YAg6LS2H8ORMsZKjpA6uuE71NszwylM6q
	 R5Z8PtE4F/3plZMQqEQORbzQ7DJHBpV88JhDBAO7wdd3ost0aiLheg+7QyFaTJC8gy
	 QKkNeMnd/2DqSg45dMwC4FSRfnevCxnEUV4tfsMqNz8EHwD3dclI7a4id81DcJ61Do
	 0fx30dIp774RG4FSAL1pe4qPr3g5VSrEJfL1lBO8+ExwLZYlxJo7txK4dXzvRzIlKP
	 6a+tWU+X3eRyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 45F84393106A;
	Tue, 29 Dec 2026 03:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: fix KASAN out-of-bounds read of
 alloc_skb_for_msg() headers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851441303.2143782.3473361760404488293.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 03:20:13 +0000
References: <20261222030252.588102-1-piyus@presceralabs.ai>
In-Reply-To: <20261222030252.588102-1-piyus@presceralabs.ai>
To: Piyus Kedia <piyus@presceralabs.ai>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 horms@kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai,
 sd@queasysnail.net

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 03:02:52 +0000 you wrote:
> When a stream message starts in an skb that has a frag_list, such as a
> TCP segment reassembled from IP fragments, strparser wraps that skb in
> a new empty one from alloc_skb_for_msg().  __copy_skb_header() gives
> the wrapper the header offsets of the first skb, but they are offsets
> from skb->head, and the wrapper's head does not hold those headers.
> 
> espintcp then pulls the message into the wrapper and hands it to
> xfrm4_rcv_encap(), so the "IPv4 header" that xfrm finds there is
> stream data from the TCP peer.  It is used for the SA lookup, and when
> its ihl is larger than the room before skb->data, esp_input_done2()
> wraps the transport header and xfrm4_transport_input() calls memmove()
> with a length of -65476:
> 
> [...]

Here is the summary with links:
  - [net,v2] net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
    https://git.kernel.org/netdev/net/c/be197119dba7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


