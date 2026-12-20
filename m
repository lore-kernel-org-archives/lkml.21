Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784216;
	b=EHltJo+Npjct1ZvF/wZ0kh9Kht+c0Ym1obU2ORYIUQnrVtjVd5UM3qyfL09v9HPNRL5Y
	 H+8qe01T/Ah/hmMUeElxOvpJHkWHkSkXXPAu81fa0q/ZxYGIR6yKM/Fz3xqec7lTJHZST
	 A7hGHMRNIXiGmb1EY/iYgu6NkmP4AZ//RnzBflzXZkUOTmSv2Ej4q3dHZvLhlSTtNaENS
	 bySdSbysG5uEuQn373PSYces/okIyfr/RyIKX5i5TFIufdpomybF0MkeTSt4VuolPZdzP
	 cifWsckPi1eEPslpe7FxEXcUBK18tJ5PNO9gTZpDU64s/YzW3YpJLc3wpjfGzh6xuQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tNwHrbVPhivKsj4CzJad/uvIWwcU4LpubB/MYNkYUZk=;
	b=4xlyyNL1kjlqLXLYsFfaINB9IEks/f+Oxd2pNTU5fRBt2QbawPRXsupNrN6kjl6mWO6F
	 s4zZ9YNiF1OhSTIxNqpuzhUc/rwaoTxcnGYgvDsd52u32/2DklgMRHStVhMN1d9FiqvWr
	 lq1J9HjViWiNgNo6RVHTotHtuG6duTL9Otj5PERGqQnLFdLqYp2VwF+SBR9IXxVgCPolJ
	 34qX5pvZsRqkPARYPvTl1aZqJYxcPdbgON166iIczBrWK9LcuuB8niqc824CR7ShGNBLU
	 U6uXBBFfjzr4axje4bZ5V7xSBXeJN4eZAsLMwONjrRcwbSM8SkVa1gIpZfLW2BHcRRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyCLcPwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948B606A31A;
	Sun, 20 Dec 2026 16:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyCLcPwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000621F000E7;
	Sun, 20 Dec 2026 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784216;
	bh=tNwHrbVPhivKsj4CzJad/uvIWwcU4LpubB/MYNkYUZk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AyCLcPwTzANvL5G6J/0XfOYthk7MveZ/cWEbfoGj2SGBFT49iXdL53ug05/WEiF8Z
	 e30h7zSLQRe65/0pJt6sDlzc2e5ryMaftKZ2XQUO3rqyIJgz+Kvwb1hKnBKUnXj7We
	 AXMj6cdytpqvfDlLdDxdAFJBFWXYSCX7IPHM2C7Fx/0VUbbzUAHzWCDDqLVy+4rY4D
	 ayL2cXLKS0/7q5zjYQuaxhPi04GI2v/QkXLNQuGVnC9o71cxORoYjwqsa60GruLbGA
	 HcbN/lO7ZR6bTqkusKD0/TaqtOsTUVjpL09TL3wfglITS9qGKNFpn4drysxdQSmgq6
	 PlTjmQwiHbH6g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C263AA9433;
	Sun, 20 Dec 2026 16:30:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next] bnge: preserve additional RSS context tables
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778421450.2853779.9538634403825207720.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:30:14 +0000
References: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
In-Reply-To: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 09:19:42 +0530 you wrote:
> Additional RSS contexts own their indirection tables even when userspace
> creates them without an explicit table. Reopening the interface must not
> replace those tables with a spread based on a different RX ring count.
> 
> bnge_refill_dflt_rss_ctxs() currently resizes these contexts and then
> rebuilds their tables. The resize helper sends notifications before the
> rebuild, so userspace can receive a table which differs from the one
> subsequently programmed into hardware. A ring count change within the
> same table size silently replaces the table without a notification.
> The reservation path can also delete contexts with explicit tables when
> a smaller RX allocation is returned.
> 
> [...]

Here is the summary with links:
  - [net-next] bnge: preserve additional RSS context tables
    https://git.kernel.org/netdev/net-next/c/4e6eeefd00fc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


