Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017007;
	b=BksfwkOSonSfK5fXe+AbPv9UwzbKAfEEi3q9T8Iz2pRxcfAvskp7J6T/giVenbcm2yiO
	 p2pMqKxIiDONfiZeDp1b4LM0dLnsExRMooryhQJ6v1DznqdyOtvD41PszsZ2BNjcG0lNM
	 /EIl0rdCB2DZJnvpPKlK1Bg6Kr7SAUZoHYsvqC/tIHtfFZ+LMx6JPjg7FA2O/7GMYWQgP
	 upSQDyaEE7WhSdmgl+Uq1OwiudrAnfquMt72tAS8B04wRFhdkYSljhM/gScYyRzIk8Y9s
	 g0HXozfOTkmQdLRJBTm9AtHNN3IeiVwZoz7Jb3lqkJtrkrb89zZJo61HZZVGnQuZ4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+f0ganFyypKLCjzSsADbD4uqy7UY240jWcjsSw0zaaM=;
	b=eLL02Sei8/iq2bxawEnWRkeQrmjQctiu9W5UIx9rAVlwhBXHiCDCUNIEUTDthlJ+0jCG
	 dhrECM30ThUYeHC00hSPksTxLJkTmWDoVftyGr6YFYT/pkMXhcc64joKkIoB6kpI1A8E9
	 eOKRKtc633hWOhGC1W8eeSPetClQLhx4HFf+sH0tMiqDG6qS7v+wSMHR1gpAkepiXdT9p
	 LlkyMX25Glskp2rM7SzW27R79k+mREO1Sh4c1BvkUtEJJWZxWtIbOPZC1+hEPOzfNwGKm
	 NXLHktjj7icoyCntz9sJwj5SCVI/f0GtCVvarnTeEDSeavWu7sFFhXyJR+6lyvFpN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OL+abJGp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22271606A31A;
	Wed, 23 Dec 2026 09:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OL+abJGp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB741F000DA;
	Wed, 23 Dec 2026 09:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017006;
	bh=+f0ganFyypKLCjzSsADbD4uqy7UY240jWcjsSw0zaaM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OL+abJGp1hC5lrPK+PrQtYJvKsCiBats9qusegsc59W02469L4cjUN9VJz1TkXPTH
	 e+BhVb3EoZ7SgVDJP5Iva3EfLm4Pdfcu28ZdRGj+BitPnPOtJK8ie+DAom6EK3fP2N
	 oSI2iL3vNQ2qEX652HTQxmsecXesBdeqWGJi3xhek0jy8edIFhIuliKxzLOOAmQX12
	 3DRswOfGGQTBkijdZ1G/9E+44sRjwuHJEZd8AMkPrnXVvbsUU8PvS8SIAFJBRSDlV3
	 V6AMRCcZFb+otwbajBkHqWds78ENjfhr5DSzSBeICE9net0u1FukoCVXByZuKnwe60
	 E3zou7DTwwJhw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 724B33808236;
	Wed, 23 Dec 2026 09:10:06 +0000 (UTC)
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
Subject: Re: [PATCH ipsec v3] xfrm: use cached offload ifindex when migrating
 an
 SA
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179801700497.1594347.4639656602158660619.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 09:10:04 +0000
References: <20261215151413.1253082-1-jianbol@nvidia.com>
In-Reply-To: <20261215151413.1253082-1-jianbol@nvidia.com>
To: Jianbo Liu <jianbol@nvidia.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, antony.antony@secunet.com,
 baijiaju1990@gmail.com, jjzuming@gmail.com, zzzccc427@gmail.com,
 ipsec@lists.linux.dev

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Tue, 15 Dec 2026 17:14:13 +0200 you wrote:
> From: Cen Zhang <zzzccc427@gmail.com>
> 
> An xfrm_state reference keeps its offload record alive, but does not
> prevent xfrm_dev_state_free() from clearing xso.dev and dropping the
> device reference. xfrm_do_migrate_state() checks xso.dev before
> xso_to_xuo() dereferences it to obtain the offload ifindex.
> 
> [...]

Here is the summary with links:
  - [v3] xfrm: use cached offload ifindex when migrating an SA
    https://git.kernel.org/klassert/ipsec/c/55cf26f410ce

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


