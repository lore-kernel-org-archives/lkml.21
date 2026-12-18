Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568171;
	b=Hx5MKUmFdKk7ZzhdEbNGTYlX5/PFeopoLBcHZbx3hFcWbLg7MAEmITUvPfUZTYJway27
	 Y7Z0SipnsaJwneHEjX6XYJnGG8nezQSn1ULXqt+KDiQaCK0WVtZZfbxcck2vIEbjhzGm8
	 uUzTBGqn0HXlwtyUqN92adIilTj8JaVs2D7mTOvxfR7hQMJoFT1JsDfaNHSpONu5FRj5u
	 zLE1kAtpus9BNqDRPALeFGumKEcHHxNDRA1tlY2jTD+0UIB3YJWsQNq2AzEcMnMDFu6Ki
	 NXL0abha3GZSYuLI62vSapEImNVxCrBgBP+7cA0jHbdBHwz66PTTGgjds+uUhMvFBIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
	b=LlXJM3Wyoo9Q5Ytv/y7MVhxWSSj7J3g8Oq5kq3WK0XH/f49CRuRmKObgS51m+KnnlR+E
	 I44dhervFrzuATNFV7uVf9miID5f8CQK6w2XvU77+9rqFrUo49AxnZT7Nn1oGgCzFSAJp
	 N16u9WTjHxn8bzmuXFQthJlgLRyWGfis/Pyzz4T/jCjPwXRIqDDxOWyYFfjHgajdF2ASN
	 q/ZqKC1dZAYBUH/nHvzWgFchLs9RSXRfDzaQKCduounr+yNjdzvzrMCEU+9mFpflld3JC
	 zeBiFrsPlvesHsT+xFMnmrBJKacM7ozFg6EzyGeVKHKssJ1mlujVYsWzukMdaSI/7AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=pkTGvezb;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49305606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49305606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=pkTGvezb
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2357714eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797568170; x=1798172970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
        b=pkTGvezbQLa5zy7G7NSa+R0T02E8bVjJCQzJs5+6lox/ADUMZy44mUVzAyQlp15JFP
         jVyKpKhYqy9kn5pnMZ3xKSy1lTKvFokyOQOFz7qVp4RCKTrKbzNhd1oe+ODRUl5yCCBn
         9DN8mKRERhF4usbqO1C3BM+nFVJkGCJHovfv5yQES6KmfEjvFLzn5Ew6H73WrsMI3XgB
         T5K9+SyxoS8PyXLQAQQCA6zdNxhX2wSdr6rX3jg5iuRvqjvuc5+VIshCr9dAC1TIHvh6
         sXQnVSl7qn4P3IrosqTROkHUT+c++2bTpXa1JuGh5XczAvdh/CF5UFAdRqZxAL8dmxHr
         LDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568170; x=1798172970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gVhpXvLUarAOSqalunvaC5axcvrrwNb5n2x408WUj4o=;
        b=aTNKZGlwdSl+dLiEqNfbhLwaDKHC0jfbMeygW/ywcvOSiMPoe9gxqgd7az/VXFSFGb
         xZxN1AxeTpdVTvBJSDgVKCwbDpfrKT+5K7wLcg6LDAbmI73VG5tEhcPWTpUryeKoQDQs
         zWgyyOFHkOUlQyRVpSqgedybh/eA/CYKzqhpEB4G+JKORhLAUeEa5h7+XMox6jTdYWXH
         KVINAubStJZ+fqQkiM3AHHbjEyA2qnQ22Uo5qLebrYle8YfI3iPq25vO5GPnyKc+YgGL
         BA7GBA/YcFbHPsKsjTmPs5X5jP0wm8Y5uOiYn9yT31ePCWJXgxx1QmU60otWEtMMrnzP
         yv5w==
X-Forwarded-Encrypted: i=1; AL+hErG7hCdM7p6QgGApr1syIYOz9Dmpt9NTQ5Biz6ZCNF3FbVztwNpZum08n68OuLsRce6RSgSFlAzRW3vvrKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJRvyfpWTOPXovh7eI/2WDb0/DWCEktL+tyi+A99OBr7JugMou
	VIEFsOgvNwkDLKUhldBkj7srgfqRrnEn7Y43/sriEecq65CJ/n8ps4lPYO/sAD1T0t4=
X-Gm-Gg: AZFdTZdYxD1Wc8i0LZKnRH1O1IwI1Fz+bMALO6k3cPnor2FmXqMC2Qd2CQE9477ulsg
	+iUHmjqzOeCJht5xtY+vIEYO45vgn/nZPeS5jAGDwgaXhWU88C0JLHwvjSd0NwGPKZSsj/UrvDB
	ZWRfWw26yIBWBCHzeRHOcBk2ZrS3Iey7AdKS27GM39nvQn+ZX/BEWWtKsMdKaicPwxA0GaGgaoD
	90+JcKuxfbdVOEnIS/6E45HdJorPGQX5trPK19YxPI8wq1H7oCGweS4Jfa+kFlIdkQLiLTs0Y4n
	kMkfUndHSmmEuctjC9rLyUliN6NAVDR9IZRgxUdaoAXVg6+IQGPNYFiKMKxCVYuYHj98F3LmoLz
	/abROLXbfUTjfBgkW8RZ7kJl6IBbBelbcGH9zDUT8a5bVYESqP0MNYjz/5LAMFw3RAvTLoFhwSA
	8mBJqbAwCaPicd4PZmzVc0+o/Ahs4M5oyiqqF3n0qyWiKPNB5ro+OY6T0dzFZ6YVoRGdLo/5vVL
	RhJIG9qmuMyOLLaTSIV+HamMFivRhDO3oFUHhnzNjHaBl6+yUIShHiwC01Mt2imxcLNZ9y8hafI
	IwDoHaCwpx/gAGwLZTbNouHPwGoJEwDffCvSANadQHw7QdCHBzmGUGfQ+TUXpKFvi7M0cF41CBG
	rAnnWd1CM+nvN4J6IZ1qlNgBVLsCKoxOVuSSsnjNNCMSQYKW2
X-Received: by 2002:a05:7300:cb85:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38a725f1210mr5648229eec.22.1797568170209;
        Thu, 17 Dec 2026 20:29:30 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm24223962eec.0.2026.12.17.20.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:29:29 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source limits configurable
Date: Fri, 18 Dec 2026 04:29:26 +0000
Message-ID: <20261218042927.3354693-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
References: <20261210091732.4091243-4-omar@blockcast.net> <179724231455.3136.4045464550964859399@kernel.org> <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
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

Two corrections to my reply below, after re-reading the code on net
(57f37cc793dc).

I said I would send a [PATCH net] for AMT_ACT_GT. I will not. The arm
is unreachable: its only callers go through AMT_OPS_SUB_REV, which never
acts, because its second lookup, with a narrower filter, searches the
same bucket that the AMT_FILTER_ALL lookup has just missed. The delay
passed to mod_delayed_work() is wrong, but nothing can observe it, and
fixing it alone would change nothing.

I also said that a silent gateway's source and group timers remove its
state one GMI after its last report. That holds after IS_IN, IS_EX,
TO_IN and TO_EX, but not after ALLOW or BLOCK in INCLUDE mode for a
source the relay does not hold: that source stays NONE with no timer,
and its group stays until the tunnel expires, 3 * GMI after the last
Update. So the expiry walk can find the full group and source ceiling,
not only the small state of a gateway that went quiet. This series does
not change that behaviour, and I have not measured the walk.

--
Omar
