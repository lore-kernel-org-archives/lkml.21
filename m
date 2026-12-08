Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756241;
	b=mQ7bZP803hsgb0UoiGYYObzP+fQklFnjrSMC35saYWyC8l/s5tc9GCohe2ACC81H9oF+
	 bKW9m0NsEnswHULfha0fOW6FXtOApgc/KdjKgcsGaT9Vk9aAAOmPY79hZq3iC5e3E/4WP
	 l7ysIZTGINEle37zSvHdHuy0a7mIL2A2gGQ7z+MGsfBnB4Zk//l+BbriuaO51qC24Fn2h
	 +xeL+2YjqiQ3cvblN0e/RtsDMAgHpZkf3RonJedO5VHiU0fvVK5stkw1xgjiI4T1VOfFT
	 WmNpQyXbtzG5tRH+pD9PQbUsGVCtSLY2XsZRWbK2639Vyisv4Ca0ZraDou+JYyH1m1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756241;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KB3UOhzbHJ6o46v0I//Xenp9/rUP0fZ9O7RYgRbMXFs=;
	b=gll0DUs4F/Plz+fiFtwvrR1Zn2O9jBBFwrpUFiuFRWUekC1yUqxjCIKwQUh57hbFV+HP
	 B2zoyJDAfjU3p+lTlG9qfm0SdwCKyXiE/4KvpsDx8AC7eZaR2pUvDoB5G+nYfWvTfnJVD
	 i5+yB1P++5irCKLf1dFZl2LYBwy29RqTTyjfDnFu/UqasaW18BTw5cpmbyY/uXnlxzxq+
	 QpJuVp0TCxzsuo0rXveSRdRl7B57d1sa//R12E8TaJp5MloKjC9YwanUYWRc46Vfq1LZC
	 YAd7QMYA18BK1r8cEL/zJ5ubxXqO//ew+NBxOvNF87hFEiALku+/8RgFaI1PbQCH4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqlNU8VF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A11A606A31D;
	Tue,  8 Dec 2026 18:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqlNU8VF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082CF1F0092B;
	Tue,  8 Dec 2026 18:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756241;
	bh=KB3UOhzbHJ6o46v0I//Xenp9/rUP0fZ9O7RYgRbMXFs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqlNU8VF4/Ord4MxuPLZCPeJriLlQ3bvJ7bD2qUNiGdwxNcWS4OW6+hmUnC6NX6PZ
	 3T7xHfiVkoYu4pkQzGe4L76NhA3PFYjb1hcPBqkuPNOO1tLT0J1BXTSV0RgcNq1Afq
	 JrSmgN8YWKx951ScTAN+w7Wsc7ZYPWb3ybypCfirOwWf4GkcVJzC8WI0r0X9dI/59E
	 XjiBMp7jtJh8uXaH/nvGQ1ZlsrVD+vpU9fV7VgqhHUQ9OzBA9zzSkI+F6E41ts99Xs
	 2AXN7+R0kwFfZsE8DheFjkFCxx1ze5qbiFx9Youweb5nVlUhNloY48zp8S5euMpd9w
	 BJe44K0zdAJ1Q==
Date: Tue, 8 Dec 2026 12:57:19 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>, linux-kernel@vger.kernel.org,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	linux-arm-kernel@lists.infradead.org, Nishanth Menon <nm@ti.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: arm: ti: Add Aquila AM69 with Lotus
 board
Message-ID: <179675623903.1878539.8398703123685780527.robh@kernel.org>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
 <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>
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
In-Reply-To: <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>


On Wed, 02 Dec 2026 12:42:18 -0300, Matheus Barbosa wrote:
> From: Matheus Barbosa <matheus.barbosa@toradex.com>
> 
> Add the Lotus Carrier Board mated with the Toradex Aquila AM69.
> 
> Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
> Link: https://www.toradex.com/products/carrier-board/lotus
> Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
> ---
>  Documentation/devicetree/bindings/arm/ti/k3.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

