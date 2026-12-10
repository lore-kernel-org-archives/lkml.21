Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911766;
	b=nO78tMKzArS0DcqkqVg+tZ2OP0q410guLCmdtXz0VYai+KVbOy+ZX07kybWuUsbdr4j+
	 4FPMK0wuh9oKRAL9HqbdgTWp5z0pi87ulUttASgXZHC7wID6rF/xZJGZeoFwyyWDGnN7b
	 bukKmQmdQkZAuJmHITE4+3+flepx30Q0i6+M6DL8a3KqPRGM7JwYy/G59H2chBr0skc0u
	 c+EPQbhetxdtXeSttJJJ56v/sXs6LPnjBqqH4qHaueVJiE3H7DYrKhVRKSuRr2hVR634g
	 cmHCUcQvqeuziUSwCl+RSYyWKAtcWDB2aTcBFQR6plLVtDDxma0/0neJkC8YdDOus4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ZroJI0XjM3Lnj+cmIAtR7avNt3/0zDMuttu/w8mxlXm0I9Sdd2UieRRWHTgjvc+gbiFr
	 6IG1MBl0VitPjD3bJ+zVHyNsPD3Td21KNPLdKX2JA8J6t7bP37dv5GlFCnv/DKS886YSb
	 SiXwDtZEw9hjtAFqPdHQDuoDJoKCjzu2HUCXNeZj4jXom+4v5wQXVxNfs333dZLYqbB8Q
	 F1RUv6y/KAlopveJCuNzLoaRb0K6jmyNWBxpTq/aTPhDOd6zog1EbnJroM0BOEr7Jdhq8
	 5oaG5d9AovOoRbv/AsFT3HEMW0C6s/nAJnSZoqvDCX1ySg5bXpobN6R6e9TsTd0mMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b18Vr4UV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE74606A329;
	Thu, 10 Dec 2026 14:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b18Vr4UV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735E31F0092B;
	Thu, 10 Dec 2026 14:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911765;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b18Vr4UVC6Y9+apaAr6+XFGszpm32gnCl69njhzCOxc5DTLM54GJ/Q9RGOAesYyGA
	 SjwJI+ZGwl3Bb81eBibC7wHPVAp8nUoj8RaHkkPpwRIXZ7EflcdfLhZuK/jjBnq12B
	 z6L/gJLsPLbMg2v/yNYuBZ5pazxfTAC20yqYwZ75EFKHq4Q7zdGTHb/QQN/jja647Y
	 2TqiGASbYmJak2m2/cB4QDeDUYmMTYW7YSwyKovsEOmlyssTTHu3Pgb+uOCJyWcXM+
	 Swk0EYM+iec7Z1ywMsMkg8bTmJzo/CZrm0CcmJIKvR4+ExxoB4OIhOsd3wtgR6gPtA
	 ZA1VVOKwp2aKg==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>,
 Zhengping Zhang <zhengping.zhang@airoha.com>
Subject: 
 Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
Date: Thu, 10 Dec 2026 14:09:23 +0000
Message-ID: <179691176399.3307.15082558715906523796@kernel.org>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
