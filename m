Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395206;
	b=BazONGNn/fUL/svOg2OKimCJ90BlsHBBJz8uRjZrIykaT7CROLUkA/QgkbY4MBGsXs1h
	 i9xQI08hln6++nNOnN5ISrxW+en+SLxjStsA00eiBeTPrUu4sB7ENLZZiSh1OXOYPf3/X
	 KEBjCd2NPYEKPFYFyeW/m7g6Nfl1BgtUKofXkDpGfyEA1IQeFbcF3fDHS1jzyhY1t/urf
	 D/7FTWMb3VVAVT66M0vDP2pw3eFd+reJXhFUeomTP6X86/j1dzXLEt8cUGVlXhBPYdQCW
	 ROIp7U4RDlI2wW64gbSX2kZlif2k94BF0BM85HkicOuDsJLGQ3ZlgPAejpnrrtm/0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u1vRXZ3Qoj5pdlpDf3APMU/nRV5+yOPikXQsACn4tOI=;
	b=xUvlwuKSPIwmXWCDDXP2vcdij/wfWv06PL1m7sjmaPn2+BlCf4jepxMJZV5V5VGQg+BJ
	 yBH8Xr/aFniRPryDWBj7fBAjTdz8H+WsbxEqHyk0DfRxHU27eStgpKwhFuVOO1u5N2QS3
	 jFATNqLgMKwxtjQiwyNHtsJAs/czm4Ci2aXD+1jDTcfzQjy2BImtaPb4w74LKRKsE6+Nw
	 SrA54Zv3g1pKLsBgD7fEDwK2+K5HvIH84j4SZ8OASbYRzs5mwejqgJB4nGfp+ZuR30CrS
	 hlZLSSxrjjsFZPrkH36sambbbuLn+GvvNTT1ZjMBn14P01WTwX5CTosEpJAqocJoG/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPnlscJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484D3606A322;
	Fri,  4 Dec 2026 14:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPnlscJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDEF41F000CE;
	Fri,  4 Dec 2026 14:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395205;
	bh=u1vRXZ3Qoj5pdlpDf3APMU/nRV5+yOPikXQsACn4tOI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iPnlscJmeCdBOltjfUTLCASxOPkWdEZKvqzzDQ9EVnv7fm9gmBAObH9YV1BkJrn8q
	 k8RU4rya9LqMpsKuYr6XCH7hJEj4R7L5AV58OrL/nktYeafE3Wc04PzbR8tfoZC+9+
	 sxnTrOm6569TUCI+9FjWFa9+Fo6Kb2lziHQ8lyHv+jXisr/MaumIDqLLLTq+/jQxWj
	 m7O3eK3OcxNb582TQak+/zfXrZVb40VY45UoLc9/8uXqOTL1VWYhH9/yf93dCXZ6JB
	 tpjv0jwlqQL8xOeXOMOJXpqmv0lxUapd13H+3FAC04OdO96I1r7CII1Zh3lW/8t3MK
	 BBSpA182BvO7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BF73808236;
	Fri,  4 Dec 2026 14:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: pktgen: hold if_lock across pktgen_find_dev() in
 __pktgen_NN_threads()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179639520465.1200467.16958990561986403801.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 14:40:04 +0000
References: <20261126090445.1523-1-luob87709@gmail.com>
In-Reply-To: <20261126090445.1523-1-luob87709@gmail.com>
To: Bin Luo (University of Electronic Science and Technology of China)
 <luob87709@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 17:04:45 +0800 you wrote:
> In __pktgen_NN_threads(), pktgen_find_dev() looks up a pktgen_dev on
> t->if_list under rcu_read_lock(), drops rcu_read_unlock(), and returns
> the raw pkt_dev pointer without holding t->if_lock. When called from
> pktgen_mark_device() on NETDEV_UNREGISTER, __pktgen_NN_threads() holds
> pktgen_thread_lock and writes pkt_dev->removal_mark = 1 outside both
> RCU and t->if_lock.
> 
> [...]

Here is the summary with links:
  - [net] net: pktgen: hold if_lock across pktgen_find_dev() in __pktgen_NN_threads()
    https://git.kernel.org/netdev/net-next/c/d5cf954cebe4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


