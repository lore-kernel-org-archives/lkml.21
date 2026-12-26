Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265603;
	b=rYdb6qff9rEofMzRCpnBzzucXe4sjrMN60As+50IbDZwyH8O//besGOECwe0s8gnAcV7
	 ymRpNFRAs0IN0icQUE/aJmHzXwHXNa1adjh7TsgO+FKxPbmDOhoenikVdr0sboMLNhPUw
	 hx0dhssl27ecFyjiaLuKuY7gRZYX5ju8ySAHmNwlm6ennf45q9T65P/IfQx1Bh6B7ASIZ
	 aLUeMLQzNeVwIkR0uqa9H/xMqBcmh0v97z5sUaLgkQ1OSeUKY7XJwO0+jnKpMwCdxMZnD
	 P3a7IN+SVouynbWL/BzSoOltU/KiAMula+8pQM/kXP/eLFjxobFa3ppLpyW4DUJneCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
	b=iwNMPaXFhR/hXdu3dZuRZV2GnGqyA8tcAhw35T6zyQAVgWxus2QeORfMxOKCQbPJtiFc
	 Zj5D08/uDN2ElMPMNiwLIB9d1j0IhJ53wKf3A1zYhrCgsGgwspPFwD/Ssn5ubysYwN5s/
	 zG7W1lLe8B0eLkOYtEuANnUVbhWTcilrDwVakq0bni9a3q6oTM+1uOrRQnLGL4wFiMc5w
	 Mk+hR1S6M3pSt8lA7JCKQJjmXmXWH++t6VnQ24/D4O1xu8k6lwa1gqdrZpeaTg0WlsL6N
	 ydm14nfjqj6gCwLqY/Eu/jeyshA4Oap4FuErhLGRndzfcs/A6mxp+5iDYbjxAtr7gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3715F606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3715F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b95772f672so2280627b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265602; x=1798870402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
        b=Sj0t5q3COxdEEq6IKgc5kBxLQfueeMKGU91WP+Mgd753p2a4IcqY6B0ehRnEMutTgn
         iUGGVVI1u5NgL4DX2iNBipkYM12DND2Z6ChPNqXMQbXEpk5bqvtVP2C0pJWveOD9sSCh
         gkCLuzGA64fpPTEkNpzbmzs6EO1IY4mICpKjn7qHMH+EklCSoWlt1fvajkmFgqy/3QD8
         B2lKgD2CSv9TRAkf5nw5r6TFQ9sL8uwilIcU4mqhO7e9tOnoc7bbBNsvGQ7gyLxvxrwq
         +Wl4+gRD+/7ZBBTtBvYMVlJV04mpwQbfwoLu59wx8O+PhIIQEbW7z0rE6ustNHplvQri
         HmTQ==
X-Forwarded-Encrypted: i=1; AL+hErF8r3dn1a67qt96IwUEb1eM++AnqMArAAZEh/1lxOB17ZA0AM+tLJP+9HQsZ18wb5K4Wn8HTZoQ8gxZiYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5n+pXCeF9MCGTgi+o/gvwXY+SqO6nvuGcMuYue8ZnJbptXRal
	TWm0eWQF/j20mOr+gRdznRls2oZa+EQhM1YrHX/CaCUnlzWJzUEkx7AO
X-Gm-Gg: AZFdTZcohGdQkNNFnrpycohXQZgXdWXfbsiwPLMF7cYXC6L8vOFX2R7HBa5onomF1Tx
	6jEBDGRJfcswTBnQFBfPFoR7V3+li6bi2vcOBMyd/zJww6ue+uyD9w7Lmy8dQcxFIjZrOUabn45
	YQ56ZW3lKeyvhQ6WKar+Pi75Un3kvtZ/EKaUhDz1hXyG/x7YBAyN3A/Ju1HY+s9jQubA4zz+FK1
	031GSi5bAuI3l/y6Hr/B5sLjPF7sdy7vX+5sgCeYlMzGRDfAY7G8JIy/c8mNDziwUqkg3ZSB5w5
	fd53rnNhtLNfBysn2qKKvQzgdKlIngHExyyJ/uZ7amRG67FoSXIiY72BWomz8CPtjbhnwQGzXbu
	xsDNP69GLoJ2hJ9O+gZf86dllNt+DImxG3pZFnWM+zN6zrCVH7CaiFT/BbD5tsxHCuPVsXvOe9n
	RnHU3Y4dJn8cRaM93SfKxPNy/5WfVGd/JyKqvbgysOsAyUpmn5M3wS7pZRJ46K7TH7b24r4J9x1
	B6IIi9x3nET0GshfRmEmJz4iWcw+3GMq5jAlcok6q4ZiiF3KiNMvqnLlWnEVNwFT/w5q/f2IAE2
	XG4OKcNDoyl8u5PlYqpTasPsEUURnN5cvZP4+gtUMzUefkFMWP3E/Ut+K/1t5coHU7tD5VSygLy
	ww3GMTeY6bY5ooK/B7kXsX5mzf3lqtfk9Wcm8zTPFkcvd33Qej6Yp
X-Received: by 2002:a05:690c:e213:20b0:8b3:90df:3952 with SMTP id 00721157ae682-8b91925e1acmr26661017b3.30.1798265602238;
        Fri, 25 Dec 2026 22:13:22 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm82221827b3.27.2026.12.25.22.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:21 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a unique ID NVMEM cell
Date: Sat, 26 Dec 2026 01:13:19 -0500
Message-ID: <20261226061319.76832-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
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

Hi Alexey,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. It conflicts with this patch. In your respin,
"unique-id" would probably go into rockchip-dwmac.yaml instead, which
now allows only "mac-address".

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
