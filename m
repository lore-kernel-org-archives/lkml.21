Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309535;
	b=m7+B0rAFVSgC3tRoTM7NCjbSlMzZzbj4UnX9DXYHoZTkpKK3hGcgRo1e5jXYKAtVIOe3
	 CCoAoOkBG5sAbvtGeQH8Ya/hMgu0NtFxmlsIAu72d9e9IftlOIZ3uGptOJ7vsJLj93qP5
	 wWlNTN64XeuzIJd41++PnCLtpUjOICW2HkdzTjn9BZXPo1RORLCSnOv3W2L1NQdOVOE4L
	 6MxCz+SlzjGiZl2mrLwV2iu0zLGpUzR2HVjTo1GomKsGWc0nR7SQ+VVNgFGwXuWXPWLgL
	 nwPwLAZr+MOSHxHbn7yAq5CJlHkgYQQenjQJ8hoWisgPp4EvoQXaCVb7NFXAjNHgJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309535;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=vX+g9wR6T+D1sGMPwy5Owxz36aJm/z0SxvbkauakD5g=;
	b=evn+hWUKVKPTHvld3/JzkgWH5pHhLPzdOsldEhn/12B+0br5tYPkn+s2Y9/ENJWEIKGN
	 YkCuw3hA7fw5mbezTlRv8E8Fjy5cJ0ayC5vFErskqd6HGFFOMjb3+pKHA06AJbS/n57tF
	 groVAiCmnkl7nGI6DJlBFq/UB66RXKaA1y/JwZorzHgAMnUmQWYzoMseapgsTz9jYwtGn
	 g/g5vBi+wuhhApQbbPIoPIztdjrFNSkXjB8+XuQnIU3EmFlORRYfut6PQvsL6MTCakg/6
	 KCH1wdk2okBPT57hAaYnXZ9TXQtQWJg33obKjH0qMhd3UzLXK5rfUVN8+NkANsTu1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UynTUBfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FBB606A322;
	Thu,  3 Dec 2026 14:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UynTUBfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CF51F0089B;
	Thu,  3 Dec 2026 14:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309535;
	bh=vX+g9wR6T+D1sGMPwy5Owxz36aJm/z0SxvbkauakD5g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UynTUBfiZd4OmJq+9/MU8qPRunkBK+PvRFmS87t9gavJXLZxvp2gJJSeNqnfLhR9Y
	 bOZksA54oJwxSpJje1bG7tgT2BplDOxUz29TcRp35hCQC1SzUuJ+/nlSB1IIj1uW4G
	 ewQpzHl5WB0NzJA9NSSxxdkWa/8l8Isl6Tws/6MEh64qxis/rccta2sN+Pkh4fWAPT
	 w823BCSXGVzAt3iaUyHdEMUcF2f/ltlvQ+N9pHKFhtgcyErbBBn4SygcP7MS2/+B7s
	 567vGfFLDMfYK0sRxTTALosepQCCECR/3/gfXWTAqaP75jx2uMH/W+CkLmG5insFJx
	 G7KEA1DBK+hkA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100
 GbE
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
Date: Thu, 03 Dec 2026 15:52:11 +0100
Message-Id: <179630953121.127483.54201531801061673.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
> +allOf:
> +  - $ref: /schemas/pci/pci-device.yaml#
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: pci8086,2e6e
> +
> +  reg:
> +    maxItems: 1
> +
> +  phy-mode:
> +    enum:
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +      - rmii
> +
> +  managed: false

Why do you need this? What is your intention?

> +
> +  mdio:
> +    $ref: mdio.yaml#
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +
> +dependencies:
> +  fixed-link: [ phy-mode ]
> +  phy-handle: [ phy-mode ]

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
