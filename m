Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733684;
	b=ZXnbF9vCqofYwPxKIYvLTZjJZ0tIneQ51n//wfMuqkY03YcAmr5D7khlWBWkvGxNrbjy
	 9nT6aQCh4/6TCUcChwFIllb2VqeOVJ9r9T7KntMWdnfzFvsHYqsqFnM2UkEjCmTLMRCga
	 EuIkBf5ev8wJyAwPZ4eF8nl6QqY3LhNCPgTcsSBLKW9VtYq3MKthdO5SQtRGrQUs/3S1M
	 qOdJNHY7V+poxCsHQZ5A98ddV96OOm8f/N59M8NV1+b68scqklMpZ8P5z2OxeQjBHqn4J
	 y0SoI/25+ErRN58oMhDpqShKW90Nf6HcJkWwlnleTIrD7nVpw3kvZzwnnFMJBB22aGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tTsJxZ20nYgQgEXaKFubQ5h8G78aj2R3uM2rYccOaoA=;
	b=w8Czd5BXMNIDSJEkHMWGyTRHxyeskwGAzlgBGtk2DqQIXXjyB03AKT744+dDocqmgogu
	 /rxkix7+9ro18t/uvad76OKwvcjT4p2MOCE1q0N/qQ4GcXVajgZ1RzObP4fUiajG3PtR5
	 HBb9oj9C9gPBh24aT7V+obz59Ng5AESz08L/I74zP/aMzwQ5omjz8GUgSfX5y6o55AspP
	 5VWNokg049RvEtU7Ra9GakN3MwqnS5rfakZbhQbVyqAvy2I4yscX+P7cm81EPTSmYiEJA
	 2yCVFevnjabopqLSdYMSu40GAlj6rg7E4ypHrrxsIhxoYIJ9ccR31xagU0hgumb3nHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GS/z8yBa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C8E606A32F;
	Sun, 20 Dec 2026 02:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS/z8yBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA6B1F000D9;
	Sun, 20 Dec 2026 02:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733683;
	bh=tTsJxZ20nYgQgEXaKFubQ5h8G78aj2R3uM2rYccOaoA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GS/z8yBaVnXUO9wxAqNh1qMfs7lm551Z+6Wpz1ru0QlAWa5vWAfVSKIyiQk9LxR9y
	 dMKpZpUeBbo2ZQMib4wjOMfHpe91aERasOzX0trSA2/B2KzkGhw9HqUSrbOjYVnA6+
	 i8bpPubWePS05vKh8RtQNqmiodRz4s9E0gxEaDev2pZY9nLEojLFeGg3qaSIcg0+lk
	 eoDYig0l0apFFNS1ceuUM2d4e/vXJv5fkQXZGQdGecQ6vVpyUs1trKOjI1A/RMcjOr
	 pRVXV39tOuJ0590jcfryaIm7bUrPBxC4GEuj5Jbg6qYxR6iGw65fxPAr3o8vrK8ABU
	 3K3BSDKI07oTQ==
Date: Sat, 19 Dec 2026 18:28:02 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, roman@damex.org, maxime.chevallier@bootlin.com,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH net-next v4 0/9] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Message-ID: <20261219182802.76e1ffec@kernel.org>
In-Reply-To: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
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

On Fri, 18 Dec 2026 12:04:03 +0100 Kory Maincent (AddSecure) wrote:
> Support for the TPS23861 controller spans more than 15 patches, so this
> work is first sent as a preparation series.
> 
> This series introduces new helpers for conversions between uA, uV and
> mW, adds VDD and VPWR power supply and performs some cleanups and a few
> changes in the TPS23881 driver.

At a glance looks like one of the Mediums on the last patch is now.
Not enough time until PR to investigate so let's revist after the merge
window
-- 
pw-bot: cr
