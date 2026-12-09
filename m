Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793228;
	b=P3CrfCuMlrzJ5oIgfgAO+yJMhHLuni7LlGr6b/9WQw0PdhjIGPv/qG7DJkCyN7uy7u9s
	 M4nNpHV0imbEUbdQXa8NY/octFdchj/E9pNxIR93sA3EORPjELvuRWB/9CMjlrA1hE68y
	 2yETWw99rjgMl83N2skm5Y38AUozKbbNz44rzGIOuazIWNSV+vFZ9aqqeJWyK1oSsJ8h6
	 3TXKC9pvCe4Xb4Bwk1HIDJJLGM8sqc50WrpRV3j/K3SpBLMU8oziDgwcT/tasnWndwPbn
	 LSMPitUKzCujOzBXONEsLSQJoUScm/+gLzOHRj0CqSdFvmFm412qZ3H9fqPjAHr3zTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793228;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ucfdZvcp+Pj8Dtt33Kdh5iMlMPRfJOkdOSZ/Pq7z5qU=;
	b=YIxn/Uc3JGihszCnTX6+r0qqrv0BiaGZlYn8xT5fk/lwUg5nzGy+6qC6P8Msz2+/Dabc
	 X1JMueIVJxNjUyAnvtWJIC0AvlAVguE3TAqrTkvonsXMyNBS7c9d4P8n39tm8VwxicgWB
	 XE/LqNQpKipeNhnzX3i9X6oYn40Ij0irVfEhfS9BUxF5o18SEqbJIlR6CsTGuY/87e45E
	 0nCI7n1cHIdLjBhEzDUnmgCnnvrzXIbGu2toTCPTbB47xMRS0W2zTuq3US64wztsBQmeQ
	 YC+ru5NE36C9nolkmxaPzJWzGL/aBY4xC3gYP9c/49ju6vfyCRP8b8blgindq5w2hkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwNYYCpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85787606A687;
	Wed,  9 Dec 2026 05:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwNYYCpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FD911F0092B;
	Wed,  9 Dec 2026 05:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793228;
	bh=ucfdZvcp+Pj8Dtt33Kdh5iMlMPRfJOkdOSZ/Pq7z5qU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nwNYYCpUZxMZ+HqhTrbpUXNJdGGoGCao5kEM129CJCFfa8ikCAjaV3r6TZY+DBY1B
	 jWEs7NW8GXUe/gx3Jhb1qF4ErfdzlvBcwf/CcTFkzpV4d0dS4kDSOUZ+no9O8iOREm
	 fwnWE2YiullCpPcB4f+P5d0AKyn0D6lZKogqHIrtrPW4TChcxVjUHRlUn6tgG+8d8f
	 yi1hQaNFGVBp6OXeE9QNGFC/bD+QYC1fjRNliHEe7sKEt09/XLwk3CGX/CzSizbcLP
	 Y3XozcJyR6Us2F3mnHdocDeR1N5B7mAyDLCKSK4AgtX6jncKcf4TAWqUZakDnwwm4n
	 QtrpsHFnv4PSQ==
Subject: Re: [PATCH net-next v2 2/4] net: phylink: add MAC_500FD
From: netdev-bot+sashiko@kernel.org
To: hskim@dilluti0n.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, javen_xu@realsil.com.cn,
 bjorn@kernel.org
Date: Wed, 09 Dec 2026 05:13:47 +0000
Message-ID: <179679322709.3148.2053505177660394757@kernel.org>
In-Reply-To: <20261205-giga-lite-v2-2-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-2-5b84410edb9f@dilluti0n.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch inserts MAC_500FD at BIT(6), below MAC_1000HD (now
  BIT(7)) and MAC_1000FD (now BIT(8)), in include/linux/phylink.h.

--

net: phylink: add MAC_500FD

This commit adds a MAC_500FD phylink capability for 500 Mbps full duplex.
It sits between MAC_100FD and MAC_1000HD, so every capability bit from
MAC_1000HD upward moves up by one. The phylink_caps_params[] table is
updated to match.

> diff --git a/include/linux/phylink.h b/include/linux/phylink.h
> index a7b6294cc4a07..d03634d8ab703 100644
> --- a/include/linux/phylink.h
> +++ b/include/linux/phylink.h
> @@ -79,21 +79,22 @@ enum {
>  	MAC_100HD	= BIT(4),
>  	MAC_100FD	= BIT(5),
>  	MAC_100		= MAC_100HD | MAC_100FD,
> -	MAC_1000HD	= BIT(6),
> -	MAC_1000FD	= BIT(7),
> +	MAC_500FD	= BIT(6),
> +	MAC_1000HD	= BIT(7),
> +	MAC_1000FD	= BIT(8),

[Severity: Low]
Should the stmmac LPI capability mask be updated along with this
renumbering?

stmmac_phylink_setup() in drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
builds the mask from the numeric order of the MAC_* bits:

	/* All full duplex speeds above 100Mbps are supported */
	config->lpi_capabilities = ~(MAC_1000FD - 1) | MAC_100FD;

Before this patch, MAC_100FD was BIT(5) and MAC_1000FD was BIT(7). No
full-duplex speed sat between them, so the expression matched the comment.

After this patch, ~(BIT(8) - 1) | BIT(5) no longer includes BIT(6)
(MAC_500FD), even though 500 Mbps full duplex is above 100 Mbps.

No stmmac MAC advertises MAC_500FD in-tree today, so there is no runtime
effect yet. If one does later, phylink would not enable LPI at 500 Mbps,
and the code would not match its comment.

Would something like ~(MAC_500FD - 1) | MAC_100FD, or an explicit list of
capabilities, be more appropriate here?

>  	MAC_1000	= MAC_1000HD | MAC_1000FD,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
