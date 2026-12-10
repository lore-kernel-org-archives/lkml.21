Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869808;
	b=ojUdao42UX0t26f4+ijRPCVLVjA1I0WrrHDyLQ/SxkXFaFh1DL9Ux/g/1c9+I4/D55SP
	 eL769wTH+chHQInxcHDwjq/IbyhWtSWehkKptDbsmMpn2/BJ+95/1wlT470MnCtdiSj3p
	 HC2b815WH7cMDcQPth2vGohnuic1N2zyRC7lfYK2bZM4S4R4stVoWU4X6ssm6bfuPZaZJ
	 D55vyJuVF/lKm49pEzVgDbaFQtes9bC2L9kizGjgZiuwALwcIUZujve9n/INxD69uAiz/
	 U2qkO9XT0Da8VNJxkcLyGTdrbjueZcPkp3UtkaR8W3NQaOda6usKgTD8LMcLDxdS+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tJFwaY0e5970dqOm3W2n/YCDHwpbCUDbOim34pP5oyQ=;
	b=3wwLNiHyqL1VKTgAV29HiCJqNp0l1S00WqSocPUBtMTZBMaZ1Mot6iCmbImw4s5+6vC+
	 3wK1wuig/qVy+GZq//rqz6x7cukU0y/L04U/DmRfF+2up8D3ajjFqTlNROxK93vywyBh+
	 f84ksxgxeKvRql7LYOK1V91zPupUEnKj8ktNaOqQVaJtWcWXjtl2+AYUDsDxpoXRkIwN6
	 LhMNHzfRro1YOcHPMw8RMl3PXtzdW3NQ6E46nPfLIE5TKoWyRYUPXJ2qBmWuL8o/sY5oZ
	 gQSJqXYV99nEXk7clyF4hriGKCsRaCNoW0nLs35NPbMO4CH/qgcMcjZA9ndETdrJrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbbWpHhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C364C606A681;
	Thu, 10 Dec 2026 02:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbbWpHhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F571F0092B;
	Thu, 10 Dec 2026 02:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869808;
	bh=tJFwaY0e5970dqOm3W2n/YCDHwpbCUDbOim34pP5oyQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IbbWpHhKMLhfm1dWZ08RB26ThlQmP+DtBhTuha0ODGs7IN9MLd8TKOdCe7jb6YMj5
	 ooclwtZAnE32O/mpgaECy7Pffw3mEZOc6JsLVz9rgIv/8hUFVL1ZU/Jjlg2BBBnUIM
	 DC4GlRjJDdwLhe4KkaShd0atHXYUdEedyEKt9aARmkxmUaqHO+IKl7i9dttuqGN8rG
	 KwN7XQ5WhKS+Fd936a+UZkQJ65oi0fDbzjihXMjHcNF0AfWcj8SHi6ytlTcYBc1cLm
	 l1xkPyF1FK8p8Zh1AOJAAy7V1Kd0tIMzIqdl2+1Znoy3yQXZulrJQdDBp+QHto3DGE
	 lV58fHVIEhPPQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AAA380AA5D;
	Thu, 10 Dec 2026 02:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net] fou: unclone skb before changing the outer header on
 receive
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686980690.2773679.13939058346858856029.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:06 +0000
References: <20261203100311.50445-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261203100311.50445-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuniyu@google.com, alice.kernel@fastmail.im, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 02:03:11 -0800 you wrote:
> fou_recv_pull() and gue_udp_recv() shrink the outer IPv4 tot_len or IPv6
> payload_len in place. If the skb is a clone (e.g. AF_PACKET or tc mirred
> holds a copy), that copy sees a wrong outer length.
> 
> Call skb_unclone() first, as xfrm{4,6}_udp_encap_rcv() do, and reload
> guehdr afterwards in gue_udp_recv().
> 
> [...]

Here is the summary with links:
  - [net] fou: unclone skb before changing the outer header on receive
    https://git.kernel.org/netdev/net/c/89ca1693647d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


