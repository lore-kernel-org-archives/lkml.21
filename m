Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947627;
	b=DJ9RWBW73wzZSmZy1oqkna/ywcPcZmM1VEBdwY8VVdXFHnTCaG7x72oWJgPVWWgcd9Bn
	 0gcl9Ik9wxNUfbSfTCmBqbsmQCQa2dpBHdRe5Y1+d9yJQyp4ksYQUn+JHCPiR8+ZXWblD
	 yEoySxdx+TZN/h8tP4d05VdwTlPjpmr17I03dpzPKmAT5cRSAVQo9mIKvs+b01mstxpO5
	 FK6jpzRlVaO68mc1dHzbiDAFLUR2xdJhVd6qK7qwza9dSIgaD5D4wBCfdS/FX+btBoyEp
	 e0EN5wBhn3pAND4gIy5UITjf/3jNRElxp6L+/qyN0yVWWjdgyz5Btj0kkQN+1ep3kRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947627;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=LLfM8Pg6QxKAxurpUoy5XzC+iW0BqNcCjdfxk6D/p9U=;
	b=cwyQeKEiejvg85WNW66pso1gLy6oCw/pd6/lspmn/8FqyT/tRvTPJxjQhcpNCtO/5z3O
	 aZPhsD91oIvtRyh3LeT5rgoZLtGfoLQOU+QIEdxeP6ffLsz9h7iXOOd6EVEy7tAr2jm+5
	 EmlNzSXhXVeSW+/BbyO2p9w+LADKtS3r08liq2Ye4++hMiLxcybJymCunliYvupit5qYe
	 XQsLCnI1OSEve+JYvsQE8lifIK35ZtYB/xxbn05ziFVcpOGrKU3iw0ZxsMsVHDuG1i+Wg
	 Sac7Z5JcxmDekT3EPTxTPRjHvUNNl49cJXLtJGgi7rJCcvfb4ZeRh2hiQTyPCH28WPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="C/VknczX";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C92606A333;
	Tue, 22 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C92606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C/VknczX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=LLfM8Pg6QxKAxurpUoy5XzC+iW0BqNcCjdfxk6D/p9U=; b=C/VknczXRaQgByE8YvQqZS5tML
	xhD1GsCaFisyXCpvYKsYIIBqf1jylqg9oWVALYRLQ6xFZLD+8eVStWOTBCHkLk5VuBeBVpwLmEbCn
	LkEQhpl2h0CJ0LvCBPoPhG+MsJPrTEHys2Uz4KTECs9p5ahU0NM+g29tEa8FWKpuAejL+ex7Lmz7O
	L1i+4+OhNC4v1wC7oMLTOioz7+oRaRbHef6eUFU/+OL/EMZ4SO1dK/PuBt/2fQMuKTZAO7+2d9UVW
	BN6p+zaI4L8xhg2xEQWc/N+uRR+LpV6PNNY6ygiFIJCqCeNglPssoiYdAiOgZDf7wNuyDBqIQq8dO
	eS8wD3bQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Midgy BALON <midgy971@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:53:46 +0100
Message-ID: <Br6xKgiWRiy0Fm36han7vw@sntech.de>
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 22. Dezember 2026, 14:44:38 Mitteleurop=C3=A4ische Normalzeit =
schrieb Midgy BALON:
> Device-tree side of the RK3568 NPU support for the mainline rocket
> accelerator, split out of the combined series per Krzysztof
> Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
> support for the rocket accelerator (driver series)", sent separately
> to dri-devel) does not depend on these patches.

I think it was said before, but please don't send multiple iterations
per day. Also please not directly the next day.

Please let actual humans take a look at the changes.


Heiko





