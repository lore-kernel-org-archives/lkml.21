Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894097;
	b=rCWDwHIrksXkleNx5GiUYggxLX8ZEMhz2JfG5FO59xcRziIJ8LpRNJS89aMNVhxTMmsE
	 GDG7U8rrpl2mNK4wdJWTgTxreVjDEStoOq2ulybkftVCOTq+h0MDlgD3qtAw5Tsj1lf4N
	 cKHjMVhBDxae9oT2Pqf8ZMrpYUTtJNhrbFgDgbVzsjDPHimEdakl7yFtPiN46G3hW9/tS
	 hgWlxjNOO555mcuwOfAh8UpUaZ93ckJmjE2EfBxgZGr2gkJMEdcLuW34rYZ4eNcLh6uX/
	 FQPMaT+VaHvYHgHGMeaNYwZ2Wfv+bwalTkuTn48sr51TvW07o8ZZG/TWhEKJ+63HqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nqunto+T+nXVuOzGqBUrUp+YAEXE2wJIebFPRfD97So=;
	b=4FCD4mrW0inMiYwmR4+/Icvqu0tx/QvtEV8mobsu/3+s+Nti+2wVRwTTs8Wkw83M5Dai
	 lC406unfR3JF7yFcY2VTGEPoEiQj3j6lXcxINmjQH9+4VBCLdpwRo50+pr1nFKWs2sw3v
	 7UcL/zKf69VfoyOl4vtivmeshY1VesI7ML6rJMZYAiLkM/JBI3Hr0mYM68HRGhbzvt6bF
	 N9Q0N9Vm4HrcPCidpG3AlKg0kyf18oUq7vL9Eaj7Xvl4mECAj4II/Ur5J6AK9RRiCTo+H
	 kx1mCNsrGUhDg3QRPowWbsvJQzkSJyRVDxxSXniCjuIvbfxdvsEy9tUtlguwaEsXWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxgt2yyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85046606A32E;
	Thu, 10 Dec 2026 09:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxgt2yyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4521F00936;
	Thu, 10 Dec 2026 09:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894097;
	bh=nqunto+T+nXVuOzGqBUrUp+YAEXE2wJIebFPRfD97So=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pxgt2yyXIVLPQimyECj8KZrH7BQvTmzz+EPuEw40Klh31IoG7rTdM1DxioQuyvxhm
	 ip7iPWYo1Vwtxa+PyLwXtj0Ye0XrkyesszIB7+quOmMgXBiZQfrct67jNdDYO4kiO7
	 fBw6l78irjtE4b0ybQod5LxbxPMX8d2vagMQch0C0yN8MKYs/+0vtyqIg/ybQbSZtC
	 EalRI93tUWuQNT0sQrN+zSG046UHg0f2EX/H5GFx2AYgpLKdPvQz8eEJx0KJH/z1Uz
	 yo/I4Qh4h/CPh47088tjwAtCKP9XegztZDeP90LeA0bJLWXkMb5X0gnaxbZq8R8u2U
	 lEvnmEbOS+JrQ==
Date: Thu, 10 Dec 2026 10:14:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Jonas Gorski <jonas.gorski@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add
 reset-gpios
Message-ID: <20261210-crafty-woodlouse-of-youth-5ecac8@quoll>
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-2-wafgo01@gmail.com>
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
In-Reply-To: <20261209213540.409737-2-wafgo01@gmail.com>

On Wed, Dec 09, 2026 at 10:35:37PM +0100, Wadim Mueller wrote:
> Some boards wire the switch reset to a SoC GPIO, for example the
> BCM53134 on ASUS RT-AX56U. Allow to describe it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

