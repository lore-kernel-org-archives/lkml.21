Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653009;
	b=3IfLcsaruicOM1Bm9lZNzSpomQSkKSVeXdjtJCKnpR1Bp/AzHrwEOf7nzvhXkINIbjnp
	 DswyZn2mmsc8zaULRW6OrkMHOYv4fAtHtuf7S2H1FBFM6N9DvBQxMgi4fVtMqIb9pdjvH
	 eqoLzkMX5fExLJc11kThJyuG4SOSxtREQlw/0NbWMuEofen+M+U2IVhy8FRPGj3cijFAS
	 Nh06ZSZj/I8xbGt7cSENJj5MP0R/czgCFcv/6qVHfQCAm2Z8p6AmTysjlyR5G1HjqFOba
	 cLp07t/TnTEEr7+jU3zrYwIK8mfYdXOIuXHs0xJX7L/xJgUyS2LfpZl9zzIiuHBT46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Opbxbb6nLQy6pKXhKSZHmHhWE/MI/UGnQJGuLMFaDqk=;
	b=kTjb6RjVYGDv2T41hl9CIKqvQ9hP1RIqz8jmeh6/QekGUAc6/tXNFxEoFnhDVRU7f0ku
	 DDS3BLjf3B8MYtjJwrMTG9KkNZT2gTiujBKV8plmurAWFnBovBP3vCAcIuD2q6ozJFqke
	 43SlyZOjX/Nv3wGUXOTtbRvoZquAW6NE/9rSKVhfMPqUGPlPQBHs2hxVGS40Kekej7kqx
	 KWq75v9B/NTDQhPanAXxx229XAEdfFcEQgZ/CSZb7tF6OsHk9tHMz1TLTPQ2G5WV+jB1k
	 Vst7Tpy+loAs9B2DsfKZlf3uJiv3ZYUkv/Lh4Hq0eFI82tKq27NyC0xkX5A13cm5A4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtQxOknf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B9B606A687;
	Wed, 30 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtQxOknf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7221F000C2;
	Wed, 30 Dec 2026 17:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653008;
	bh=Opbxbb6nLQy6pKXhKSZHmHhWE/MI/UGnQJGuLMFaDqk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NtQxOknfwh5PXrkTObm1j1IJsUwSxpTBtS5CLgolclmEEzqV0R3sE7xYFVsa/DPnY
	 rFpo8nwrdtxym2cSFzWoJaB0D33oL3zOjUCq14smiOF79qqQ0PWR8vJ/zG5l1i6LyX
	 a2m/B51l/cGcR30hNO2Hwk/HE/2yLm9jo+uxtE6AZph7qYZi4y3/aVoEv1JhrRJ2yC
	 /h6KGXA5hy5kOZSmyDBumF7Tky0D6U6iB0aR02Xzaf7cJ7cn52gaCZVC80WekEaKVi
	 NlV4xOXrN2Q1c/G61b8DceVLZ9KwRXUIK3AVVTWfE/tUiS8pQ1m94FYoaY6+HGAT7K
	 qkSrGLqC+l+1w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C9B380820F;
	Wed, 30 Dec 2026 17:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/tls: use test_bit_acquire() in
 tls_offload_tx_resync_pending()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865300729.3607860.6829556886819054892.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:50:07 +0000
References: <179810094456.2581819.3222112025408634918@otcaix.iscas.ac.cn>
In-Reply-To: <179810094456.2581819.3222112025408634918@otcaix.iscas.ac.cn>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: john.fastabend@gmail.com, kuba@kernel.org, sd@queasysnail.net,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, jiayuan.chen@linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 08:29:04 -0000 you wrote:
> In tls_device_resync_tx(), after updating driver TX resync state
> (such as next_seq via ->tls_dev_resync()), the core clears
> TLS_TX_SYNC_SCHED with clear_bit_unlock(). On the transmit path,
> drivers (nfp_net_tls_tx() and fun_tls_tx()) call
> tls_offload_tx_resync_pending() before reading and updating next_seq.
> 
> tls_offload_tx_resync_pending() currently does:
> 
> [...]

Here is the summary with links:
  - [net,v2] net/tls: use test_bit_acquire() in tls_offload_tx_resync_pending()
    https://git.kernel.org/netdev/net/c/750d641b34bd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


