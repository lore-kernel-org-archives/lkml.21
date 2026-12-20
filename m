Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784800;
	b=1ML800olpwsaEGjxMjzw9torc5EvcraZ5XlRDsCHiyGMlGz2O5fYb/GoBtW56SJ9Z548
	 dRYdo7jjGfWStpQQlilzYPkNdFZm7r7cJJcr2kftFaZFu/uuzdFCpSRxBHsOLhI+YKC2U
	 Q74EwX+thhDyL5OrRd5BPzadqvSHTcO9Ow/w+URj+NaDv6mWK0au0fOehg183eOv7VXN3
	 K0CLKsNTHgRSgd8KU7uWd1LAdEG4Y3bjLgdv5cOIztjFqADSMv9qwf5pTG9/CJ5xwXQkb
	 cek1mvnzBU9262lQoGRZFBRje06GzcQ6/irhR0hAUg8vWdZ7I+64OFv7lH4OJhHeYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Znv9hMZ+bSyOABbs0sxeI18UgBWgm6AgesyIHTXpnYU=;
	b=ZjXFCaLot3uKmc2LbroEbGE/POVsxUXl6MztW/8HidfNTAPc3huRrhLtds3PkBw7B5I7
	 JwWSJkUGRFLnTeWFOJsFfiMx2n9ZNeIr0BNocYfqL0iLhnEJd6+408TsZhI7rrihMKeUf
	 kH/kYrolr19KLdPsYMHxGGY99fuGOPkq31InrNl95dkV3TQh8AklW1dN/WAQ15+RWXS1h
	 7dGhDsP2DUFaXjjEdPc9+KFRXs3P36A8OMnB/94inUqldRZrSynvPOgkR/tUEpbUkKOHf
	 lizQS8yaW+1IngAbOqxk/xw7mIDx3pP4q7BOgv01gR0f4ivFd9DwJhS6/kX7blUphpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFMQuIZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037A0606A325;
	Sun, 20 Dec 2026 16:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFMQuIZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1471F000D9;
	Sun, 20 Dec 2026 16:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784799;
	bh=Znv9hMZ+bSyOABbs0sxeI18UgBWgm6AgesyIHTXpnYU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jFMQuIZIOdxmmqfsUe7dEYSfqlH4sf7nUD9Bw1Vjsd/HbQX/oCZSRpKtCZH72quOX
	 03OS67SwtNTW79z/AIh7zAJAHp15k+LtJrM8uYD8EcuNehJkOsnG3n2iJww7K5clIJ
	 wvY4SiqTmN6WAEnTnkag0uKRoQZPNym+RHBHRkSPD76IvycoQ3eO/dXSFlhBlXMd3b
	 kRkz4yXK6MxialhI4IhOq644WBXNembIrPEPB8ryfnI4HOkANiOFPMglNrmfcEZvze
	 pCKBJbj2hHi4eILw2l5jX6wHf2WYZsPWkrPFQBE+qZ5/2BH4i0uoaz+sngmjym8tnl
	 1VRQVOp3/wDMw==
Date: Sun, 20 Dec 2026 08:39:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli
 <florian.fainelli@broadcom.com>, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Russell
 King <linux@armlinux.org.uk>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/4] net: dsa: b53: BCM53134 reset GPIO and
 2.5G IMP
Message-ID: <20261220083958.1aa15e01@kernel.org>
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

On Wed, 16 Dec 2026 23:05:32 +0100 Wadim Mueller wrote:
> On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
> with 2500base-x on the IMP port. The switch reset is a SoC GPIO.

same story as the bcmbca systemport series
-- 
pw-bot: defer
