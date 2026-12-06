Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530814;
	b=x6/UheNsXiz8Hba6gCKHhs1n0KfURAlwRw70OdAr/wsX9DSQRblmAsFcWNIhGv9vOER2
	 ZCJrPHtEtfSYF6R3uerngckWI5yaEhyhwUeonIaXI3efRLsL/2OR65ekT7HsqphezzJEe
	 StQcSjfgH33Zt6NRq7ERNchhR42ncHFA35TKIrt/i47/j4OFhBAvPOWHi0Y3lBjjOzW+8
	 O6GqxAFQb0bMwT7vsCnsRngX/VD9bJlp9N0b84xO5yGhjQsFqxIXVkq8hkX/a8PgDi1OZ
	 YC49QHHioIaBkZTircCdPPhyvOsWlM7B8fbcXfr0HMUc2tBQ1HweL2Q5VZsFtAVbjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=n2Kuq43gLoHE3nvv3adLeA4CbTMnoWUpWx3my6Z7Tfg=;
	b=ti7WrWiCVxXrGFa2lE99VBjiponcTcLM2oroUQf56XRnP0x2AITmar+f+7yT9vpNBcEt
	 HgTzxk8iBF2l7pXUv4jiVBialv/FM8eJNuogh83CYxG3GzMoBw3grmxY4wI2D6CWznIwY
	 UMeSgwrckNYydrUzLP3Nail7H4bLZT45+40AVUifmHrQHgeKnuisCpdoI2qsYd4+C+/mu
	 6hs00G3Bve7w4BRUThFfrGWsdf41oL4HDvoRfPZ17OWvg3f5X6Z3AsCC7G+O9CA0G3eel
	 G9YiZflXLDZPS/aiZpaQGTF1HSB8urPEkYdzswSXhmGvjk7Q1Ysl2hxy4DI7TkALIMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zyga3gdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD211606A321;
	Sun,  6 Dec 2026 04:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zyga3gdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E9F1F0092B;
	Sun,  6 Dec 2026 04:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530814;
	bh=n2Kuq43gLoHE3nvv3adLeA4CbTMnoWUpWx3my6Z7Tfg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Zyga3gdNbSCshCZxMpnnNsd/6aP235LslYkY6qe5Nnw5U4V41E9EEXfQjGWMP9ADJ
	 EGvo32nhAzvYNanPeagM5Pj/yzjYXrTFnKUf3gYXuSnzi1Wy5HOimNT9Gc0yUZOXJr
	 WF/nvslKbO0f3Z3oZsX5A0ITniq3DKQxMYaNLcUuNI7OXrLiN56CeA+FrCU29Acu4g
	 X8NBpcm7A7DO38wqU0/RXoKiwovzhhbkoJ6wE3BrpuX7gwuX3WWkUQhFW1CJxFKcN2
	 9MUyDWDQDgcrF4NSCxaHnbOVAN6hj8nXKFGSQ/4TP95M9fZGrdKwdfSOGoG0XNsBcY
	 4xo7yv2YSaM/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ABB3808236;
	Sun,  6 Dec 2026 04:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ena: reset the device before freeing admin
 queues on
 restore error
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653081289.2477196.13766263404559428979.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:12 +0000
References: <20261130000647.1158646-2-oss.patchbox@gmail.com>
In-Reply-To: <20261130000647.1158646-2-oss.patchbox@gmail.com>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 00:06:33 +0000 you wrote:
> The ena_restore_device() error path frees the admin queues before it
> resets the device, so the device can still write AENQ events, such as
> the keep-alive, into freed memory. Reset the device first, as
> ena_destroy_device() does.
> 
> Fixes: d7703ddbd7c9 ("net: ena: fix rare bug when failed restart/resume is followed by driver removal")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> 
> [...]

Here is the summary with links:
  - [net] net: ena: reset the device before freeing admin queues on restore error
    https://git.kernel.org/netdev/net-next/c/93a91e853758

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


