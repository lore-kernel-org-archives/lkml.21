Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863812;
	b=l76EdknFuG1XMLZExTWzXeuA95dgVCbH3Lb6932nMyK3huu3uDS93hosKUPpRDzRJmbS
	 16ncfQVKV9/7Ows8uCWQnlvHRoVoAM8C8caEyJ3x2UZB9lrIio8yMuSOAHTaLcqZ92SNj
	 2KxVjXg3HnttJEsgFE/20rnC7Tda2ClM2msfW4+zH1Sq6QTU+hikQyrm8LepuHXjE1KWH
	 4VvT3N1atjN4PXS0u7oTNpoFHPyUpPX9AXTihuRpLmfxDBTfiMzmZs6IvcCGKNGEOHiz6
	 /u2b83fjd8JKH8TahqvTgclnPVhe18g/KvROzjarGW38ATRjdJKnASwA1HdpOfbdWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2V1OD5WMv1dM5vO0taCEyyFfxyZDzNoj4hNMAFQWeBQ=;
	b=2E0gvSzT0TViZx7a4olxITAp2Pbp39DyQLBwHNGyKyJfa8T8p6+0gNxgjTfju0xs6xvC
	 bmpLQ9+N9PDaMoNTAYiSAZCs8CvyNuZjnTDab8/r8hJcCltCV9R6OTfsvXoS0iZxqxcaf
	 tJcmJkQIsQGn/YC1Qa+6kI/yQXbJv30ZCBhU6vTdq9YIDCl+5O/6DUNf/lrRCPst+rNfX
	 vS4QEW0r4OsJImUQ+3odFbpbAzbfjS2jvSlcmc3KOyEJGLjCg81+/6fS9PkFHMBVNDe45
	 NF8WUPFTPn1OBl+YGu1AW2vKFJ5iL8hAShbbSM9kDb+wIew1bb2f2dJXzbIy5mFw2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIYxXR0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4905606A686;
	Thu, 10 Dec 2026 00:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIYxXR0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 638591F00A12;
	Thu, 10 Dec 2026 00:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863812;
	bh=2V1OD5WMv1dM5vO0taCEyyFfxyZDzNoj4hNMAFQWeBQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jIYxXR0m3tztVjmXjVbs86Eq+HSk8ArWOa/molGohwW9KJRa96WRrdYXyeIVhr00n
	 A3ubzYVBiAXNnsZver/0Tmo9EpmxyWdSKER6ewEHMIrJsMGXq+/1CQna/4vBszNf+S
	 I1cz5p3fXAHuS87BAq4AUyhLXiOl0JTEoFP7XEfQk9yQ+rbg5ML5V1mjBhtGRYAl7B
	 +TDPw+jCtFhhKJDzilSp9mpVN0HKLQv+0Btc2qxb26dneqY9Socx8ZBsU3rLItNllU
	 rgXrKoBpd4uMW0nPq2iabk58dNRH+YEdTrDsGnSLgX1oEPYsiESznQAtvMlMzrMEEW
	 hef1orwYm8uOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C33380AA52;
	Thu, 10 Dec 2026 00:50:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] mlxsw: spectrum_switchdev: fix wrong list
 member
 in flood rollback
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686381090.2730711.4787324184524741714.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:50:10 +0000
References: <20261203144011.1711984-1-zihengw03@163.com>
In-Reply-To: <20261203144011.1711984-1-zihengw03@163.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: idosch@nvidia.com, petrm@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 22:40:11 +0800 you wrote:
> mlxsw_sp_bridge_vlans_flood_set() walks bridge_vlan->port_vlan_list via
> mlxsw_sp_port_vlan->bridge_vlan_node, but its err_fid_flood_set rollback
> path instead uses the list member in
> list_for_each_entry_continue_reverse().
> 
> Because mlxsw_sp_port_vlan->list links the entry onto
> mlxsw_sp_port->vlans_list rather than bridge_vlan->port_vlan_list, an
> error from mlxsw_sp_fid_flood_set() causes rollback to walk unrelated
> VLANs on the failing port, never match &bridge_vlan->port_vlan_list, and
> treat &mlxsw_sp_port->vlans_list as a struct mlxsw_sp_port_vlan entry,
> leading to an out-of-bounds pointer dereference (kernel oops) or an
> infinite loop.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
    https://git.kernel.org/netdev/net-next/c/8bba74c28c7d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


