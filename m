Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110303;
	b=SfXB3lpjtSFoQkJdShlwPFCjjNqPJStAcxYEYuVMXz/YSSSyD4IIyljVcurV+0rkcyk+
	 g0NnsbU6NNVDTNDp/3PzCKgjYW3MqkHV8l4LdzJHYlXNjwihk0vubnUhKvY5qA7x0vvSJ
	 UkDuWlD+WE6y0Rm0ffE2PxTepa5r4IZ0elgSYvRgkw4uTpn87+Eyldk2hUUDbmjOoC/HJ
	 TGNsYwlkPXOsNRkPp3tGmJ7v6llGp3dN/ANF+DJN0IcDkPPcfOiG9NqmIUt/y2/uqVLnS
	 xJ0TYM/wlLkt6sEum0/WTRSI3e/p4BtwWcP1j3uyC585crC37FKCc2WqSLFS9rAHSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=FbKkUBfT4W2N3xb3fisU7DlZgOULoK5dcu8SMRiN+7Y=;
	b=v3zlyoViQEnLoxMDZ7RIohfpxCjWBZHJWr/Kp3DERqj4GAGPcYcB4HgsxjcEQ1n4KcR5
	 0e3OUYcgajGmyXuaqNvY/VI//d6ybbK6cKpRYX7evEtK0MuQwcFuX9FF3nlus36KRwvQb
	 ZyOnKH2/i11tj6DCGb15OCk3uSEoZbqsHU5RhEnICLAya3q+fWpQz+Em526WLOJQnoTm1
	 KBgVgKbsylcy9IBfpeT5AS8LlqOvljdnEpdCvCS27W5BkQibAIczic+2/PDj9JNCoNk15
	 UrKTbNODLdl8XPh5EpnfcwkAIeV7MGBtoi0b3AwO1WuW05f7tIvUYSYF63QhaoWhD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=B0kbRKbi;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97E2606A31A;
	Sat, 12 Dec 2026 21:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=B0kbRKbi
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 32540E830E6;
	Sat, 12 Dec 2026 22:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797110300;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FbKkUBfT4W2N3xb3fisU7DlZgOULoK5dcu8SMRiN+7Y=;
	b=B0kbRKbiFIbszVHA3BP7oWuk4rUjcT9uQasnM1sakRhDty045tyrbRaGm8lYKE5Wp4Z19o
	PvR3irLz2QSuRhTEjUzGmkkJs9XaPC6bdN96grLRLUGM++3nMEnSGwzJYkUV25LhF9Ei8s
	HZBM9Ob/4o1RBMiD3AszSz7JeshnRNytEzn5lUq9yyWGogTo/RWuTj4SPU9sizuyYv+ch8
	KD/rxIKN/iWIW0m4a17H0AfUtfdUtk9Cih1e9SrcjzIemEIIrwo7PCzJgFRY7p7rsMe/ip
	L5cXq43+7yM8OJxq+roE9iUVhbznSmHIvp3h9Zt0B0pH4tWvD1jcipMpHy1g6A==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 0I20NzsYyi9U; Sat, 12 Dec 2026 22:18:20 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 12 Dec 2026 22:18:19 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
Date: Sat, 12 Dec 2026 22:18:06 +0100
Message-ID: <20261212211806.2715670-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1a13f9df-8bef-45c5-8d46-bb5f7ec3d7a4@bootlin.com>
References: <1a13f9df-8bef-45c5-8d46-bb5f7ec3d7a4@bootlin.com>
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

On 12/10/26 11:09, Kory Maincent wrote:
> Ok, I will try to find time to test these both fixes when they land.

Thanks! Both are out now:

net (lock and firmware state fixes):
https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de

net-next (log a firmware problem only once):
https://lore.kernel.org/r/20261212204117.2705444-1-github@szelinsky.de

I am also happy to get your feedback on this series. For patch 2, I am
still waiting for Lee and Pavel to say which trigger design they want.

Carlo
