Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745421;
	b=KUbsoa9wQRiXrVuFZxMKKPC0KPhhLzNcy2rMTB1xJJvLLmw0b9Jg1dFfDZn98yYAp7sl
	 ryfy6wUOwYNaPQ8EG27FmEnLkdQcdfQrx8zyJrSlbmuO/+LZYRxtkhmb+5D9brLeqoK8F
	 8CdHBgmAiqccf9aVIr2pqtR0Q3/PSiQ6cDz7rGEVq7ZcVXAqK8eyv4yssBust9Bia+R52
	 tfCXRPdZh/9QmX4GwKz2JRtji5Bha+4ReJMvey1+i9OZFzeEhGQynaN1J5h9wcO9jcquy
	 lwvAQT4CSvsvmaV0/kMrjNKAwk4FOUV+H0ZbML4fEdDe07vXbqqdqWXA3/ecXAPGwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745421;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=UCeaxjX4JDC8Fz5mKWKreDX9w3a5ljJalp5enoOziHs=;
	b=VFqW+wOZa+Xn+vN8KjJre3eLyY5zjLxyPJAnhxowavuGeIXyCmy3RuoxpHQgC4AbI9c8
	 t+jaD0YFfbwsrtCAylvEIom1yhvZJZyawawQl1xmx0cN/SrnsOLFPb4wMDIhg8BMFKccM
	 5IVH6kcmi7evewGKTgXFb15nqMtq41ef6vp0xySCDKSIYR0DttLtkK7rypDitCpdHaMxr
	 XSzVMFEJljE8StGNUgVgW1tlkc9sVMBmdhzYjmPJpztR5Ax95r5C0HkYeO5aAY1w40+b+
	 vZSvKSD2T5/WNFW5EbSngkGoJr/IlY8s7JF1wRACVSn7sgwEUIjoAu9vHPUypXgWZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+Hj1B1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BAC606A6A0;
	Thu, 31 Dec 2026 19:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+Hj1B1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0961F000D3;
	Thu, 31 Dec 2026 19:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745420;
	bh=UCeaxjX4JDC8Fz5mKWKreDX9w3a5ljJalp5enoOziHs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g+Hj1B1IHqSoUK5Q/j7fnd6Nw1SEH4QAQWw3I7oLwAGsFHhLuoFV/wj5pO2sIp5VW
	 Xw7iRV6ZCFGvuE3HW93+0C6fsmLTxM4vWjaYE9O/SEa/Rqu3pRHxn7DiqMvbDEMwTm
	 OOo+96F9OoTmV3ppCvRDFnHpU2wR5sr3pLFiOSkYABOJNJM1vTs+S/ZE/Rkql4nJx2
	 Or0kY6gETrbYQQteelAS0Ya3JiypT3ZBlTgAyHXf/N/6M1GNJg92Li4MBVBdZB7aBe
	 ufDk2dUot5gpJ3AUeIOdU+0hfXjm/MgIaDL5amQjY/GNziZ/GDEw3607n1DXfOfLRL
	 D4sboiSj+u8Ow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C45380820F;
	Thu, 31 Dec 2026 19:30:20 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] bnge fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541927.4157065.841648625503398518.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:19 +0000
References: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
In-Reply-To: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 15:58:28 +0530 you wrote:
> Hi,
>    This series fixes a few RoCE auxiliary device bugs.
> 
> Thanks,
> Vikas
> 
> Dharmender Garg (1):
>   bnge: detach RoCE auxiliary state before releasing it
> 
> [...]

Here is the summary with links:
  - [net,1/2] bnge: Set the RoCE netdev before adding the auxiliary device
    https://git.kernel.org/netdev/net/c/af611b44e71c
  - [net,2/2] bnge: detach RoCE auxiliary state before releasing it
    https://git.kernel.org/netdev/net/c/f826f3ac1605

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


