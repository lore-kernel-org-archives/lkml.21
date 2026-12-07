Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669819;
	b=nG1KH8/Gl7Gyeunkcb2ICmURhiyY12TmjuqhzW/5r5jcrz8pqJgdWuTuopnGhT5zjvsc
	 pk6fB71OzQb59rHp0nqe3e/BqUKRALNPFAidCYd/8e1hrKFUPWvNgW3BIb60D9nX8HAej
	 bx/FqIkcvMkwehFgfB4fIYG5uEnaXyvLztLEPhab5fAIwyMfI2IyCWZ0lQgqYX7PfaGEH
	 WrBSdJ1/uf88MAOyK7ZAlvwRepR8DLKiHkR1KmOCk/OsSSLJ3TmM0HVXDQ6S0sFIXGv3n
	 wSg94PsXV94Y9BMLvLFebjtisuwEvMr5e6m+EzbpBRhHkQqXnA65bqGyDyFMjVjbwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=75FhW1/KcuUiBKmyi9eDNSr6+9it0NiVpAkq+ixWG6g=;
	b=RJP//d2ARjSYZAlMW+BHIES+NRLN6W0WMmtdSS6CSI3b/6PeXu0BfzS6RKwjhvl4qPRP
	 Rgcs/B5NZCRSZaapzDOlc/gZMzGRvUtMLGTYDO7bXPfpdXWLEw6EZLLD/0WcjaALllD9b
	 +kBJop6aKnc22O5XzSq07fyhwep4ds0Xcxyx2J60OaUyCGhr03CmKBQ6yPYAdOw53YMoa
	 cwMEPD8zXHhi2crEe1sQa112EhTbBteDWElJcckDfw9SaLecq3GhnEZIpewF9ykQ8N+iv
	 eyGT5NnOlvAnDAfOK1yGT4gvARwXOQAdjO2ALCGb3FZb6YrB96O/20cbwXGmaRS318g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgKkj2ub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE20606A31D;
	Mon,  7 Dec 2026 18:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgKkj2ub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A7D1F00A12;
	Mon,  7 Dec 2026 18:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669819;
	bh=75FhW1/KcuUiBKmyi9eDNSr6+9it0NiVpAkq+ixWG6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GgKkj2ubqmIG8DpTHQScA3W8N4Xh/ZfxxqbIk6KyOLiI5SGUJGRoJUJ7XGdb40D8m
	 gpksahEweeZ0pPMnXUzw/89yCmw105jepB9yMRtWO20U8MoR42hv0bQz2IvaXSMRoo
	 qjd8ccWaprf+0mgPysTxja/CvRC9+xvoxsb8g/5BtmPMsZn44W7iVYrsjN9BgDmwEa
	 VoSvx37+DzjJRAwbhlTFp2wmv1VZc3LqhXCMzei1zvpyn5SZdeLJqyeewIIzxZEcPF
	 xmLTMaljhMA4kDdDpAKOIe32q+J+moWaTCuOEx4YBoFj5h/wcdnUAiLTFrJEY2X0Ok
	 ogGm8LV+fp2nQ==
Date: Mon, 7 Dec 2026 12:56:57 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: "David S. Miller" <davem@davemloft.net>, devicetree@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>, Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Pascal Eberhard <pascal.eberhard@se.com>,
	Jerry Ray <jerry.ray@microchip.com>,
	Bo Mellberg <bo.mellberg@se.com>
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: dsa: lan9303: add
 Microchip LAN9354 compatible
Message-ID: <179666981670.2454881.4639672462267661265.robh@kernel.org>
References: <20261126-lan9303-leds-v1-0-a96731317859@bootlin.com>
 <20261126-lan9303-leds-v1-1-a96731317859@bootlin.com>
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
In-Reply-To: <20261126-lan9303-leds-v1-1-a96731317859@bootlin.com>


On Thu, 26 Nov 2026 15:13:43 +0100, Paul Louvel wrote:
> The driver has matched "microchip,lan9354-mdio" since commit 13248b975038
> ("net: dsa: LAN9303: Add basic support for LAN9354"), but the binding only
> documents the two SMSC compatibles. A board using the LAN9354 therefore
> fails dtbs_check even though the driver binds.
> 
> Add the compatible to the enum and mention the LAN9354 in the title and
> description.
> 
> Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
> ---
>  Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

