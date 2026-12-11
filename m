Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028393;
	b=MdE98F4z06mlaKA+bzCs4JApOjaSTVpnoN6RI9OHqXp1v5H02IpVv18s2iwbEQHj10ir
	 /U/u9ah1iRInBrahlNg7GtZ/mckV3bJm34ZpdH1ZdOGSYsEkh+iI4lu0qG0XxqysIZj2E
	 oBTgb4nNTud6y2UQ/zWyTYbPsoBztR1gFVJJVyUhveeTsPPtI3AyJ3s3cnH2/vK/mo7/Q
	 ntKqZCZRu14nYA7njhjHR8+OlmomeCKzYv67tqpHR4GZOBvbzTFIJU0CTcbgKt1YWqIzO
	 dGE6EhbMM22Dl1/BXoSKNvCH3rX2vRR+UPDg1rTdPnanjDALHApZLg8c22z8oXIxYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=QHmgw1wgUFmglrI+Z5M/TtPS7uq2NqKaTD3ASCNi/svDpO1cNJzChAmYKA8l1KpiywPa
	 VrUe9KcEfdVfdSKHPPVxrmKSlVOYEPYFdXU95TVfOzuivb5Yn5U2IHV+WbAJZYSWcbD+u
	 peNaHe8SS/1Oi/3UL9UCnrPQfP/Rcloqr+/QdKUYv2NuMi8n5D6sKwh87esnnJgYUXOCM
	 zxnaMxsqTBqJJp8XfOKyTeewjChgAhMErfUbUYftRYo04ikQl9bvHSk+GkV1psxsmmQ+W
	 b59reK6EFomEju5lW25AJTraoLBmqfMMuqIa/qgM4Tq1JQkiFQvJaOT+N/WbF5pD35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGljMVtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036A1606A31A;
	Fri, 11 Dec 2026 22:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGljMVtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540EE1F01563;
	Fri, 11 Dec 2026 22:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028392;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AGljMVtO8GuaEaME3ngeg2e3jBWSN9JFK5OVsHcOcdgejJYj05ioXqPjo6DUoPaYk
	 LrtKccohiwnIziMgdglQURneg05qJCeIsr9s6mRBWAvm80wCk4WRoC2PrtQW1l5rUP
	 laVwi/G0ttfiqHodjDQ4+T48WeC+lep6fGMLr27cDlY7uL2l1n9hlAJ9ahGxGaZ1R9
	 cY8pIblZd/zFRE0MmsZm1UUmjRPk11DqCa0XE3c53Mxt3USH+QJjzCLG3JgCxqnbTv
	 1Bgd4ILF3lcKgBbjVcU1F6zAYEM6qigwOsBoRreE/kzdJ/Ya2lS/ma/jS6TDB2D7Nv
	 hSsa041nVh+MA==
From: netdev-bot+sinfo@kernel.org
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>,
 Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>,
 Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Ho Jie Feng <hjf3108@gmail.com>, Alex Guo <alexguo1023@gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
Date: Fri, 11 Dec 2026 22:33:10 +0000
Message-ID: <179702839082.3307.10475762083942759217@kernel.org>
In-Reply-To:
 <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
References:
 <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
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
