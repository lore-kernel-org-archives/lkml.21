Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273406;
	b=2lJzue2BdhsAHL+pyv42qCOgvoJoMPoaGlAJdrAZuXTakqLfJ1KEuIILFJucNhwW9vxD
	 hNj9LJgw1aSqZ4mmJpcwgJ02tUJmuUHtmKR974JgKj3f2pXMQamAJX6ViuyZlwgKOFbPF
	 SF6GlP3vU54zuThn/VEtrq99lHofTJAGgsIpoSMYskN8jVaBgl+teJ79nmiFEWnu6AvfC
	 6YNxxRGnahfjYxWpz7o/Yp8N/QrJtOslgePu4J6s3srNY46HqKIQUm3XJKfv4oYS8L+sp
	 5jWd0ufLIiQhtbaLFqH4eSMyY379k63PtM1MLzTByX3Jl3Ks0WMj+0E6N6DTKL41Hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GM+Ta2KqqRJ4zBWMNuO8YxZ07yeH/34CDp4dVlRcaCs=;
	b=1utO5Uw4iq82biSi2vfzR2Q5BTMC2yU6RN0S8inqR8wc5/LtYn/KvxaUnNl1Vjk+ZJxp
	 yEuRJyYm6pbYObO/b3k9zB+muVUsBR4GPAumdvOSAv662AljWJMWvqNXL8S5vbocgtWw8
	 7EUvUipKzRoA2fjnzluyFbc3SpI2T2Zbw8psYqyMvBCSUJyQJzUcMrNqVCDn70w7T3e5W
	 8ZK4aEuz0xfgDbesdcKj873ezkEXiq2Oz9S/Zv3M6xJ6INzIx+0kdtVcTEJNnHa35sExd
	 KuFO3OSJPUaBOD/w4tjCgjV52SLXpZ8mGW3AxU6vn/TlwijFDuImJnrsviHqc1gMKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVX2PxAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7776606A322;
	Thu,  3 Dec 2026 04:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVX2PxAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C9BD1F000C1;
	Thu,  3 Dec 2026 04:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273406;
	bh=GM+Ta2KqqRJ4zBWMNuO8YxZ07yeH/34CDp4dVlRcaCs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RVX2PxAdMEQQ+zWZCnclICuodLwKob8IECfwfJhTKiTqq3sPTGtN3RFaobDrtcFnC
	 uCOz0cQyInXeBwLaO/uFupXPkRODyv2DAIPyNm9zZR1wqPvfwLffNRfxwo5D2BTC/F
	 Yh+NK+PsKp1zTDNofbneEWIcC1AE5Sqac70dvr0hj8ADC1SoZ9mY9vJYDj5PJZD889
	 uDPMlCdPYdwnV7mqJqnd6z8Hq/7j4sK+VjSyjmMlNFgbQcjUFx+VRnh1mzQTqlrH9O
	 wJi7V96KWZtksTVoa2cz2EgKOyZBOdlBNSQM/zr5Ww5psseaj6WW+JxYRg72EMHFTM
	 kuhOUyigz1ruQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717443808236;
	Thu,  3 Dec 2026 04:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: advance the serial after rebalancing in
 fib6_ifup
 and fib6_ifdown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627340525.2363143.5514163258368622644.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:50:05 +0000
References: <20261126081353.55240-1-ralf@mandelbit.com>
In-Reply-To: <20261126081353.55240-1-ralf@mandelbit.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sharmasagarika@google.com,
 kuniyu@google.com, yanxia@cmss.chinamobile.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 09:13:51 +0100 you wrote:
> fib6_ifup and fib6_ifdown update the node serial before calling
> rt6_multipath_rebalance. A lookup that runs between the two can select a
> nexthop using the old ECMP upper bounds and read the new serial as its
> cookie. The cached dst then passes dst_check although it was selected
> from the old state, until the next relevant change.
> 
> Update the serial after rt6_multipath_rebalance, so that it is published
> only after the routing state it describes. fib6_new_sernum allocates the
> serial with a fully ordered atomic_try_cmpxchg, which orders the
> rebalance before the serial update. The invalidation scope is unchanged:
> fib6_ifup still updates the node and its ancestors, fib6_ifdown only the
> node.
> 
> [...]

Here is the summary with links:
  - [net] ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown
    https://git.kernel.org/netdev/net/c/2ff07dc136d6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


