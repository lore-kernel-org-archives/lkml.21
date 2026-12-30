Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597606;
	b=1pc5QD6/d+wIC+q7LuedOnya+o7iOpwAFeFqnR9p6VlR+zs7ygrQWZlgofuYdqRgHPaj
	 QHltv6mI1yz8pbJ/wh+E56Uw9qfxfrCr7D3Q08+bQJFqE54SVH3K7706iYryPDfMGneDf
	 P2tlBNzNJPPZlc7xx405dwwohHAAj/QoMMp7n35wvJCpNHcWJrw7/thX0XlURpF17ogRG
	 DdPuyvC1LMqfY4JtaCQmN4uI3K5MVlaaT3HIXb5XTnNauVX+a5IT/F1lOtb/L3GWtRItp
	 lxuFIlDx4cormNV3FmXehSUtHJsrs7O8ZKweBj+XBgM9wf6E+kTxmcj2ZRLSw/s9egQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597606;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gpJxPwRv6uTZhI2aC1A6mFBg203p2AHIhKBx7FdVrSY=;
	b=N2Y6138MvCkNDONjLXp9JSBh+YAazFcAmbspsVoPuOUgt2q46gXrdmSqXjWwAe5zaJdr
	 /ebZ89g19EI9ynpL+M5dBznVyn/wwCNz304+uaY5N73XM8MhZEgvw6eKdm97FqXUxUg2L
	 PhYq3wiUDduImoDvPCeTOoH3fFo+bFEyyiTjMokZWdjXBdObfCuAY7toGaHhoO/9XlOnu
	 YBFPtKIajqvQnKHz3j/W+LFlFYmNJm2QVADgWSG3krSOSvD5vXg6KTGs+wyoH59uhDkPu
	 N06ZMhQUW5djxbS3dBYc8TiKtp4CusUr+drAZ8BI8Dw/1+ysKr7xah0q1Mr6/2VqyeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffU1EBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A344A606A31F;
	Wed, 30 Dec 2026 02:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffU1EBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115461F000D9;
	Wed, 30 Dec 2026 02:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597606;
	bh=gpJxPwRv6uTZhI2aC1A6mFBg203p2AHIhKBx7FdVrSY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TffU1EBA7Tw5ZIlvK9Hdos0PtXhSe7kTrSHKzoF9J2lImX8FkxkPvjifVxtJj+1z5
	 FZfHBcPjId9SQv07hdCii1j+g1ERXQG4e3SgDNBEy+f+bJjBNSN6Un0gdyGMaZ+C2Y
	 zVu+NDNcSfujP/TaotudQxLSmgdBQe0vRLwGH4pT0GohgWyzeNZdwdHGIld+PpGE8T
	 CbldLdSyDLLWFTNmK+BVL+QsPk44wOu8LaH2E4UQdkEYPyZzmLPC8YCBohMdMZWwdh
	 yTJKHaecU5x8cdX216OLwgZa/T0Z5GSqNVDc8OPWGUt0A0IuDxHGl703TtTJ++5mYF
	 xzX0Ls8aD341A==
Date: Tue, 29 Dec 2026 18:26:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Cc: dormancygrace@gmail.com, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Pablo
 Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>,
 netdev@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE
 resource lifetimes
Message-ID: <20261229182645.24388df5@kernel.org>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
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

On Wed, 23 Dec 2026 08:51:49 +0000 Gleb Pesin via B4 Relay wrote:
> This series is based on the eight Ethernet resource fixes in [1].
> In particular, its removal path requires the coordinated MAC teardown.
> Apply [1] first, then these three patches.

We don't support dependent series. Life is insane enough as is with all
the LLM spew :/ You'll need to send this when it can be applied.
-- 
pw-bot: cr
