Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663707;
	b=oZrusvFZ8U/SxDTcY3eCOJkBdd/KCBMIGFwq8bPy6pfo/Af+N/IDizMHge91COOJMWxB
	 Sh7EZ/Q/Tfy5IdsBTUdR7eF3mRpgztZoozERIZk/i9fF5JN4SDYL9iwN14SwR0jx2IQDM
	 q+fpUu4HKroEoixFmblE9fyJTqRHRlspZzA0tEpwiUNr2moKf2E1NwNZTXjrY9yFafBWY
	 1zCd1xQV0PU2+ISgDOkRg/uqzD4gWuPKgsRxAnmJwO8LXsua5c9TpeUJTY+ntw4rFda6O
	 O2sE6yZZTiWVLf44AJwRpOV71OkPzqhZHrqKom75bWMKg0WDovilMoBXTpyk8gBCsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
	b=oQZzFURz6hm2mTeb+wbiyudeT9AAmiXmtUCGUgyMPE9diZxfAgQp/0pex4bGjguM/C57
	 ve/kS+0I4BgM7g6tjeGBL9/1ISyZxelFyyQbPrsoS8JJIV5U11nsIwAaFGe63ZS+5HdRG
	 jPXc7/0LZkWhWezIjcJ3j2/pegnVlQ0gCA5XyAtoPfsABRaGFRxoFGxW+JkGVM4MM857X
	 Y71mfZZjx6H+ZjxXtyEBvDwcIKkC6IY4xwKyKZP2jKT0iBw6dF6JXxUEVkGSo/bEfcvfV
	 bNUbykij/qfP32q02dKBAsqZlCEoih5rEw54JM1seJhoOiAbPQ+BRsNCH/ZBJ5s6ctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Hlw7CotA;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33384606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33384606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Hlw7CotA
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso14959775ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663706; x=1798268506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=Hlw7CotAVZgvW07PjWsaCVrvdnYx1JrMckNthXxgHcmwQVfzimT0CJBDm1TON7SSTQ
         gCzDZQF4Z4O+iUIBXYP/k3rU4lhBW88niMOy4imU5FYtbZJvjgMCgyDnc546jjtr7wEj
         HWFfkERg+FEikljYVTT1l6mHp3TcU3TGTDR7q/Ul2CiZ1TuX7xaBxibsDZkwO05e4NoF
         D7BrYfGa6wtFnYR6EY46tVNTpE9wHR+7JBA3csmagz1QKV8K49CifBJA56+6Yvku1MIu
         +iF7aaW2lelh7nIkEENKVyILd1Lc4zHYpHjsheNOBaiF71oVtxuqziWw1weXREueuR18
         GAIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663706; x=1798268506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=z/wBtOowlmXhvjHkRFQQ2UDTYdStaefKjv+CnrWiIljvxmKIkYs5xfARsx7g8Jf62p
         Ck5zVh9FxfO257oSdarBc5xxn/Q9XNHqrFPjd5CoEutawe7Aa+20Iw6UgEXchR/tdPj7
         NSWjub/1XWZgvomfdP+HNl+ezsDBbLp8VbWLl53+CNHkqdVPJ/6ENMQiFIovRZu07gOr
         EgHQm6zO+9LZzJNjZmk/m9C6/ONEbrks0AQv+WCXbPLAq8vpRPXbpXspXS5ehMO4IuGG
         4bT6vDLlPw7Ct7Pm2Vw34CeoZc86YpyMdiJFuLENdEuzSCZBktKHeOVpQ2di4UbowtDu
         DVuA==
X-Forwarded-Encrypted: i=1; AL+hErHlLqADPX9AuBs4QPoePM+SqWVpln+TVmBcd5BShOFrZzhkqLvPKgV54m4dZGZmV0AIfNlr9JlpnQlcZLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKn1h5O4bkKz3ao5objibIGgBgFeLKSFaDN5RA2o3HO+MPSmz5
	J3ZoHQrMytp2tfjtrfBIjzQhDxKgg8qD8WZP8a4mvKk67moZo6RqFHTsBzY0MlB7fD4=
