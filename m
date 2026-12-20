Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801283;
	b=IAS1XPJZsxVXsiuP4LWvjkm+CIHf+ltRkR10vnRaZaurTNqOLpM1hbOqWbUm9rGvOti4
	 1VlLYD3xSiDOSCCV10X/91ZmSBFaEYj86Bf4q1iGOr4BNoBW9Ezi0r3qE3XM0aynt/Bqn
	 AEGvZr9B2uyKdAqAMjQVL4jFc8wAqAji2d0LWICNa4gZf2JuiAQe6R2bmhjmBJ5ZE443w
	 evTVAvjlXRS7st1nrLU2QEQQ5ccTLAxKb5UWg/CUDRuK0GtubquEBdMSA/Wg9u0QKPxX8
	 zyucHvX3IRnD1FOEt8TtT7phvEySMb2rQP6tbEUTwM1tsMvDoJ8liCL5TjMMfu7akbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
	b=xhUL8NomDISVtpwL4pfxwCAqQQwJogcd9RMuCYQOPRdRYKlgg8pbosUm5FPyEPMuDZOY
	 EQkc2L/yB3Tm/WqTN1ibduQAsTx76pMo/zmbwGgpbT1XD26qq5sBhqDNOLVfJRZ1LhzD/
	 YhUo4HnczohXfsN405AcquxT4AlDjxbUMPDopqSZ8p88UBtrjGQyWcoVbjLEdoqJwhuL3
	 hsdblPlO0uTWmUrqkVbMIhR5ojR9cdplb8ocgo3FXfFSHy8PPoaK38/ff6WwsTtQL7qAY
	 jVp2BsdESj4DXXazShwfr3ZK/gT2MkOoW/hVPFARHyw+iVyOVa0E1mZuWdxIkaRuQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=awT5NZ7A;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCD7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=awT5NZ7A
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1611291a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797801282; x=1798406082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=awT5NZ7AJ7R4xVwLEb+sccL1uy7ogmss0996IUKM6vT9Hvk5fafH3+doxk7+QxzPJX
         mt0Z/iU5YrghHKH2Tz1Rty21GTVS9zPwk8B+lFXsPoRD3okNrc6RU+5/EqEBi1lkydWw
         gP9JNU4ybWjFo7X45gEf00QGKWget0+Ge9hec0xJZPQ02q64UGCHh20nhPCBMdvoEIyT
         +TGF8CGuevKHdqDG/Vl9c5cnjNt0Lu4vYtxG/sBC6r0H4PCag/c5OPTkEMeq38ZHCO1B
         Be/lEWWLxw5myMtGE+0Ld0z76OtcXVYHLOKnVbERgKgZF3aHE8ucfYLLKpMne3Y8O3Ry
         pNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801282; x=1798406082;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=ysAujDMBCvxpWTiWRwOWTQj4m+0PIcOkJdk3j+V28KQdphoDF+40+e01r0GeHVl8Ps
         YcaUOmzJ4hpBlBJHIVq2c/rYOSptNOEYZV9bzO8S74k9gG/K9/7kZVtkkFFWsS5Qws0e
         xoGQYYiT6RyGbqBp1ACSMl8HNjpZZtyXypE6zmTCtjy2LjtOcIZx1/0fgNbuCwd3d2Ld
         5afqdoAYE6LktTdQgQwdHSrlXCj+/hejBnHZ3aOPRggaO9tTYvq9ZiNya+taEs8KbSO+
         kKsaup+39bipioPpj4oaHyf8hlL7KPwIzwOm3G/4zStuIrsWNURUxrBEEO3SQS0z1HVw
         kLTg==
X-Forwarded-Encrypted: i=1; AL+hErHoyICEY/b9Wfv/GtFxyFg7ZMYJp1J+KkWMtZSuecnzVuN8S2Nr7un9U6iCj+L7TP8yGcVq3tkCfZI2uHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXoUblTqgqk1z5fBJk9/rDHrRsnyK6FAELDjewD9w8+4Sqtm7r
	hAWIhRqCwQRyaasF4eqEKcniMiBgq/BFrjC6iQfjYc13WmOHtalyl7vbaWSubFbtFxU=
X-Gm-Gg: AZFdTZf/EOeul+80xKaM6eGe54eNkXLt6QTfEfC+lQX/Fq7MVXYJyv4yX2ja6cK91+g
	AAridYIY9f4w/JnbiJDgeAK1oS8WBH3WoVKCBcmFZbUglO3ym0wc25Sgii8yozAOEBFnm5dxMqd
	b1VOmWQEAc+abSF+SDfmR7zB0uLK19C4q2inyCq392QGl0+7tbCGwJuL5uLyORox6MH2+xGiTTK
	lBuQ5tsGPjUhgji9B2VV7aQQUauXbQZugPa/jMmQSlAz2/WLT0OjHlc7iDLIbeFskIUuTfP2fus
	HIIkIj1UFDTe3U5keCBcurMpCV3CQnPvSLwVd6I9ZIH4xck3+rlVdXgKCd/xkm9s2C6jHEuG9TL
	kyTgjMxCkhwHRHZZclTWTuqEXzVUufpQR2nvaVT9jMvxCMGFy3r5JI3adffkRaKIfWr26Y7Pbh5
	7U8B3LJnOtbVNhmyWw9mNwwzaA2rB1LbrswO9Qyp16cu2I0m82VPoSMjyIa6lvCNW/x8ejIkWN7
	SVhLcjbHkEO86KGlgnAPC/XyIYz4hzgkZtrS7r/oobZo0YUZCt2+5EMiY/0KAy8uwOmZXhLHTVm
	9AxkTTYMdEymBNQKnJ1bp2/crUHiCyI0QfkIh+Wxu4ClxnYQ4xaVfMZLEMwd/onsTNC/G55IzDa
	6MjojZcFj8D9OhFp2ayru7cem0vQAs9gwKsw=
X-Received: by 2002:a17:90b:1b11:b0:3b9:61b6:f4a9 with SMTP id 98e67ed59e1d1-3b9b69413e6mr4082572a91.38.1797801282333;
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm8618077a91.9.2026.12.20.13.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 21:14:40 +0000
Message-ID: <20261220211440.2427036-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com> <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 03:53:06PM +0100, Andrew Lunn wrote:
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> However, i think there is another bug in ftgmac100_set_pauseparam():
>
> 	if (netif_running(netdev)) {
> 		if (!(phydev && priv->aneg_pause))
> 			ftgmac100_config_pause(priv);
> 	}
>
> phydev should not make a difference here. If pause autoneg is off, you
> always configure the MAC with the forced setting.

When pause autoneg is off it always calls ftgmac100_config_pause(priv)
regardless of phydev. The phydev check is only there so the
!phydev && aneg_pause case still configures the MAC directly (since
there is no PHY to negotiate or call adjust_link), though !phydev should
really reject autoneg=1 with -EINVAL instead (which the phylink
conversion below does for the no-PHY/NC-SI path).

> Everybody gets pause wrong, which is why phylink made it much
> simpler. If you are having fun hacking on this driver, you could
> convert it to phylink.

One step ahead of you :) I posted an RFC conversion to phylink (along
with locking, page_pool, and 64-bit stats) for net-next here:
https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

That eliminates ftgmac100_adjust_link() and delegates PHY/fixed-link
pause negotiation to phylink (leaving only direct MAC FCR control for
use-ncsi). I also have a v2 of that RFC lined up to add
ETHTOOL_LINK_MODE_Asym_Pause_BIT on use-ncsi and rebase cleanly on top
of this patch once net-next reopens.
