Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514409;
	b=YTTpol0bT7hm+L+kNFjcV4z06qG+mfZmB35k9R+oPZC9hjoIjJJzH3zFolxEfDBAhzC9
	 LbqCDkCPSpWRBtO1IoMHttcw4+d+oUqRvMIKZDEqFHTQqMiQ2NFDZcf+agp17Xb61S1MN
	 arwwo/oEI/obBriZKjJME9SfxqNmMlwARU5beew7PT16mjuQ2d2urIDtWkNcA6xQL1mla
	 MfJLzB0RR91fmZ0ovTkpI6WO3KcdL9qBFeb1Z5Wri1VwpqiAvvHOGCG/e0Sdy8cXRJLK0
	 wz8ygVe6oO9JOrKchgZDjzwOoDTQ4xKRuzTDF2l5q794/frTq2Vuk0ZF5Z38ZpVBAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8ZP88Q7lvSbEdeBZV/3jk6cxJ84+JGo+ffbCQR33aPE=;
	b=HvfT/hCfdoJq0+fBZDvFTGb8PafUNwAXYHTluKwGAoX+ZcUWyc227zEZtzwRR5V2DzMA
	 GTRojI3ez3WuYudSQBbl0el7pb/3JjwI9v6J7Ru7URi768Wl/T9g/hHpIF8B2FMRgxxkY
	 DvRAgNA9QHiDMesDJQchYHol6HbRjAjz4ik0Ec5qqWR01/C+bMWkyE2i5fvpvShZSYL0S
	 Axj4oTD8Qv5iXQcUNnoovRw6Qv4TAMrQN5Mzi+Kbwl8FT95EuCwm+DZUeezlWcj7j/5PG
	 ohx+RSuwWitCY0TXJVtyNOI1Gi2BLuJIjHH5WKBI1OCg5lLp9fxmgO6v/EHfWid2xzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgVHlmdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2549606A31F;
	Tue, 29 Dec 2026 03:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgVHlmdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8282F1F000D9;
	Tue, 29 Dec 2026 03:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514408;
	bh=8ZP88Q7lvSbEdeBZV/3jk6cxJ84+JGo+ffbCQR33aPE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lgVHlmdmV3xFQaxeJDZmKR9QGmS8BFphJnMmstreNviBjXKySchItMf5ZLDp6Djpc
	 QMEnHcjlYhItd83Xb9GuisvKMSR7mkDLvfvj7zkJqcHWJZUf3mRVe38YHooUnnqq7q
	 AJuTZb0JEexQGwDhQClxrrXcqvRoutC3FGyBt98APgje9eOUhIUFyRYjlSzB1RTv9d
	 2Z5MRxTHTgFFrrHT7kQ1RrDdd6iHhW0xJqN7yURYRQM1tx2gwLSRdfKftmju64rTWI
	 I30eDGLU9GCVqjWeBVaMnurpZDEvWrHg7y698dSEoeB5Cj1ZmxNEIpzLaG8Z/cGQ8J
	 s4GfecnZtyjMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C43393106A;
	Tue, 29 Dec 2026 03:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: net_test: fix skb_shared_info alignment
 in
 gso_test_func()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851440704.2143782.7855754305415919195.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 03:20:07 +0000
References: <20261222030440.2331389-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261222030440.2331389-1-wangxiaolei01@kaihong.com>
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, josef@bacik.io, arnd@arndb.de, wang.zhan@smartx.com,
 nilayvaish@google.com, daniel@iogearbox.net, fw@strlen.de,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 03:04:40 +0000 you wrote:
> The gso_test_func() test builds skbs with build_skb() using sizes
> derived from the logical data length.  For the frag_list members, the
> non-uniform layout uses 1- and 2-byte members, so build_skb() ends up
> with skb->end == 1 and skb_shinfo() pointing at page + 1, leaving
> skb_shared_info unaligned.  The head skb has the same problem:
> sizeof(hdr) is 9 (including the NUL), so sizeof(hdr) + linear_len is
> 9, 17, 1009, 1509, 2009 or 2010, again misaligning skb_shinfo().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: net_test: fix skb_shared_info alignment in gso_test_func()
    https://git.kernel.org/netdev/net/c/dcf01c1acc95

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


