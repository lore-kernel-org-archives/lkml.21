Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265606;
	b=SsLgd/hkEZzhvbeb6EOoAlcvzBytuxACMqlQQOGejUVJoBSFYhddZVNgUGRoBcbCw2E5
	 L8HMqsoq7bz5cNBZpPQH7sjTP1k5UbFLNbgcdMYmAJ0M0IsK/TuvZexbwI7ckDVpSzauu
	 uA91iKmRGKqCNYM1u28v+57Xq9u52TIN+nNso9qZ470UpUTA3US6E8ODiYrQWnXqIAS1k
	 Fkgbd40bXOoDGQ6mzZ6XV+GAIrs7CeYOWV8a9ArNcrVZdO2lFrQr8hMp6U+lI1rNKgxlb
	 zBiIgNp36WOmSpnaPIlsEflDwwIwfLMUhON2r/iQ7RSf12S/rvgP9XDj+Fr7BqGz3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265606;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
	b=H18zjnmg0+J5kRLZxb0Fw3EVrH/uNgb/QEudgKicMVDBAZj43155a3mp0XC/jjsB+NVZ
	 vjKs2i6YwRAqRIxBEWdcVKk9S/hAOEfzV3k3qHXQDNHze7Fg4Hl4b+fRazuhAQyp5oSf4
	 uho6rfEUaVw2UCzNrmCex9uk7i98Co6U+Nbos7X9O9g17/34jZ57L8Uy8E2fQ4IoFc2kD
	 fZUoommzweLLuGHvzvrGO/5YtmhXWrFdyPVE78vZ0pEjG2a2U/NVWgo0mVCQRhCaFfelM
	 +t/y6QGVOuSlGKtIwA6yvpWBng2H5P0l4drMelpZ2AbhbaqAblP86JU+dCEsfIh6tGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3CC606A326
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b90f99dfb4so36092957b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:13:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265605; x=1798870405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
        b=Tcgo1YldAL6sMs7nsW7VKAgDrZHA1v58J6HJT9tGPSARUp1Nz47rsJ9txhiZ5fA8j9
         9vKlpd3jlL/alDgwNveD1Ef7x50cl+lcXFF3XLdgpov/vcAm85Ugt8ZVJdSToptfJV9n
         CLaJ23pGYdB72/clVak0FmGiBWQSMRCzFXVETvdQXW+5RbJk9G3jHQnB7ZniypMVdk01
         ZmriIN3cdTE86gMxttUPeAD93KhprsG8g1Yp5GqMALGPAVe5ApthHiLLHEHx63dzHHIE
         ZQ3QVEf/8Qyzg6bpCEbYcknmsidVsQc5w5FKaX1uagumNFAyWkHl9T1FD0trjhjgL4VU
         /Tng==
X-Forwarded-Encrypted: i=1; AL+hErFVixaTpQGHvp+rug5Cyu2h6UJdg/t+3ikSS39BcXsILZ3eDMUr38yE/LZFarPk6h7IcSBev0VK+Q33tss=@vger.kernel.org
X-Gm-Message-State: AB4q+uED2EFrdjUWgLsDLalM3/Gy2540Sp3I37p3VCa/2MKslpHyxl6b
	wG8YShOg7F4TgL5ECmFxXUMUZodmZ08ivx+vmIIKR75A9TFMJ1b0l1ik
X-Gm-Gg: AZFdTZcaBa91WBGUEVHvhU/DFD2BbLpgmMZ5HfBOFe79zyaburmyZOmvheLR6tzLAJT
	tTw6Nb/bHqtRbzzpZkMK1Y3Z3RN4yPFFg/oho+5JERf3iFSVrms4aEWAOaQNxb+Bn8/tLAZ3KBN
	QQXcKwOCPO+1RSiH2wS4T91/pn9pocj6ExNo2O4wETNqwnvlBbezqQoL5x1A5ZbmA5018sGItQ3
	jd3b/N0ptvJEaikVzHk4qwZ2y5xHwfgRsMVfoDSqQ38I4tD3R01M5B5gfDZFqcA86HwgrQP8vrO
	I01KIdFR9xcCUJHbRBOOuIAg/aI666AGlBzzqLtp4hDFmvuZUtv9QRk4eWFqptVEy3kOBSnQ8Su
	OeqPFYgr7Dyo7VFWj0k/8ljKdiGUXuwb+2Bko1rssIM8J0MhVTBEI7inTdDbJbw4vjlutu8c9qV
	pZUBcYvWMD6q6tD/cgf7JnIqMyI0kXnWgk/sw4NWiup6e+MkLdhdqTgyIqPzKYFRzxwtRMK1luu
	JJqcspdmthzsH0gZyRmAKzoD/Pt8WhZThA9Tbsui97HWUjToUPdS47GfUIil6KNx85dIJL3Stuk
	DU7aKSlE1qwozJqLQj1tPLfzGscsNX8H66SsriI1gI5IU3meRJn6dy/oITgXFzy9xTtcCl159uw
	RmgC7QYEvVaF4l5pi99uRxNbDNoIIEx7PNBS0HFGXYeAtg+7SpVPeZg==
X-Received: by 2002:a05:690c:f8b:b0:8b3:bb2f:4106 with SMTP id 00721157ae682-8b91927fd2emr35955387b3.31.1798265604964;
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm54539377b3.21.2026.12.25.22.13.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC Ethernet controller
Date: Sat, 26 Dec 2026 01:13:22 -0500
Message-ID: <20261226061322.76856-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com> <20261217-umac-v4-4-5b09ed224277@9elements.com>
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

Hi Michal,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. Your example uses a mac-address cell, so for
v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
other Ethernet bindings now do.

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
