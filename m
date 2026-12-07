Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658162;
	b=bjOVMXS0lTD8LGx+9o+9ltw0Kuj5xoP9S5z+yRThepoXXfP6I0fmStC0NWmNM4y4lXl6
	 dqTDZZQXKMrKIrpAPu+37ZAB+DxM0rht2IqQ+3KWQXJ6fmkPSHKyornapK4dwCixULgeM
	 w2xjyw1CywM6ptYlFJTXiIJJFRR41oyMQiPiO3goE23z84dBa4uA1YgsIv+SagZHjsBPD
	 MlHVp3wnx9jbWKfPF67xxoRx94xEveUBqz0B43ovJNkr8El024IuttpS8Q4xdy9ZEgFrP
	 FJLyJF7EZ868t04qKABd33UClnTaKG6qYWYFOujA5GcRdx8a9HTRPiynRqPWsNPFs/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=KfmCVzC/PfM8GJjPUOOg8f6tS7WXezhhEulfHoB1A2LrIk9+hQmA1P+plmuBJF4o91/8
	 SBeLYe1Hok/7Kc7EKYNA4Y8rSyZssjFdPAshecDYh5IeSnCucf5WAKQ3n6UybFhcoYdy6
	 RitgHGqhPv77R90hSk/894/znxR50eJZeK8ehH7HDlcXsFbfjAKsogU6kEwCIN9cmoMFG
	 UHUZmCxqSHG5wPVPqcFY9GbS/MD+dkx0i2XX8udFHclDQdWVLd6+KgHU44smRAhKgry1d
	 hbxjuoqG2PYvgfyY4ymA9aJ8FD0WiEI71pC57PdSZ5E73qyQ4+/zeisUzAbqHqc+Q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYYxbeVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC33A606A6AE;
	Mon,  7 Dec 2026 15:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYYxbeVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770FA1F00A14;
	Mon,  7 Dec 2026 15:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658162;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BYYxbeVz5z5WSgCGfZrmR/mFAlQ9hkQ5PxdTU/plC+YYYTWUdNArI4g6X/Mt3JrnX
	 PveOUzxucNxcH4OItevtwEHc6QNDzltpUwgDMu8UJbVDvikLD07QbsWaGNqkDt5dU0
	 WpLlDajS6ccddsQH4zgv6lYAgZHoh6rEJuVw+BkX0v3y5p82dlWVGUFeycCfxKvMK2
	 FT6PT8rEkIaAk1TVGpHJMaOEAx+orwKKLl/tBwjq0nW+Yv1TD8ykAMuEbBDgIipd4I
	 8ZMnnyIkQAd89HVQmEBNyBKPPw0mEmxYc/Kn/NAqr+3kk9hwYM2uhSgpeo4JJ/xtxU
	 NhG2W2UXhjq4g==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Date: Mon, 07 Dec 2026 15:42:41 +0000
Message-ID: <179665816101.3307.1413806507894542677@kernel.org>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
