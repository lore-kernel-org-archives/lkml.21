Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785273;
	b=DHP1L2w14Qn/XPXTKHv3xSR3r0BTZ4+VzWY1bN4WR19EbL3Sbx3aODQBSThXPloNouFG
	 YeuBTwYce3eUQyPd9el/ELfFxlKWTr5HYNbd00Kg5QRRQ/cd8E6DmXPBPtZWuxmWGbWJK
	 OGWemFihTrqs3Zu2muvG6B3zznF+2cqZS6nEr2U/825Vl9lZXRWdBT9dGCdFfR6VYyeng
	 OTWXzUJ//GO6crizE/yRhvLY0neMHKEMdes2wLRyWCD+XLR6xE4il3EMd05r8Pgg1vmKV
	 KFaIm1GZ4UlYRBqB5M7OuDGdhgKXvi87aEdNtHC+3SIea4NUMnpxoMnW0N/N3Z4e7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7+jZtaqC78Rl1cON7fGlpr/kX8kHfVHUI99js3zy+sA=;
	b=Ps1Y4QB4JJQlEUjMLP12jzFhEpSGHWnFztkdak2GX3xazZF+xnBgwJzDm1VMQRR4Jvzv
	 +2/DqDFGtjsqVooXIrRPMxvq+MlH2Uo+Xbsp7+FUqXed68Vx8L+OQSoiKrGv7azfsiRC7
	 jp4Kfug8+/lNu3cCthr2X37TscZE5Kr9+xFZ8EI25H7SAqqIwcrQcglknv78U+QXdjO9X
	 W1m8qDmbYKPhM5HnJd3aYsbmLze3/wwshd7gDBcXTvTMtwkM4m55U6cRs0WK9Z7mGVB0G
	 XFdEgtkSHRaHf90QM514+b3bObI6vej9hJij2GmfOoDZp9Jg3OideAP/Ie4tyrSx1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiB1rtS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB9A606A31A;
	Sun, 20 Dec 2026 16:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiB1rtS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302771F000D9;
	Sun, 20 Dec 2026 16:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785273;
	bh=7+jZtaqC78Rl1cON7fGlpr/kX8kHfVHUI99js3zy+sA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SiB1rtS59QvIfCtjcTg+NeGCSyq9cLUoLxj1iyQg+gZsCP55tskG806x6JlKv5oLr
	 q4THA1pZvmL34i9lJwXAqA9NeZKReC/FwseZ0WKKlCNsBFuduvrVNTdzaMfAYBCX7m
	 xTN48hUPfsykuucSQvWNzciWIF5/Qpu/Z+8I85jvJhA8L2+j+DSlziP6XRJCZFxlR3
	 Z/uBDysTX0LkCjsrHLyVAY4Eeve9pZRvinn6QXIqRH8YTQJmyUVFDgM+z42QBoBdkq
	 eMIOV9cN9Xu825/IShnyDw6NeQIkoeGqCy1tLAlF++doPR22IsyFbmWimovfZ0olCN
	 AqpKcIQe8+4BQ==
Date: Sun, 20 Dec 2026 08:47:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Cc: coderbri@gmail.com, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Pablo
 Neira Ayuso <pablo@netfilter.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next 0/2] net: ethernet: mtk_eth_soc: flush the PPE
 cache as MediaTek's driver does
Message-ID: <20261220084752.1c52a2ab@kernel.org>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 11:03:04 -0500 Brien Oberstein via B4 Relay wrote:
> Two changes to when and how mtk_eth_soc flushes the PPE's entry cache,
> both bringing it in line with MediaTek's own SDK driver. With flows
> binding at a high rate, the current flushing makes the PPE relearn
> long-lived bound flows: it starts one over as a new unbound entry and
> sends its packets to the CPU until it binds again.

net-next is closed, please see announcements on the list
-- 
pw-bot: defer
