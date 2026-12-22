Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956665;
	b=GIbT82i7dBwnBkj1DmhtS5mUnAvqPn+MuWSYzkSKVh8QRez5FAVaF4WlciDFugN1yksj
	 M2p6BwtCxxQtgbnfWzeWcURmZlyZ6bBwhcaQWbUh0mKu1ZDf/aSkL87QmFlNINuxeH4Lh
	 UltqGtw4cYesfwTVBMXzDaFX67oRvgpdujYs3REHBEJP1WJR3yy6X+v7iX+LThnFa6JuL
	 zJeW/aenCd1CL2mEFNEFhI/8PyOt/T+8bb9pmRij43i+AQf7ZeLYvy+Pey3ndoGlIL/MY
	 Z6zw8dTU6WZoFfF5NrQ/ff+ekg50tDS9I9eYOsNyvSOyLiE6hCC9ytIId8s/hYhvPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=HoiS7SL3DlJmRycmR/iauKo6A7SU1DBBrgxCIE1XQhUkT/LPLmHBq6/6VzlFE0r43KOD
	 Vxi7Ulv4AmBKsEDLXXJVdgp91D9059xkdSsYmU0I5WqutqnaEPD/1QBEZlLquSAfnz4G0
	 KpagjzBKziBBq+UxzeC50dQX3goIcsuFRl4CynO1rBR8DPt28svQhMrPpp2n9CRhwelii
	 lbWXRBSfkXWyVQWnImMMcy5b9LBKYvia7vfMj0FL8xSlQQE6yb04SwXZEVguBcZmV8ENv
	 by6gNY+cOyF79+y9n4zgLyU0DteKx+7EVaMCxWrU1uIx/e9ygIwMh04CPpb+vvTaYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfpPigpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9781606A31A;
	Tue, 22 Dec 2026 16:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfpPigpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83751F000D9;
	Tue, 22 Dec 2026 16:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956665;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kfpPigpX2Be9N9plLMRZRZDJ/AyYT7No0TyOt0Ucf64dqDGRPWipbSxxIj41Fpgyj
	 MkimVmZ9OzYqDEZloDCoELJrLRs92SRNJaJeaIq6BpLXQto/fWpX74MpMf3Y+4buQ6
	 ub7yAzccmbnN0jCcKWbMGy+N0QtlMGHnfaP1ZYLWa3TDFnTT/3BNG/mT2h/1osxzdy
	 TanNKJuz80JKb//AkHD/Q33K38xlRXkjQ0c9dq0RLu7QGn9o8di79EVKe42larrixB
	 3/LGJL4OBl2PNG1TFEydhxMrUPTrkUiQKLamewSRVLJlSUXtkWj71d7nLaf6Gpnw68
	 DTRwsQpbSOngQ==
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
 Re: [PATCH net-next v27 00/15] net: pcs: Introduce support for fwnode PCS
Date: Tue, 22 Dec 2026 16:24:23 +0000
Message-ID: <179795666334.3287.16190290277626924491@kernel.org>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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
