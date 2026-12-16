Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431605;
	b=J2vgFq21NqXVR/6PtuVkFNsOdanpER3A6S8QmWlBh5gwvIHVHxIJv6cnNKZ/pxMnj52O
	 gTzuZpjFIMkcqRnFhTT9w4Mw2+dbyrjvGbTm5pwRlJbsqxgFUQbUlRwKbaf6e2IjjoCC1
	 wELWeVeeNwRA8WbMw63UQx0Uq6f7BUbMzG1syqQlNOtR9HUFP7dulJsB0mnkRkhE+tXZX
	 jO74NHaCaxJTp3f0J1+xGQdCrK9Lcy2hBEHKp95XkCibF96Sdx0qQlm4aFWIVvnFbOdvC
	 SKY4eSDYH7rO2fTRZBnrnSD8xPjD76W3FR8QwXitw5jEyyQ6QY9XQP/F8+gVpwUrhig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hJqqTlR7DUf2R29u2D2/7KyF+7tmciyKHKW2xCappGk=;
	b=z6+Pj5yTlX/IPr63NqhUktNz0CS+3Pnay8btW0AfPMUA3KC7DyLX0yXMo14NZ+jlRETe
	 WD/iqJJb5td0+nuMVxhUTvnBVXub0ZYOYLJrVV88wDaYbZbtLC6aZMmxfn5C6berwcNdl
	 9KRj3rFblTZhq/LDYKmLbUtYzYs0kes1V83xPcS1U/f6bTURdb13J5c0Kgl0GRxLTdJCC
	 b43PeEjA+a44n7RfL9exW7Z7Se0wZYEY0qTcXytMiQEARCfimFqZ56BigBBk8T3RuYxP1
	 RHwBXroxINhyOgLW+CJC348f/Dsjbs6g64eXy0nZOWxXUEBNzsnHBR7DB8e25cQr+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1CNNcli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C641C606A320;
	Wed, 16 Dec 2026 14:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1CNNcli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E0C1F01567;
	Wed, 16 Dec 2026 14:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431605;
	bh=hJqqTlR7DUf2R29u2D2/7KyF+7tmciyKHKW2xCappGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N1CNNclin9tSReHeESp/23/KzLe46IMq8CJ8MwYm8yisla/3pFXdcgn6xzUiKgVBP
	 BXNFHFUVqiz9zmMx9PNB1uUhDkbimtSD2DgawYgoKoNMzRNRTpf1Q1zmEfmXc8Uk1W
	 1c2IRPUua6d9C9taGte+u1fsx/pqwFWjjB5rmrUgX/ij4C8dtRAaIykRYzeKn3GwJd
	 vgPbqwFuwgErlr3Bo9QeYhyp1La3nZrbAaI4G/UpvkQd3fgsYOPE9OiXCQItMsBDdV
	 H3uhmxubWBEATq8YSRYK4SrT7a/R7SPnKoEPW641BAiBsUzA4dNzT20lWq0yrkJqK8
	 IjPOrJHetSx9A==
Date: Wed, 16 Dec 2026 14:33:20 +0000
From: Simon Horman <horms@kernel.org>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>
Subject: Re: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix PDMA transmit
 DMA bookkeeping
Message-ID: <20261216143320.GG192805@horms.kernel.org>
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>

On Wed, Dec 09, 2026 at 03:31:29PM +0000, Gleb Pesin wrote:
> PDMA packs two buffers in one TX descriptor and completes descriptors
> one at a time. Keep the skb until its last descriptor completes, match
> each unmap with its original mapping and clear the saved lengths on
> completion. The mapping-error unwind in the first patch is shared with
> QDMA.
> 
> The third patch resets the software TX completion index when allocating
> a PDMA ring. This lets the poll loop reclaim buffers from slot zero
> after the interface is reopened.
> 
> These issues were found by code inspection while developing the MT7620
> port. The driver object builds on little-endian MIPS and arm64 with W=1
> and KCFLAGS=-Werror. A host test using the driver's PDMA setup and poll
> code with mocked hardware reproduced the stale cursor and verified the
> reset. Hardware testing of this standalone series is pending.
> 
> OpenAI Codex assisted with analysis, preparation and validation.
> 
> ---
> Changes in v2:
> - Shorten the slot-zero DMA unmap calls in patch 1 to fit 80 columns.
> - Add Ho Jie Feng's Reviewed-by to patches 1 and 2.
> - Include my original PDMA completion-index reset as patch 3. Ho Jie
>   Feng carried it in RT3883 v1 and offered to drop it from his v2.
> - Link to v1: https://patch.msgid.link/20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>