X-Gm-Gg: AZFdTZcQd4nqwq2rxcYkWgHHA9Xr4RvL3Vj+Flf1Svue1yA8CrJS+XI+tneir8Plp1E
	XxIn7GfbBHtM2IpcxABHkb7MeqrqG9b6xAT58B3nlO/oDRefq65U+J82Ao24ezy3MX4YguNQ0gw
	Oe/dz2qpd7EbiXHCZB8/TuLvl938nHtECXQVu+NglLhTzwycUc10SBQrmhSHysHpSFBMhe5S1Mc
	j43hzWQPb8V7PWO53SrwGEgC4TCSk2lTgD5i4uapDrU+O7hWrB3hg32JWwlQghxh/Ant1CWDEUG
	sJnvjEe0rl96nGuEfebrQAMNddpSla/mKJPgK9Xpl5hK40A1bzuQAkOOXfjLzG063/F+b900wtM
	CjnNuXRoe7YAUySoBLBk6KKBwTbvUyLqDGQXhSnIxdz8xME9zCNn/MoHN+gN1tIQwvu4gEHygRQ
	8LeRqwHGOIWWw9QKk9jmp+tWAqm4j5p5U7vPkvOblUgpib9yC6RCBjVcLkKUiuyj4helhCPHCoU
	aotrHLXWfrc8nTpx79fDnQ57WtpCpe5oDb30Gs0I6KBifJA+BbIKsDdR7vwSPl5D5iMYUwIX3B8
	wwy87GkmygDXHSqsalueMQbL1g1QV5LV4JbJJU7R6jQzl52RAEYD0Yy64rB1gLbVyH9pKd3lPIa
	mCNSRPOQwJmCqTUdzZNJXNSQyM8mvfxxLgF8=
X-Received: by 2002:a17:903:32c6:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f590d938d6mr6750995ad.12.1797663706468;
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ffc07sm5634155ad.38.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070145.2228505-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:20:33PM +0100, Andrew Lunn wrote:
> > +	phy_support_asym_pause(phydev);
>
> I cannot say i understand what is going on here, but it seems odd you
> set .pause = 1, .asym_pause = 0, But then say
> phy_support_asym_pause().  Does the fake negotiation used by
> fixed-link result in symmetric pause being passed to adjust link? Can
> async pause be configured by ethtool --pause?

Using phy_support_asym_pause() there was a mismatch with .pause = 1,
.asym_pause = 0. I switched it to phy_support_sym_pause(phydev) for v2.

To answer both questions directly:
- Yes, fixed-link fake autoneg resolves symmetric pause and passes it
  to ftgmac100_adjust_link(). swphy_read_reg() maps
  fixed_phy_status.pause to LPA_PAUSE_CAP and .asym_pause to
  LPA_PAUSE_ASYM in MII_LPA. With .pause = 1, .asym_pause = 0, and
  phy_support_sym_pause(phydev), fake autoneg advertises Pause and sees
  LPA_PAUSE_CAP, so phy_resolve_aneg_pause() sets phydev->pause = 1 and
  phydev->asym_pause = 0. That matches ftgmac100_probe()'s defaults
  (priv->tx_pause = true, priv->rx_pause = true, priv->aneg_pause =
  true) and avoids the spurious full MAC/SCU reset during NC-SI bringup.
- Yes, asymmetric pause can still be configured via
  "ethtool -A <dev> autoneg off rx <on|off> tx <on|off>", because
  ftgmac100_set_pauseparam() writes priv->rx_pause (FTGMAC100_FCR_FC_EN)
  and priv->tx_pause (FTGMAC100_FCR_FCTHR_EN) directly in FCR when
  autoneg is off.

I also updated the v2 commit message to document both the swphy
resolution and the ethtool -A behavior.

Thanks,
William
