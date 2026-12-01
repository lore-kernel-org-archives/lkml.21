Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160465;
	b=JUhoB/mWBmfMwB5W/gT66S5MWtfdWbWUCIrSRPJCk5uAi62/8pwNUcHmuE1l87AYHHpP
	 JHw9AAlS1XzXH069ziCCXMouMkqF8suHpl4RjY9zpoOpZm1pSu5039rhXubPmcoiOhYAQ
	 jE5M8a+xAyntCjTnoyL3uzwp9lZaBfdUTfnGHkw4m8ta7ns+80hyJTdRjG+hkZEemDLj9
	 xzl00gOCafPAeyUVsYRTdgqMcNOk0z/zewLcXeeUAyOOxadrWxMgNx4rOw9CVu4o8X5Db
	 kTU7iJX2vrhffuFoaMtGCVx1vnUvciSrR7/5e4Lo9IehcP+xZPHGDbE7Nk6X91pmHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
	b=jnirMTp0qsaTdWB3+bT6wjYMb1rw0bnEWgRxbEAEqyxO5FsR75MCNPPsw2rO6EPG4yRC
	 IXFVmtiB3GysJm0h+MYpheBWKVPjHv7P1MFu9i+ShlMo4Q2EbE1dz3NN1KSMiywL8VVSI
	 muicu1M3yB1i2CZ/yzv1lp3EHSbhvS5rZiEpvVFQ85n4cLNSxtv80Ox4NX1rHKT4gRhvo
	 NEk/O8DTSS52q6sCVnuWoJ14f0XCO9P5a6m6rsTJSFwBjW1JtwDNJiBIF2oPsgXx6wP1P
	 DxkcRGMU2cmLH1wS0VPibtjmZaPrZHxmF/IoOYL2zzXc0LR+EgLPUl9Y5rI3tRlmCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C598606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C598606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso6197248a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:27:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160464; x=1796765264;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
        b=wyi+UUZSh8aKenCfEoV312nAj9wL2KI34WZz3o1K0EId17tRabnvSYVy62/qk9FlQJ
         KS+XNF3hvhdMAhQGOP3Q08xM4CL8R+0RylBgDgSj/qkrFaca/IvBjGnSlRzWMK9Jgn4p
         CP9JNwdLBIL4g5KmDbgizvHKoLzGLeeyZ2jZLOMx6MaLE/ljcGUpGozcw11SkhuOgDE8
         tWz8TThQjfifeqtIh7Pz6NrsV6MHruX6r8WGylstj1x38yT2Nsma9PgK8bDXXyjIWVan
         Dmyv7ZhdJdIC4JfPpu8Wo7Z4sUaBkUFDSY6RTXSTnrsD+lQ2ZpFJPp5Qm8GjE2I0oIXx
         vLaw==
X-Forwarded-Encrypted: i=1; AL+hErEnYliM7OoZI1ylLVQUU6XM52u0+Q8p1FDvI0mLDqDv+AQpe5TEUa6YI63vS4vLMan+mqYJCULq2JpMu4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eB7p82V2caZClozwTSJlTG0iCFxv+NGRO95/OLjztcRQBfG3u
	gDLKQPzRniMHrU5HN5XjITfmZYtq1WcDoM2XchSNulNbFKM3/ckp6lf1miUgT8UK
X-Gm-Gg: AZFdTZcPLyKSJlPebH8kkXn7KwdXjL6pwiVy/niPqFTbu8qv28ietWgF6/y1jbyvZeb
	hjm+I5n8Tr4Jfnw/JC2RWnuZfhvLm22fSnn+Ddw5fTbdIU8GcPmcQKOp3zNkTyaBbcW6ZImCXzQ
	8R0OQ6cyAzuJBD3tkY5a8nfFEw16aak7vCXEmdevBZzlU9k6kAuAnLSvK3uYfrxUizIsZ19MBKr
	Y5+IDdbP7kzDPpUWiqNsE2q4NX8/r5Pwud7KIXul/56ltvuJsuT44RylRHVmYK1379WtJxLZdpQ
	gRO0Y5pdlZBP1GN18olCqS2vbC6HJmit8wFpjxwMoVBSXaEHFF65zKIk1VEjpdjlk7tc9TXSQiL
	R7BycbGbE/1u7Ne/NaNcDcuOihGu4IXaP4wIamDhNiYzunaqCIMcGqfE+c52OWW8zlJ8WBiEefP
	TQuLfu1vs4e2BY4QHk/nCGbuwuZWDvE1VEkacOqiXfTo4f47cvCi5vuwHwfNpYfkIU1J3+lnyH1
	3VHuFmwoJlJX0u/IklToZPB2gd+bR812UrS2WKjs5ZtuQ8spm6x4KXcuAKMzwr1+DjHaEMlrWHU
	H8zFXeRTO9ywTqdMUVTzyuXsOcIT6rZDy4cBVvOLXpj8+VmP8aTtHfrfoOtCxawRSz/7oOppSEH
	dLw91Ldm3xzn1yDUC0cZVXf+XN/5utscZG6wUFNTDXLI=
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b41c95da50mr35768001a91.47.1796160464581;
        Tue, 01 Dec 2026 13:27:44 -0800 (PST)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com. [74.125.82.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea3d3402sm4797474a12.14.2026.12.01.13.27.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:27:43 -0800 (PST)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7302395eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:27:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjNjvtPOazpBh6UvnVLD5vQywC/iYVNDNAZ17BNG1tKZSaRWZqEyJ6WIH1z7R5F+EboSIUHmlaufv7SBA=@vger.kernel.org
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr43336169eec.22.1796160462278; Tue, 01 Dec 2026
 13:27:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev> <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
In-Reply-To: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 16:27:31 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
X-Gm-Features: Aa3M54o-V1twhjycVptAzq2C781yK3WOouS5tkLW4cfM9KtC2lZ-5fFnkS7Gwak
Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
> assume you have the switch inserting the delays? That is O.K, but
> having a comment explaining that stops DT developers trying to sneak
> passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
> tree DT blob doing that.

Yes, the switch port inserts them on that board, and the MAC adds none.
I will add a comment to the example in v2.

Thanks,
Joseph
