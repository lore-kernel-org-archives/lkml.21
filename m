Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257524;
	b=gRie5tP82fvNRK+5nvzPiXA99fmRxiCmIbDWnbmmV9oN5ni272J9in8A+ZY+BIRsLCt2
	 AsJP3EhhtpkeWj+vJH2n1pZ1a+biGpqfxtz4XyGwwbV14aZOun9A9x5GBtGVdlpL98w/c
	 aB3cghKyhk/D72Tgyd4I5TgDHKI3Z7x+vxsmdRr2Ywd+Rv855rWYeD4cITLWNAQdHzuo/
	 YwMWdax1e6KHJIsu5xC/WPkBYxMLUcbTJbdkP8g9t++dgBsSSnEhvIqv/KzrL2Ylu62+l
	 1GjDmK7YFVguZ7dZEu/1GyCjBWmgGvU2JjnBsH9KN0BmdDME1Sa9WrDgF00tAB0NSiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
	b=GKS24zIX4DyuNO3RHhdW+2nkT5xfKfs6/hIwihcsuwkiqDLY1Bion37AHyYiAX810uHJ
	 9t2kEpEMr9FRhsmVDu7iOiyRNwv7yvAynG+/QpG7Ug0qf9CbKlh/jcSf0mkEV/JPsLiHu
	 Di42qf6H4dDtnUz6V2NlqFauFCKgf3jenRTIA5BGTC6gOLCJq7IjcZteEovHO1E9z2Na+
	 xHpOuMpUhisGdVcpkOVKToUtVPeMCTxXsLhegZ2gVvbw5ZnQmLrCWfd+npi8A8+ewqyaK
	 mCcigUOnIdX8YwA5VTC3ixDML5AxUbhf3MdKe0HqYhb2KaLZnQGALvi6wXRJgRxOi6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C863C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C863C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67990a45e02so2831561d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:12:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257523; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJ8+47M5u8pBQjlOuVWzVVLZuQljoLmo9phJ62p2XF3PLiF0TWaEDnn0yPq2XPYFr8
         DaBoE/X9vQ5x/G3dWTMxSloUcY3xuUWdLOox+HHRXK6K4JUSdWOhMv5IdqibhAmd0l9B
         SN0MghxHMp5J0p+i+HtJkxjRDoK/PcJ7lgOv6R2YJEHtymJVSyPNe2uKNFp39ozjIrMS
         AFXjenikftPvJw64kzhP2XHiRaTpDmDOsPDqa0V8RGxTUG1KqCp+RvjkjIWM+5tZivBG
         5LM5ytwhsWYYYAc8j6AUeGICc5OuSqlAZNZq9hdxlswGRo6J+FcNXAmxx994yn+q0fQN
         CPkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        fh=Upcl6tlPQbod63y2yf3IuK11urW6Q1cpr8NbLAzPY0Q=;
        b=Fwocf93p+Ze6H02lTRk+yAjY1SoX0gAUki1RNcvBOW74Wln8xOUT/9U9MMRUZX16p7
         /yPsUrRguHi8UjL53MSiculBaWCfrzsC94rzh0I9TyN1efk+SLkwJNh8v8DdybnIzXJA
         b4r9ZVUNDBHaLHvyemXRx1vulc1/6s5wb2UYL9ly2DhxWIfeULOaecvFHJt2Y+2fC+/o
         dACn3s+2en1ZrIc6hKt6kj5C7VHjMkJv/jpw3wB0WVgkboKc/tg0wDDZrwCVg0dAIqBL
         xMATOjIWrWbBb/sTvHVLX9xLVM8RGpB9o3cv2O/Lrt6hOCQn466VQSS+teR5WqXvyROw
         Y3Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257523; x=1797862323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=u+ApLo0CGNH5esb5PVx4FrPuWFQh/+1V+XHPgGQcg4O7JhEpA/H2rMj0xX58cn53e1
         r+mi5NM8a6eWPRqu4CJbx3quhyUT2D4rk6SLoiPZvcIkVG19Epj1fk2TZS5IpchHJX96
         aYI8lEBI8DKsG3Hlphasc7U1m4W7PwCUdBRPdiE+CDCBtltJZDGFskb4zG69sPRZDamC
         CYSexwsJWaqb8PaDFbu5PKTGGgl4uaFDAZHn9knR+0zXFZ1I+gt8RGWWol4GpUrF9G0G
         HQ59DToIHLagr9tJ1jdWxilpL+StvGZ+tzVkFVLTRZXqqO6Ib1x+KF6N5Oh8XZku/aHI
         LiCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257523; x=1797862323;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=JSHC7Pb+FOJ0YW5WARRH/rH2z4xtmzu3Cxkig7TMweRqUvvZ8+LC2NGrs0bp3RGGi0
         elnhNxPkKNteg/68K/ulP9evYcR6PaeK4KHTeSiGLefbjGgBERGsKp2UF36lCXOtWtMZ
         cAQrw5J8yuTWIcgqEPZKbMtUrKg/ofajAf7Ne6Am9oIVNixgyWc6zTCkb4t647Ksg2sM
         tOYdJCZyeljSKKq3fsuTAiYW599qSjN7i9kt1iVYY7lcCt68ZEWci05KV/Lux7pPkolr
         oSMAkTb+q1Pn9yuo0DnLNXe9tOrzXFOmHARKA3w+ifbRyzg44L5ywkJie9ePrTz4Ep05
         g8dQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ783rsUoI6BHAL9FubBxxboGINo0JGoxngpX69U1g6SZlhr/hsH4Mzuu2sAl/X7Lfk8S6XN3ym+pmcco=@vger.kernel.org
