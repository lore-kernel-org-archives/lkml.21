Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116856;
	b=GrGL/gEVwfUdW1vOXJ5MOjW/alC/c4mYEciIwPgygbr4ECAsp4A8uOfmFhS0ZXhFpBFH
	 xpcmfDMBREPzNArKm+ybjAFT5dUbulUeFbgFmLmJ73GZw50MIAOyJAJphH7GuoAdiMHVU
	 MZ3eFbYPg9oIw2k9nXbLMMQ67o06bCcuJFSeSStlQ/MAymQtM54kTqrXiud8lUmhjDTMX
	 hIZZhRzcwraSd/YkuTRkVzgV83/7Wy5l1PKxIPRgRdgW37172NN20ijAncIYVjW0kRJ2B
	 G9MYGXdPILvG9i/00U65KvmWxCAQVWTor0B6HFTyLci58uWN3+O6mDibo6Gr76XlVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116856;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
	b=rx+4vkhhr6sZnaPiYpHMvv3+tmUIjET6xbm+qRnUWWAltpDR1rI2TAqofyFDSDM9i8ZD
	 ET13psAXBbnHng/UoFTjMQj4fO0B0aRRCmY4sA0vWVRs/PCHCNhNPwpd77d5DqPqruEoI
	 l4MJPlXmyZE/nuHkF5wm80lFPAauhtJLpNm81cOS4BaLN+LsAuXeQahq9MkGjtlNd0xvG
	 i3CjxxXd9d16lMgpFVd9UYX/S+bEzVkkrXKbazzAMvjpz2+WDeOmj8e+CSej+gY7y+iNy
	 pY1JoJmt3o6DjljWrAHGmnjIAknM6I5w4/EA9sHTBIHyFVWhLhe+DuSdULf52TNQ3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2597606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2597606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1881268a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:20:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116855; x=1796721655;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
        b=PYR/Mt5u4tIpWnfUjxdiiVYFybDCiFBV2kVoPlZ9kOO3N8KBd9jnYGq9S+LLkom+7F
         CVrcq/kpj34fONKGXbmvwuV/0/BlHrNKy3RNlhX52Wv4QOcwow+3/w1PVlqfcfmdzlB4
         ly9YbSjMXAv1733WJswkJ7W4R9hmOyt8YCbI7l0Jz7tL1EjswMRKCxmocGr95moAXq+c
         E98LC+dfK0yEFnbmtVlTPW+2kRqd4skLFLQAFyND6/lwUv6/kKbyg7zmftoZM9nfMy/m
         WBjHVaFpjsaJgrztYd2tWxPKdb/HIG+Mhk1XjVtsnkp3AVrbwg6S0Ccn4bEa9pGcx6aZ
         St5w==
X-Forwarded-Encrypted: i=1; AL+hErFGrNcPnl6vyv3e2pt0/ikFNmpr59zLy7Jzo0HTlvaW0Vrz4623XVrwNlDxVy9FHZz0Djvaqa0QwnTSspY=@vger.kernel.org
X-Gm-Message-State: APuU4Z811nKiZe3/Erbv2xJnSn9Qz0QGfH3N/uUKTp2TExAMBXKk1X87
	BGTbrIIwOuuzTTHarFzE9jgzLF6vdjwqN4ptefrB8I0kyOA+8IB3YUG2klpXs9hs
X-Gm-Gg: AZFdTZcymbvv09NIFbzawXS19+/rF5WnX7HssHAsRmW+RVRg3kfl3Nr68jcbiTq53yn
	LkbjPLW8Pdf4c/g5iDDBbBgcUQBPREarR8gri+Bd+FQlVwK+LUYj3Uj4LtZOym0XOd4cg2yWx/C
	P1IIWCvz+DqrGQ0bD9jcDsSPan1cIEB+/jb2pEKGrH7sj+39yYxW95sn7trDaDWnrqwx5oSF/+u
	xpJtGsuyrT0Ci6mSBtZcauLQLAgBzw7dexyvNXsB8Kj34vx5RWh3jMlDg9xH77cAZGcGQyIJ9Jr
	G78Hy70Y+aDtkbeUI59uml+Ql2qX1Vueyu2Q6Fa00uFIflj1289f50wnYVRhCC+rSmMdYXWV5VD
	L9zCOp0nbDfLh6W4fPdxpguUpBtCknKTzWx3iHhQy4gfiqfCsF95K6xQ28++qvt0aYTeCYRXhUQ
	3zBotFXPzBn8H3BrADOYGejTCQOYsdJu4aGlrMb60UfZkgidpFl94DY/NsiUlonOcC97U8kBMjq
	gdFSRXtmwNKZzqqPaqOSrd4Ly3OXeeS0oeiwdAByDwXJhZJtayQe1wYcWG0j8v8/nCIG7RJ53C+
	VKVpwYsmNB1I+dcV3HUqD4R1L3yuq+q41TRDmgn6LP+fd9oXhhO6/GNjDnnInphhS9u6lOhIy6Z
	a8yB4EHP+77hHDiHp5PnbtEaA/rLXAwtYiBJa9mOlJN8=
X-Received: by 2002:a17:90b:3890:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b41c981a3cmr35193486a91.59.1796116855038;
        Tue, 01 Dec 2026 01:20:55 -0800 (PST)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com. [74.125.82.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm60132646a91.2.2026.12.01.01.20.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:20:54 -0800 (PST)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5716949eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:20:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/KCQJVwJuGAWsJjPF5R/ZAFLWtLEaxDt8Rpb5zE17vwatN08FE+LUr4FAstlMKcnHgw+Fhhyl9uNMxPo=@vger.kernel.org
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id
 5a478bee46e88-38571417ca8mr54535492eec.35.1796116853434; Tue, 01 Dec 2026
 01:20:53 -0800 (PST)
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
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev> <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
In-Reply-To: <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:20:41 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
X-Gm-Features: Aa3M54pYHVXqXY0DePgiMduU5CCDJuAgq9E2SRVflXfgN-U9kZrNrFPO7L7CFGQ
Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

Thanks for the review.

On 12/1/26 09:58, Maxime Chevallier wrote:
> Nice to see some steps to use phylink in these drivers. I wonder what's
> the amount of work to port "the rest" of the PHY logoc to phylink too here,
> likely quite a bit with the NIC handling the PHY in most cases...

Quite a bit, I think. The 8254x parts drive their PHYs through MDIC and
also have fiber and SerDes modes, and I only have CE4100 boards to test
on. So I limited this to the CE4100, where a fixed link to a switch
currently fails to probe. Without a fixed-link or phy-handle the old
path runs unchanged.

> Not extremely familiar with that driver, but can't we just
> check if the struct phylink *phylink pointer is set in the
> e1000_adapter struct instead of maintaining a bool here ?

Yes. I added the bool because e1000_hw.c only gets struct e1000_hw, but
it can reach the adapter through hw->back, as e1000_get_hw_dev() already
does. I will drop the bool in v2 and check adapter->phylink everywhere.

> phylink is an internal framework, mentionning it in an error log
> is only going to bring confusion :)

Good point, I will change it to "phy-mode must be an rgmii mode".

Thanks,
Joseph
