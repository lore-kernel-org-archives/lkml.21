Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094022;
	b=uFL1FrSfcmB1lRKN5A7T6A1YQbvbufhP9AlAIQAVMuUC9z3bgxoBAyiKODsvSJN8z1tA
	 nLm0mRBnCtO/+42IGGKQBgGANlP+euKYzrUg6XVb6CXjalaKbV3lVXnqmXzGMLE31ZNlg
	 pw8+eystM4VqQI5PyCMkjeUWeUnP9mMo9VJz60+W/ld3F2gEW9e7bY0QwAO12oJYC7uI5
	 w7C36CfPBM481pfxutnGMLu58+ySrnmf3MJNx6njbEUTiFT+qVTCzobU5J2WhqX7jeofX
	 7itIFb3HmKH20joulyX4w1FdnYVsYFgIbJPryM6BA0FM29frZya1FXtR4NbnspHFa+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094022;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=X57rjat6X3p+onDM33GqimKictXPtBMfTLDVhn3IdC0=;
	b=Lm7tfeGZm8AbRfFvPsE65l/84bNs10G3Y4ClfIoV3GXe7fxUkLEXUc3T5IPoJBI2Z4X5
	 xHG9Qfi9qG7TMI+fwJHLyRqgFN6fADbPAEeN6oPAiUMMFv5lSH92xfoExj7iEck631R4b
	 o7/w/CRx4L44De1qdFZE3KG0ih8vkJFFfR/Qy6kLa0+nxwqXsQolqzFlAVmgFEGQEjvHl
	 3CKtwwUChIcrEMjRav38QUlU65W65xCHeFvLObUrAz3VQyIo5pK4mC99IVr3MCBEuYHC4
	 GiW5kxmukG3HhcHYvbX/h6aQxRLc2D+t9jWzJqhTqnAfUOE0C5tCgeAb48O0oWlOOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1W6nGsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317BA606A331;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1W6nGsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDC31F00923;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094021;
	bh=X57rjat6X3p+onDM33GqimKictXPtBMfTLDVhn3IdC0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L1W6nGsy9LKaiuwOo677xpWGK9nN9ifnFcpP7hr/ScUtuPB9HYJN9yI2OVu2b0JH0
	 DxTamQmJfugnaD+t0Mt04uNKfJLnQRVTH++tTaBesRuiqM+YKojAQ3m4+q2Y0SLJkv
	 N/o8LS3A9i4tCZtIcX82DVaMFIbxZy6RGc8WDHBJ/IjJYX0mbFD0n7ElIHOGVGRaqP
	 5Kz1s01aYCVZ9VDiXNzFtVFW9hhi9qjQ2jjv2nCR9hvTYLbM5v0bD9OWWBgqLwvsRs
	 bhdPVrsvLrOmVXLCqAZos5yC4qGFeqgZnjQc4L8dKRcfWAjsQvM97BVQkuccndrwZO
	 gq4RYhJNyE+Xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE90638068C0;
	Tue,  1 Dec 2026 03:00:21 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ti: icssm-prueth: Retain port node references
 until
 remove
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609402024.4152033.509373486323324758.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:20 +0000
References: <confirmed-20261105-26-ee6bb3813c44@gmail.com>
In-Reply-To: <confirmed-20261105-26-ee6bb3813c44@gmail.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: danishanwar@ti.com, parvathi@couthit.com, rogerq@kernel.org,
 pmohan@couthit.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 00:31:30 +0800 you wrote:
> icssm_prueth_probe() takes a reference to each available port node and
> stores the nodes in prueth->eth_node[]. Those references are released
> both at the end of a successful probe and in icssm_prueth_remove(), leaving
> one excess put per port after unbinding the driver.
> 
> Keep the references after a successful probe, since the stored nodes are
> used during teardown. The existing remove path and probe error path then
> each release the references only when they own them.
> 
> [...]

Here is the summary with links:
  - [net] net: ti: icssm-prueth: Retain port node references until remove
    https://git.kernel.org/netdev/net-next/c/48566dcaaee0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