X-Gm-Message-State: AB4q+uElGE1M9ua1aBZ5z4qBY/17O39LZ4LGaVwWJr7KvDMiF3GIuu2F
	UZCGO/KPnk3ySHaQnEovBIMm2ZpcRIaNSSVUkQ8WGadcCEDqeRQinYvqAYMHPF7K5dIF4vMTwBD
	NisoiQ4ojNZ48mgKie+vGHnzRQVM4q7U=
X-Gm-Gg: AZFdTZdtQjKYXbrAZjyfnmxPeqSJI9addLopLgmIud/dFv0SfZy5GIOFJo1YBrcalfs
	ylmHcVY3Hzw6CjQW+zYFpOhaTlg6Zlkc0wJMcZYtp65xYrl+jd8ZG8mVc5GIQ6UEleT5zBjJO3a
	xn7Hngjouca1bgn5eDYaT1QnYV9SBS/NeDGK+pbqPDNIAJSfYKT9eodS3584VEAWyu9hNxgPaPF
	JXiGaOun4u5yeRPKeWR4AZvH04aTZ5k8M7Dt6z6mnqUGzrpYGwmXLfSAzNdzxoRzdP6/C1HyetR
	JKYkPKMxKaUDst2gv4lLEFpwexiqD2RUOzqhnyPQqdYrQQm3qmsgvPXRLWedTShMjClFz3KTm1z
	Qj62n1UF9rT1mHUKcyh+T/kRKegzuZyuMUs6l9/qg5OgxTXY5SQckxb7a8/LI0rTbjtcq+rr7iZ
	C05aJkUO1KJ4NfD+RM7RHD7d2xRMC+mwekdocvBBFOvRcGqN8YFtftAPeVU8KsfOW17Z/1uMyj1
	AAEwN5iOcMzwwsSXwB1lIeDJFsEotL8S3B4GbS4Aw==
X-Received: by 2002:a05:690e:138d:b0:67e:64ae:90be with SMTP id
 956f58d0204a3-680644df6f1mr3546831d50.66.1797257522894; Mon, 14 Dec 2026
 06:12:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:12:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:09:21 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 08:09:07 -0600
In-Reply-To: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com> <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Mon, 14 Dec 2026 09:12:01 -0500
X-Gm-Features: Aa3M54okZH2H9HcFdsg_mFzDzxA616kA00NWqi-Ml_LbzfHptDRFIIvMu6h-c6s
Message-ID: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> This did not apply cleanly to net-next. As a result, none of the CI
> checks have been run.

I reproduced this on net-next 5522001ea087. Patches 1 and 2 apply,
but 3/8 needs the MT7620 frame engine support from the Ethernet RFC.
I'll submit the PHY driver separately against net-next so it can go
through CI on its own.

> Is this because of an LLM review?

Yes. I added the retry logic in v5 after Sashiko's review of v4.
I only reproduced the MDIO failure with fault injection. I haven't
seen it on hardware.

> Generally, there is a call to phy_package_init_once() here, in order
> to initialise share registers.

I'll drop the private init_done flag and use phy_package_init_once()
in probe after devm_phy_package_join(). I'll keep the per-port
settings in config_init().

Thanks,
Gleb
