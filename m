Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625812;
	b=TdqbsGnCGAsSwqMsRg5mEWFpiYiAoozryGfQRNpp2rqM97+ZRu+YpmW8cJq8CpiVUJ9c
	 FyzLjMsNxWSAc2TLtbs3lvXnoMJDO2PKdJ+/5t/aGa4xIXcc65NQEyXF52/6m/jlbqZqY
	 MIZy+o3WYnwfmBWand1vA75T4Z1mLe/4PeWzKBvIZT581YOAX2aT9Q6u30uSn8cIHXRDh
	 Xmvn50xfAnqQrYdwrtnzw84KvH2CgLQV3r7ErmWoq0RLQUfum4myvNLX2biTbrrNawYE3
	 mMywiS+4t5UHFTNZKGZffG2XBIoFbY8TFP9cvyL1gt/GMTdyqiC/ApKi+1P9NQkh2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=V5GihsEemIEYDlDlJMDlyblfliuGhx7hwYVeqh0i1O0=;
	b=twuLbE0FOiPWMoBUFqIBCm+hssRQXW9T2i4JCUbnaXOZM6AXpJmZU+v6G8tDj9yJenkN
	 LPd/nXzfY9sbbWcVgQH3Z7mnLf2ANcLpEmkRn3E6StX045OHEAhoMWncoOU2IhFrGqj+T
	 YWV6jxcJ0p9ydqzUjBx6ArMKr7EgMA4Y7gS4vCQ5yPgALOMc+SEtKbeN7/uPGzBIsTZKL
	 dWgnq92TVNXgzggBaZODACtanHOqZ44m9oviS6zJHqSuhK3VMhE8r4tq/dixAkrTq959O
	 pkibdVSBWd4u+XLC+cXuYCzjRfRseGoHsDEYXgLOgV2DUmLg8rH80Xu3DaZpHdNw5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzhBgeXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7328606A6BF;
	Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzhBgeXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCDC1F01D43;
	Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625811;
	bh=V5GihsEemIEYDlDlJMDlyblfliuGhx7hwYVeqh0i1O0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AzhBgeXH6T9Bna04k8xnNCmx9Ol9cU2oGoJ7Zn559gt7ZlzVvod7uC2EAjTad22S5
	 qSArGmVozejXLmZoYXCfH0rkGonyuFq1F4ZBUjC/XQtPcDhfagYYfW4q0TyvJOUIbj
	 24QLKTx5sWeUmL2CncidS9W3yanNQI7LIre/x5Yvo0SBNoC3n980HPN17AYe7GKY4U
	 OgGJCUWd0R3VKYT9eVZpXAOfAPIZN+FpL4cB5seobA8aM8Tlkly9UUU4BwJ82N8nUv
	 cmSrSMxI7uCN4V+bKo230plbwWxa3X/kDa/Ke8i3EKbKvPzXbXrlwcx9SpY5Ps+CRN
	 FcmLvRBkM5YmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB4F392ED58;
	Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: qca8k: hide multicast addresses from
 "bridge
 fdb show"
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762581002.1942103.8431435406133466346.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 20:30:10 +0000
References: <179707898833.2592380.187092426537116975@gmail.com>
In-Reply-To: <179707898833.2592380.187092426537116975@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 12:36:28 +0000 you wrote:
> qca8k_port_mdb_add() loads multicast groups into the same ATU table that
> holds the unicast FDB entries, with the port set in the entry's port
> mask. qca8k_port_fdb_dump() walks the ATU with a NEXT search filtered
> only by port and reports every entry it finds through the FDB dump
> callback, without looking at the address type.
> 
> As a result, every MDB group on a qca8k user port, added with "bridge
> mdb add" or by IGMP/MLD snooping, shows up in "bridge fdb show" as a
> static FDB entry of that port. Running "bridge fdb del" on such an
> address goes to qca8k_port_fdb_del() and can remove the MDB entry from
> the hardware.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: qca8k: hide multicast addresses from "bridge fdb show"
    https://git.kernel.org/netdev/net-next/c/88d6fba86ab5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


