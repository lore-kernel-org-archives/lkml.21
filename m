Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598465;
	b=vcekaMoIucZIeQ+XZAdANYVB3CglgmP6jjB56+A6eQ+XRZlB+uOCijA3QieJKefI6e7T
	 QPOqafm7MM7dOHup3k+pS3FXZnrpVJplPpeKchMEBfv88GYOeZRH/lTZIVycRhpMr9MY6
	 STjma5oJ6NGKC0SozmdyKatYtiZ3cOmlyRp1WyW+m8BWY35mQtXq5rShd8vFiC50Q98Sp
	 eGCTCKglkuDbwvXjZtHVcIhcYafP5Gxnzl0vTog3EC6nBASBEuqJetfjQjokHvlXKcSp9
	 UMDFFMYJf6YQEfdJWUw5wuWs1paUfBI0bsMbsCgh4aO2LvvjYa3x0oPGuig2C1c3O6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598465;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yKSHtNUTYlVegtGpIs/+oTSOlz13RCA/uwBYbPrMIOM=;
	b=AYSStbjU+VZgJ5xQ1CC6cl4aeO5K6SIvWubiIiomKI6BsFDmi+SBXwQl1FUOc1Ctl8HP
	 4kgCyCem8fc16Ty4LtiLjy+LjnpjMRLv8EAR92yczkp9MzAuDBSzoTavnMzUSXFC13mKa
	 8gMNlOOwsJl7lHU5V0dqtTwMzRdKybW/nPnij7H1o5l4tZlkeJhTEa9FdIInVTgmTfzWO
	 nzBPMBlM3iLmw5p2mwdLbFK4yqLeLL/pCxEQoEHhQRgq6BOxMv3n1XxE0EdOlCTkptkQb
	 h53x8+AH/vlENImlK5D6lhOJNa8OWitt9OjWymXhHOnch3shTJ7zb7oNomZUTLvG7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRGF5gJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36DA606A689;
	Wed, 30 Dec 2026 02:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRGF5gJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9271F000DB;
	Wed, 30 Dec 2026 02:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598464;
	bh=yKSHtNUTYlVegtGpIs/+oTSOlz13RCA/uwBYbPrMIOM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VRGF5gJFRPXtSk9JO5kEx0IphLEpcJG9Vc+bBQnotqXNjvdceGt0N5jdLAqy1NAWM
	 GK0uj1eZpAqFyM6v9jt0qOgjMb1hzvDchDtPnd/GLehcqz6XfS8J7yiV5+1MHy8JdA
	 2WWs3qFeY2V5mqXQRaykt3d7SwGUXjjPlAte0Sb9z3gUFJJmHS1kq/BSv7foXlDKZ5
	 GgNgjlgVUT280cANhwlIBYZVsV41IHalKpzk52Z99jy+4S17Yxcn8A31BdH4wmBk36
	 rlJX0mPS0NxsXfVXzahO9+bA/uyRGMqYyrqhjBUDz3vUzopxAaf3+fK0om6j9/RyqM
	 OI3qZo0cXJE/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CD4380820F;
	Wed, 30 Dec 2026 02:41:04 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: sja1105: clear bridge PVID when the VLAN
 loses the PVID flag
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846329.3146947.10226434422834121889.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:03 +0000
References: <20261222-kbug-l1929-v1-1-35621a8c849c@illinois.edu>
In-Reply-To: <20261222-kbug-l1929-v1-1-35621a8c849c@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: olteanv@gmail.com, andrew@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 f.fainelli@gmail.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 17:28:34 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> sja1105_bridge_vlan_add() only updates bridge_pvid[port] when the VLAN
> has BRIDGE_VLAN_INFO_PVID. After "bridge vlan add dev swp0 vid 1" drops
> the PVID flag from VLAN 1, or VLAN 1 is deleted and re-added without
> it, sja1105_commit_pvid() still programs VID 1 as the port PVID. The
> port is a member of VID 1, so untagged frames keep being accepted and
> forwarded instead of dropped.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: sja1105: clear bridge PVID when the VLAN loses the PVID flag
    https://git.kernel.org/netdev/net/c/d033238841cf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


