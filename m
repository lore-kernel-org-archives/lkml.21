Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287085;
	b=ZHYEK7lBlqI7RLL00oBN8W7mPpl31dJLeLLKUb+afMMOXlI2O1/BG0eLEf49x9me7JUf
	 ZNVHcS+LmpKcvY3BCaPO//ttHjV49lIeRhbLuZJVyCy94+VKy3U+Wpw9Qy7zufGFrxYcD
	 77jzg3HGaAyiHYvPmBoscmVgTRVDJrHI5YXh1lJzx4mmnIjYrWVlmETeEIa0+BiDucI95
	 fhIPPlGzCj/V8xIUul723Ex0LZgX8VUAwzVN/5cZ5QyC/ZeU5xKAuIQBh4iqI2DM85E/v
	 rDY3U6E8Uru4ULD9R0gjpFnC65kJZmpsUGebOn5ncEl+VWs9bozJUtcnXBbYSczSwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Q3iVvRJimkNdjJQsU9t3KYZPvYz4kpN3SgD/bj3l9LY=;
	b=TcP16OG4GDWe+UkAQku/7M3jnvYHrx38b7VNhCgHqdioGUQMBhyfLcN9woGBo7CBHOFe
	 ipm0qjZwLEgODh67E1SkpDwgcSiP2pxOWHuaAN15W73g/gbZJ34oTaOAxD/Lr92cWaJcW
	 u3Mw18HFGnbr5xsHs/Jl8Xd6dzhmqO00GKQ7DDbQnm6sb/chPqZs8S3vDE80zLrHn1C+o
	 DdU0sRKw51X3ZPwgzt3ejrQN9zyQYKAimqcqkw+AZpkexPEdpL9ADT/Fe3/z11rxBp+ga
	 7WtU5jBt6aZOxvjVFcCcOR3hV4UrxMJekUnDgQDSrrNgg+njsiTD3PaF8j0+B4tlimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EK7RdiJM;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E596B606A31A;
	Sat, 26 Dec 2026 12:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E596B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EK7RdiJM
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id B433CE83940;
	Sat, 26 Dec 2026 13:11:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q3iVvRJimkNdjJQsU9t3KYZPvYz4kpN3SgD/bj3l9LY=;
	b=EK7RdiJMoRAgSMJ8hVASo2sldEg7xlTfgpkdO/tMChxarbLzJmsuN49GopFPgnpNVm58wo
	cgY7pNOasA5mddC+oIwlzfUzGgeKBBzihjWs0hhOk4zj92my+JNQJev/MFK5XrrqSbR44f
	5mEwyN6oHBcu6wiT45fPb8AxAPP2EKiDLX0flADmBA1kzxQQrMEQUKRLxfIfkIA/7cyZZv
	2QNlveo4a4O4ukiqzzdmuVI/ANZl8sqzZQMuz7PdoxkZ6qySCRZWbCXguV2yvvZEjeYLWC
	5myasHy/amwnLgM9smttRLc2zdJRSUKA+J53BJZafL4ir3CXjScH3iDp7bxI9g==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id vj7C4Sd8cEw1; Sat, 26 Dec 2026 13:11:22 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:11:22 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 4/4] net: pse-pd: pd692x0: restore the firmware state when prepare fails
Date: Sat, 26 Dec 2026 13:11:10 +0100
Message-ID: <20261226121110.3977598-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179742471675.3136.2831325888071336452@kernel.org>
References: <179742471675.3136.2831325888071336452@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 12:38:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this turn normal PSE ops back on while the controller is in the
> bootloader?

Yes. The commit message says so in the third paragraph.

Without the patch, an I2C error during prepare blocks the driver until
a reprobe or a good update, even if the controller never left normal
mode. I think that is worse.

To handle the bootloader case, the driver must know which mode the
controller is in. I can't test that without the hardware, so I'd leave
it for a follow-up.

> Could the commit message mention this as well?

Yes, v2 mentions it.

Carlo
