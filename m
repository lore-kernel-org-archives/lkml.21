Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775858;
	b=E37xk+Sc8u04xQZdXTYgcEE4irHoYNRbMQ4A9l+Ff0XJR19wlFZT1GlOYjRAMsNHenkg
	 1hzhuejt1vIxJt0MpZubSanZLUbLpUA1k7htmiy2rUm7yRvrG33vpenjjHlZ1fqYNyUrP
	 nLhZNqZRwkkN9V2OIZg3g4LuTCJZXhn5lwOncu6qlIgv2ArqcGmbMZgqFLmUKIDfV1gD7
	 jT6eL1Pb+IRCwqzHgtnBdYudQhOoIUpJl3J1fRRmxXBFaGLc5itYB10dXr5B7tuSVj7Zb
	 7yHU9/zCXZW1YL62zluM8QLuPajZ5sTD8rWux70iOKI05d9ix/DIwe+DTvWeIhkUWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775858;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LEU9+3uYbxoX9dtA9WKWWjL3SoTh6enBI+kiEi+Gid0=;
	b=G11IY5qXzEiuDc+bUkUxKnQld2fRjR0NtaHHVaA3HgvB/nJBtMB2/hexbdUqBMMA7Syd
	 WVi76ELG6N1Yp+TN6k9yQoXEZEygrMb7NdTBaWYhdwaQKcA9oOmjUzE+NIsnjIuD5rjlH
	 IjxfGM0OJy5HiHjMZVu4DQbKcHPAIzFBVrAFCOQ3DjA3f+ClbVd/v8st9GiEQBqmVndPt
	 zDsgIAPuO3j5FSH/3wp5K7Ye9JZfi0LQx7H+3e48TdJykfO4B/TPVTZYhMDzEPoFMcsrB
	 fes3gfzQku2dz1CwoFc4fOhcMvJLeaec9jwa91hn+DK2PD4EHpc1wBe+PFWbiv3FsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=0RnvYDfB;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC2A606A31D;
	Wed,  9 Dec 2026 00:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=0RnvYDfB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=LEU9+3uYbxoX9dtA9WKWWjL3SoTh6enBI+kiEi+Gid0=; b=0RnvYDfBfxED0Rkq+/ZgIhy9Sz
	ztszdkZhvhg2PxFoAvwdpGNY4ng3ODPgsJKSJ7NY8aHnKrMUbTrPdoSfdwRI9au4Rr02ocHcPU2RC
	nzO/ANFcu+6yiALei9WKap6S1qvboviKI5/0ApuV0aQHQiEnePAovNpuAYUMhaRLdyTg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xb5TS-0041tA-2y; Wed, 09 Dec 2026 01:23:58 +0100
Date: Wed, 9 Dec 2026 01:23:58 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	"Chester A. Unal" <chester.a.unal@arinc9.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
Message-ID: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com>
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
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com>

> +config NET_DSA_TAG_MTK_OOB
> +	tristate "Tag driver for MediaTek descriptor metadata"
> +	help
> +	  Say Y or M if you want to enable support for MediaTek switches
> +	  whose frame engine selects the destination port in the transmit
> +	  descriptor and reports the source port in the receive descriptor.

I've not looked at this in too much detail, but how generic is it? If
there was another MediaTek switch which needs to use OOB data, can it
be incorperated into this tagger? Or are we going to get into a naming
mess?

	Andrew
