Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014986;
	b=0SbBOdEx5hA6TkqTmIZLRPjGN3aJ6lWsWWRBpnfPie8jdb5QIUgieyCzKUrgi9sjEcPF
	 OGYJvdWAA06G7TPGo+vIjX8rUxeWwD/51GaF+e9OevexHUS1jzY6VHKmbddhGl7C0wGbg
	 4Hj9BBXjTLwC78Z1lufMS4awAs2ANFXG7ONA9dFxr/YO6+XNYIRmGy5U2gTo5VXO14qpl
	 8t5wgZ80z1QnvW0Rxs0eK5oDUCu1jBjzOUOQkpim25zCV1Zcklp9wApTzEpmF77eRxi5z
	 Ov0uDC5x8ge3KVV/dZKLywxjRSIkHjJtSTc/or9VPIP50V+DrjvyRLtQ3hqf7HOx/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014986;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UD5pqsG4Tj3mQ+XhGes0MqXV7+bSdMoVq7x+vGVnfIY=;
	b=jV3nOvIIVO0W4VZ8SVM0O/JhjH54Q8c3bxwPvGLIwMuA+LxQW4rPH8DFfW0IKNf8lwmf
	 YdJB2vJ+EImLt9da4wyeg2EIqejUW/0yJOMimGNW0/sKMt/BJUgjPJWDNLvCTwcOUA9Nu
	 NZOUggBq7m2e0B4f+QIH6sYPNvNh9U7ipZL+e0rJR9l1y6qmhT7T5twyRkjyQYrLoATAZ
	 BHlwWoNdatm2Nj8ucmHc70z8FNOwoMclbKkNQWU9Hm0/Z15dPg6yX/9QdT7rz0sbl/OrP
	 Y3Fd5NPp/kl9afh5kjWmAeassyDM5SMaPccLxnlcbTz1bsOCizE8wVbeT3I/TANXq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWQnfq0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FAE606A31A;
	Wed, 23 Dec 2026 08:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWQnfq0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6719D1F000D9;
	Wed, 23 Dec 2026 08:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014986;
	bh=UD5pqsG4Tj3mQ+XhGes0MqXV7+bSdMoVq7x+vGVnfIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWQnfq0h6+vEUgG59IJuOiBp+YdojxxP1QGAhSjm4qqkwzoe4x6diTqoeI368prCl
	 LvsXO72Z1kCxuzj5X5JKVVxKd3T0ikPUQXI1hI1PRzxAimDGxJJxpIVPumHGaT0UvE
	 pixwIfXnfslOAavTuDrsCsclgcmdw1HMZ8xh3VmIXwszqnPGrcWVOsErmtiFt9bGMv
	 1Kg/+4VEhuDWlu+wpIZZJd4wVsw9fyXrjtj56mgdvREy574wUZrfHT8/EnDrwxKj63
	 z+rCyhlEz6hpkBMCZGko6qZMMnvOwG6KDbJlzPxpGdN+4noevnVZSbzEnlAsBjKZCI
	 Gp069iowGcgEA==
Date: Wed, 23 Dec 2026 09:36:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Subject: Re: [PATCH] dt-bindings: watchdog: add MT7629 TOPRGU resets
Message-ID: <20261223-tremendous-oyster-of-chivalry-e0c00d@quoll>
References: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>

On Tue, Dec 22, 2026 at 10:07:15PM -0800, Ryder Lee wrote:
> Add the software reset lines of the MT7629 TOPRGU (watchdog), including
> the connsys (WiFi) and connsys MCU resets.
> 
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
> ---
>  include/dt-bindings/reset/mt7629-resets.h | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/include/dt-bindings/reset/mt7629-resets.h b/include/dt-bindings/reset/mt7629-resets.h
> index 6bb85734f68d..828919eee298 100644
> --- a/include/dt-bindings/reset/mt7629-resets.h
> +++ b/include/dt-bindings/reset/mt7629-resets.h
> @@ -53,6 +53,15 @@
>  #define MT7629_PCIE0_USER_RST			30
>  #define MT7629_PCIE0_PIPE_RST			31
>  
> +/* TOPRGU resets */
> +#define MT7629_TOPRGU_INFRA_SW_RST		0
> +#define MT7629_TOPRGU_ETHDMA_SW_RST		1

There are no users of this.

> +#define MT7629_TOPRGU_DDRPHY_SW_RST		6
> +#define MT7629_TOPRGU_INFRA_AO_SW_RST		8
> +#define MT7629_TOPRGU_CONN_SW_RST		9
> +#define MT7629_TOPRGU_APMIXED_SW_RST		10

And you have holes.

I don't understand also why are you duplicating existing work. You must
be working on some old code. It's wasting our time.

Best regards,
Krzysztof

