Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965256;
	b=RGjflNnZfyrpBQL89mM8oP0Sds2O+J9GigNP3uNsalqOC7D9/UeT6z3ZJFgMBwOYh+nN
	 h9e2C7mFTBS/2GEwpRgZFJZRB41VcaLZHZl+WQ6RKUJ7n/qYt45/PyubZ0D5e19CUl6de
	 hXIwkYca0xmAOEGgdjXjcTNHN1Y1H+r1Jkn5DrJbzOWPtistFoS9eATXK7PzJfTRbZe4j
	 FQM7c4H3GDlXBNSfNe6fb6EjQkiyhSntNROKBSIPrCrqImse27tilf6XcXXQK1j4E74c1
	 p43ngI/FAAxKSM1pxqMEPYFbppxIdfmiAl+YtIZndoLWoQ7Okc6ezFXN9FioZJE/P8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965256;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tmnTPGHQ6JCzMRYknj4+OQokq8zAgCE/URTsL8FdWTo=;
	b=xFDrpBatfFHUWsjdeZEkwIfP11rKu4lW8h1V/+KFuLI6J9BzmW5+2C5bwiJk6UeukKJc
	 zqJx9UqIN5jl7Kv6mTDg5AF+fFtB50TUKAoqiOuMuUkbcD7SBnwacV6Z61ocf+nxUerTI
	 4YOCaYT60VEdvQ7+C7V6POP98H+IdxNcbDGAB3sOJ5oX7JgqyI4yi88Q3r0kjKOu67hS4
	 6WkOfDq4UHvniSuKzZi40chG3MnncW5Are5TBbWbkNVe7mff76Dz6n8SRRjw6rO7HIaGG
	 TGV39vNYqhuZ0EBHq+uCpVHv3eHWiINr6COl5ddhQoJofoRp7MX3RhsxAVjcoDaTOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHUKM0+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACE5606A31A;
	Tue, 22 Dec 2026 18:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHUKM0+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EA91F000D9;
	Tue, 22 Dec 2026 18:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965255;
	bh=tmnTPGHQ6JCzMRYknj4+OQokq8zAgCE/URTsL8FdWTo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AHUKM0+Q4y2s9Jz+0E/Hn+fxyUJDV7W8VIqJMdNeHdHtQfrVaTWRCva6jqLkKXk9i
	 jTYw6e4d0DHi9p0S3M3Phgsjry3BmF3EPhc9TMgjPxpWDbiHkSSTa5qcBJ97pXb0al
	 4oArLWUqo9Xi1847BCVKLXr7TNJTwnM430WzHOyyX9XuzePeGvODAg5NZdjVSQogbX
	 QYi89qDHFWmQOs6SVpMcOEo4hbpDNy3FyrLtDE3ELae/0hekmddMPyLiaJFz/EfjU6
	 yjGcSIu9rbW9yifPbs2s+8uGa4pKVuI4tPD/i8lwPwgY+OIcHi2Tz8xoihbtQQklqt
	 j251GC3ZUlTiA==
Date: Tue, 22 Dec 2026 10:47:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo
 Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>,
 Zhengping Zhang <zhengping.zhang@airoha.com>
Subject: Re: [PATCH net-next v27 00/15] net: pcs: Introduce support for
 fwnode PCS
Message-ID: <20261222104734.3c54d495@kernel.org>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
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

On Tue, 22 Dec 2026 17:17:56 +0100 Christian Marangi wrote:
> net: pcs: Introduce support for fwnode PCS

net-next is closed
-- 
pw-bot: defer
