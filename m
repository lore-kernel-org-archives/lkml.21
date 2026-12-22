Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974973;
	b=yzWml3APj15diFiKOhnnyK3lWHTNyY3qUfjqvR9vjNysMBpEjlmnW0ynB+1Ak3+Padt+
	 B3Ydai7i++TC0MpV1t//Cgv9BReTRHAhlkksD1gRIdxB5JsMvyHVfN3tb0qFlMYOIWXBk
	 fscTSL6L2kQN9Z8HPGjzJRjErTohD0lymMbHH9HmR+G8F3rrylpDLOWKZWW1HU2OJBz4s
	 KXv+ktZSlV/5Ni0pwZwXfFVVgCqlNCr7czNZ5BvmX7JbhNaE3vIff0IbFW9lu+3uGtueM
	 PQSHNvfM6jUM1ww7vMouYTTW2Vzx3TiWUQkVk+87j6ln1jbIdO2BaNuTAM595IU3Bqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974973;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aVSzXWNiBtCMIzLgFajwBhiO0qqi9peNDL/FEeIOsZE=;
	b=N+r7mSEZVtV6PXQ4cQZS5nTJGBhwf7jyjJLneclyCWwV+qalL82HkrM/f0ylKadOhYiw
	 QvhxqlJOB762GeHplsOUvUWlCwH+blE2jDhVOaMkhg/JfnrTZr6MLtEV9RodboSeDpK4N
	 634dLKVdh083n806XvjrOk3ApYGAUwuazaUzwf8kJX14OqiOEdHT0397RQzAxrTDRjT/T
	 VjWOX0D/pA4IXCzNLMGIjXhzrC5pXIsTC0tJTaf5ZP4eNooiyUtk24ejUblYwKShTB+ft
	 XDMObq1JXbyBizKW0Ej1EM40nWQdDx2Sp3PJ9l6A2xv1RH8n8atmzWwliskF/i58fww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIAlVOv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF77C606A31A;
	Tue, 22 Dec 2026 21:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIAlVOv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3CB1F000D9;
	Tue, 22 Dec 2026 21:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974972;
	bh=aVSzXWNiBtCMIzLgFajwBhiO0qqi9peNDL/FEeIOsZE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SIAlVOv173b/VcrEgQ+RWyUMKXSe0xDYDja3sdBFP60mT0bgJ1af5Bok7/FbQwM+V
	 OMH0+AAuX4XygN7CLZw+Yq6+OuLTu52/kZoszW1NCyJ3cFkGo87eSi+ruQ39pttkR0
	 SlaAHu7vuvpE/Z1BgyznR3UXot0O7rVxDyxGxN4jkpiM/+4JSXTH3p/Syn7eCkkzPg
	 2Lmjv2LClTy3ldx79RaVztlChiRk3fAtF/Hl4TepNvVYPH/2zMZKUb8qympvCd00s+
	 dFJm7XbrGBthdQAkjWwP5aYbu9NlAzS198tDuIQr11zjRpbYa+O552Tqdrt3IFM+Hy
	 X2jPHbD9Shb4Q==
Date: Tue, 22 Dec 2026 13:29:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Kory Maincent <kory.maincent@bootlin.com>, Oleksij Rempel
 <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/4] net: pse-pd: pd692x0: firmware update fixes
Message-ID: <20261222132931.77513ecd@kernel.org>
In-Reply-To: <20261212203813.2704048-1-github@szelinsky.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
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

On Sat, 12 Dec 2026 21:38:09 +0100 Carlo Szelinsky wrote:
> During a pd692x0 firmware update, a driver op can still send a command
> to the controller and break the update. This can happen in three ways:

No longer applies, please respin 
-- 
pw-bot: cr
