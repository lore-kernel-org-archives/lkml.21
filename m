Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598481;
	b=NMTPscm9euqCGTXFlWrA1GNdeDLWKp5xxUM9Ybs6u9nx/e7D6FNET5oURq2IWS9yH1Ej
	 V0tNfdey2Ws4WALyNDbIJM7ZsD5mYnXXRfqphK6wpEKEnUL3/kuP9KonqonURd3Dn2pPN
	 3uji2IyrzvZ1/TCVZbynCJqH9yJiMbVZwNoEBd1q2kLxW22pavG5tpIw8jdS4jN3q3iGo
	 s7lCa2oYF8mACANEvQap55D22PhxTF/YjjK4QO97Tu1brbbkfsyptYAxZwpCEWcTQidhw
	 Q16zztdKA98M9gfG0gnQLzEsCJQPzV0SKNE4MEbKkBVsJzvgNmxPHGG94J2/84Tx10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598481;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VV5QyitIBXgiARnPQVuMwc5/BPDq1puQ4x4jVY4OFqE=;
	b=w9uZUr1YGNM49NZg2k0teqTutFLch+9p7h6A92v9byPe09t/sX7Q0ITdWn5KTMY5+ivP
	 sRn5C7f4g7zYEiruN3nFSyWK7m62JyVuaKZKv+iAOPQ84DWeH30VRAi7vhRzz8tvLdpx9
	 mLb5Rijgs0Ir4CgPoKlYvfj2OydnqN1fkCNNmjyQFDJRcYpQdyppV0zMgIGnr50J3Jz4i
	 ipB064ICx/NsJ+zK38ionRGODvY5dMYG7xEcqV2XeYEWweQJ0nvP1ZigJ+Rn/WpyOTvHi
	 vgMY7CSM5fPl3PxpWBxsS0U8EPCaCwKdb/9tZGHUcsHrzY1xQYTR5Y9juxZ0R8TotzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqOWr3YB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A19606A699;
	Wed, 30 Dec 2026 02:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqOWr3YB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DE31F000DB;
	Wed, 30 Dec 2026 02:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598481;
	bh=VV5QyitIBXgiARnPQVuMwc5/BPDq1puQ4x4jVY4OFqE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WqOWr3YBKTPICuIcdEbsbtb9RhLz7sY7XNZP3Rao1mY+R3mwr5wMGUocZxrUnIJsZ
	 SMrxaIBWmPSoJfGZOuunIYpUrJ6mRew+gwDGOCuuwJ4p1f7sW/MPkIbz28cURazmqa
	 b7nfqoQOyxnK7rplbWqpzwJzHoKrvWSbhxLvg6BX0P00Wssztsiv133QXr24Ia7aB0
	 7UHJdRiuolEhahd+mNSCoC4b/jbvkqla7dbvNZwgfpBmjn2X4A/U4W+5EgoF0pSjhh
	 6C0R4MKsk0CAQY8waqiNayHAo3ubN/MszOuZuNrLOy+h/PZRBjGwj421WTMHHzgWHL
	 htYf8Z0TQSwTw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CEDE380820F;
	Wed, 30 Dec 2026 02:41:21 +0000 (UTC)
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
Subject: Re: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847978.3146947.13135706969825069738.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:19 +0000
References: <179790171360.243262.2506138150114285040@whu.edu.cn>
In-Reply-To: <179790171360.243262.2506138150114285040@whu.edu.cn>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: rain.1986.08.12@gmail.com, zyjzyj2000@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 09:08:33 +0800 you wrote:
> nv_set_loopback() acquires np->lock with spin_lock_irqsave() and then
> calls nv_disable_irq(), which calls disable_irq() -> synchronize_irq()
> in atomic context with np->lock held. Meanwhile, the device interrupt
> handlers (such as nv_nic_irq_rx()) acquire np->lock, causing a deadlock
> if an interrupt is running concurrently on another CPU (as well as
> sleeping in atomic context).
> 
> [...]

Here is the summary with links:
  - forcedeth: call nv_disable_irq() outside np->lock in nv_set_loopback()
    https://git.kernel.org/netdev/net/c/721db2d85572

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


