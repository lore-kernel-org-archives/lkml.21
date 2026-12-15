Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295216;
	b=bJsutsGQ6xGEKgSH+Go3/gvMO9o2haRPr3cBWvaia0zHndhmuoWgvLVjWdr7WUu39QOZ
	 KcfeH42FNfOvWqYjzzULTYvt4oG3b1nXs6sK4OP8Wi7cAFpbHLMhA6qWs+vvKF9CfbV/u
	 34RD4Dsug2gW4Tp4EQgm02xqXKqTl8omE41VF2l7hgZXvPnhhtZLxYWezVujtADVfpBcu
	 Q96+NZ4/22pUH+zGXHDqCDxswPEyWZa+C+tqx1IGUmYxgto19eNX3s+TIgtxlS9vJNcLS
	 NpBuTa+eYbwwKdBBgZEkFoScOp+csVNNu38JxH/sqPxC9Qz0Hfc9PBd8vdB5E6s8CiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KebKLjx8kKbKcahnZNZmUwLfLm+jIDKj+LBOmylEnW0=;
	b=ItithK5X/lIHmaMK2az/N6gJB+aNhrN29Afc3kwD4IigoB+rr6KCPK7YrXKf1f20Cwzb
	 qc7oMaIDSz2vEPCYgbA/YnoD9fdTFxjMlx1kU4oV/+KknNrJH1tou6GzZH4hOr8BfKtbL
	 vyBhOMEn/poZDVLrgmxR41Mr4s0o/S9+6Wbq7u3DE1KP7MSahY6ZmBPsc1l/YHk3MHYdE
	 EakabGXseZ7xBL9A3ioCWdcwp/bcHTWhzbPDJGq6tgWZx1tBoOLSiJtkKXjX4unVvLtEZ
	 DRSzrETLfSKG7RDv6MJqcHt26iBjbpYN5Y6R/LtpKwWyBYqYO1Lnm/IWe/HpauOWiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu0bbe1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FA4606A31D;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu0bbe1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261971F00936;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295216;
	bh=KebKLjx8kKbKcahnZNZmUwLfLm+jIDKj+LBOmylEnW0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hu0bbe1Cd+6pGYhHNC3E5m80ereNnKtvh1IQ7BETAmT2nB2b/F7QpYULpyaas2AkV
	 5pdL63xG0fMBka40S20sUIdG/VL2kaW1gtOGCA6RA/ZcMITWCjzTiscM4q9dc8jw5R
	 fXyJWZE7B12GuxjSNlsxBKyQOb1MMIJduyBEXg5rkd+1E04faKl3UUq7ve0wVy4rNI
	 MaIlKpt8jV2UhKAsvmPr7lt0acgic8O2ihZo0fdApBbnW+OlmWhP4oazlyrZGAcjmO
	 UZptYeJZ21JfqXvkqTmbTljxqAaAnE3TxdJdzb0Qp/QgKz3P+zg4VnwDHyd1RfXtna
	 CAufAgi4WVu4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9C23805DAD;
	Tue, 15 Dec 2026 00:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729521465.3760603.10530168856115277146.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:14 +0000
References: <179665763555.1182088.8020433850367911296@gmail.com>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 15:33:55 +0000 you wrote:
> mt7530_port_fdb_dump() walks the whole ARL table and reports every
> entry whose port map contains the port. Since MDB support was added,
> mt7530_port_mdb_add() installs multicast groups as static entries in
> the same ARL table, so these groups are also reported through the
> unicast FDB dump.
> 
> This happens whenever a multicast group is offloaded to a port, e.g.
> with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
> snooping: the group address then shows up in "bridge fdb show" as a
> static FDB entry of that port.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: skip multicast entries in mt7530_port_fdb_dump()
    https://git.kernel.org/netdev/net-next/c/2df679bae0f9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


