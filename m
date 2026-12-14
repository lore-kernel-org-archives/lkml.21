Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263595;
	b=ZE2Qg8ylV9VQRbGCuyyJbnL1lg29g3tdmQPofcDj1cYByCnoOBsW5y/zPy0hYuh0HeBz
	 nFzweuD7+sUvdTCuiQdv6M0wAg8EfD7EJFXokLU5Nvbq7ioBsB37zgGS1SJecgkPP4l+W
	 Bn4klwES2KQbu7Lx2GYpT2+rb4hEAp6dHYtnjo+HUVvCSB2tMSjqlFHOb9fSnldBFKzMZ
	 lD3KmzGuWIZ55YtsHc+dMBnwvTyWZLj+HVYWlInLj18eNA7excmq5y4fF8TZXetD2EOXD
	 527VTG9MDXu1J8BXQYVw6kwUVZW14s7/0GeI0eoJ5e4nJMCw5ni/5ZZTb6H56n792Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263595;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0odIshNZeHJZg26wmUna1Yjlo5/r2CRf63fPbXl+oNI=;
	b=DZrqPVDYINOhmLD6W8PTaqrNYri7prsCGc+bJxcm3SQSc3wV5KOVHcNy8IzXSTjyWc0M
	 /rLYrekLz7y4nIfh635hPHUehI75el9gmqQVtd33fprRGKnoWvmHEr45AO3dcO89rtB7h
	 JJW9reg/9YDnOvFq6Dje5j/kH1k7SOUxeT3oQRooRvkC6bf3aFtiXQ6NHhmIMarbLx5FZ
	 kUAexHcvzTlOMdpJy+syWTi6k4GluGwbRd0zJOjrMPOa+ix/ssNe0lT/BPqufxToMj5P0
	 VFJ47jubZ55n3xmWVCto1O1fNYy57SLwjBJduADqMrVXbN489NuT+nsd7OkX+AeM2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MLVkvWxG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D874A606A31D;
	Mon, 14 Dec 2026 15:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D874A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MLVkvWxG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=0odIshNZeHJZg26wmUna1Yjlo5/r2CRf63fPbXl+oNI=; b=MLVkvWxGhNts9bjIv//moRXop3
	pyaaBLbBhQJF1VbaoFZ6aJxZbvbilOqVPJIYeBRz6mMKartDYhwmBozlG5bb0bXP5Q3FQtNPc8fun
	4YtE1JlAQGixk03eDuJtMNlPU9LkvcD3TeZKcjYcX9YF6W2MdYGMenxuQMrFLKsX9rWQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xd8M1-00577S-NW; Mon, 14 Dec 2026 16:52:45 +0100
Date: Mon, 14 Dec 2026 16:52:45 +0100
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
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the
 MT7620 embedded PHYs
Message-ID: <ad2a077c-693b-400e-8f58-8b7879a9d1aa@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>
 <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
 <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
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
In-Reply-To: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>

> Yes. I added the retry logic in v5 after Sashiko's review of v4.

I will ask around, see if we can bias the LLM to see these sorts of
bus errors as fatal, no recovery possible, because this keeps coming
up again and again.

      Andrew
