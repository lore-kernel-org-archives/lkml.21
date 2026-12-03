Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323686;
	b=yKg09XKzvFKVxrg0wXyS/FJtjnQlvVgcBZQqYJ+MntI19314xZqjuqD9hA3vaz773ABV
	 pTQVBaMHSQfhoINHFnXFFJfZ/anKMmymPzHiNVBcLfTNHM33xnnvNh/Zse2gbA7bMjFnc
	 jXNPyxMO5Pco3sr6AkQ5cNLwUvAPN91bcqETLy3aEv+hzpc4HE+kcjcxdsJwFvq8ChmWS
	 YPEE8e5OK32tk5bCSOokVZSjHQjTJIoDoEciPS6BXhVLqfzi+3T4vZ3KJM55rDFHAu5o1
	 6WKVNlL7p7oKZAzXP8XkeLyEyd3sYFARsx+p1M+FXGnn4TSOXI1nq2K3TbB9sEIyaPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323686;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=llgiY2mmgcQ05T4+o0B2dk4K0MVwGEDr6x3+0cxvO40=;
	b=xqqhBR6cUg8FvS7C/SXvWA7HgTspltOKp3zBH9zl3lkhx97clTnoeJlk21i50uLDU949
	 +wdhsw8pdfKaij/u92QKSMibmsHejbNKCjNntRQ3YKKDcNCdgkk3WuZSz/0L1qokVzI+3
	 c0d+NkBEeUZDaiAcw/WlIHjUf/abX6RrSZZftwj77yIkBLqt7CU/yUTdPDzfLjkyNkkI1
	 7UWT8c7FlbYe6vx9dSQl19AplTHBbtPJRkuT5eEperw+brVRnyRNCRcusSg5n/4iXrEcT
	 XUyG3WZ8zcSm5sfoLRcAfc8H2726BvmzAJ00L7d3JTUoyXDZzOk8IIjLM0/G8sC4Isg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrY9HPtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4377B606A322;
	Thu,  3 Dec 2026 18:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrY9HPtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36101F00893;
	Thu,  3 Dec 2026 18:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323685;
	bh=llgiY2mmgcQ05T4+o0B2dk4K0MVwGEDr6x3+0cxvO40=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UrY9HPtHiFkbzVFLFjxEtMVb1tCSERQI3Sq9e01E0/qT7GtFZqTKcWw2dY5U4MBTr
	 IIPFrVmbjM4+srO6jJOlVTn70+6HTo2UOCaadIFSYfQoU9/9R4rRFI4X0o8NPx0xQz
	 hcZAjyrfXmwNNt4+PqfapSlrW0NlFyQMixv1wudXZXbpUrEKUCHsPcwBjxYL1pUxEr
	 6eusDPN5sse1441ma2pBEHbuaRW992RVgNCbMr6YoZv7dkei+Nd4R5F4JP/OTko2TS
	 bDcCl5em+NO3eXem7kJFgSi6ia46KEXJ216OUbmSrf9jCyva4vdBWhT9wYvvlv2wJ3
	 UvTBwLVpCFRBA==
Date: Thu, 3 Dec 2026 12:47:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexey Charkov <alchark@flipper.net>
Cc: =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Ricardo Pardini <ricardo@pardini.net>,
	linux-rockchip@lists.infradead.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Ryan Leung <untilscour@protonmail.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Eric Dumazet <edumazet@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a
 unique ID NVMEM cell
Message-ID: <179632367938.160975.16752205287949601330.robh@kernel.org>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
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
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>


On Wed, 25 Nov 2026 23:36:39 +0400, Alexey Charkov wrote:
> Boards without dedicated storage for a MAC address often still have an
> identifier unique to the device, such as a SoC serial number in OTP
> memory, and bootloaders on several platforms derive a stable MAC address
> from it. The device tree can only reference a stored MAC address, so
> such boards depend on the bootloader patching the derived one in.
> 
> Allow referencing the unique ID as a "unique-id" NVMEM cell instead.
> Leave the derivation to the binding of the referenced cell, as it differs
> between platforms.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>  .../devicetree/bindings/net/ethernet-controller.yaml          | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

